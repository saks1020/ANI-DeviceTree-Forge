#!/usr/bin/env python3
"""Create an experimental v4 vendor_boot with stock non-recovery fragments.

The result has an unsigned AVB footer. It requires an unlocked device and
hardware testing. Never treat the result as factory signed.
"""
import argparse
import pathlib
import struct
import subprocess
import sys


def unpack(data):
    def u32(offset):
        return struct.unpack_from("<I", data, offset)[0]
    if data[:8] != b"VNDRBOOT" or u32(8) != 4:
        raise ValueError("Expected vendor_boot header v4")
    page = u32(12)
    if page < 2048 or page > 65536 or page & (page - 1):
        raise ValueError("Invalid page size")
    align = lambda n: (n + page - 1) // page * page
    ram_size, header_size, dtb_size, table_size, count, entry_size, config_size = (
        u32(i) for i in (24, 2096, 2100, 2112, 2116, 2120, 2124)
    )
    if header_size < 2128 or header_size > page or entry_size != 108:
        raise ValueError("Unsupported header or table size")
    if table_size != count * entry_size:
        raise ValueError("Invalid ramdisk table")
    ram_start = align(header_size)
    dtb_start = ram_start + align(ram_size)
    table_start = dtb_start + align(dtb_size)
    config_start = table_start + align(table_size)
    if config_start + config_size > len(data):
        raise ValueError("Truncated image")
    fragments = []
    for i in range(count):
        entry = data[table_start + i * entry_size:table_start + (i + 1) * entry_size]
        size, offset, kind = struct.unpack_from("<III", entry)
        if offset + size > ram_size:
            raise ValueError("Ramdisk fragment outside image")
        fragments.append((entry, kind, data[ram_start + offset:ram_start + offset + size]))
    return (page, data[:ram_start], data[dtb_start:dtb_start + dtb_size],
            data[config_start:config_start + config_size], fragments)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("stock", "built", "output", "avbtool"):
        parser.add_argument("--" + name, required=True, type=pathlib.Path)
    parser.add_argument("--diagnostics", action="store_true")
    args = parser.parse_args()
    if args.output.resolve() in (args.stock.resolve(), args.built.resolve()):
        raise ValueError("Output must differ from input images")
    stock = args.stock.read_bytes()
    page, header, dtb, config, fragments = unpack(stock)
    _, _, _, _, built = unpack(args.built.read_bytes())
    if not config or not any(kind == 1 for _, kind, _ in fragments):
        raise ValueError("Stock platform fragment and bootconfig are required")
    recovery = [(entry, kind, data) for entry, kind, data in built if kind == 2]
    if not recovery or any(not data for _, _, data in recovery):
        raise ValueError("Built image lacks a recovery fragment")
    if args.diagnostics:
        from diagnose_recovery_ramdisk import add_diagnostics
        recovery = [(entry, kind, add_diagnostics(data)) for entry, kind, data in recovery]
    fragments = [f for f in fragments if f[1] != 2] + recovery
    ram, table = bytearray(), bytearray()
    for entry, _, data in fragments:
        entry = bytearray(entry)
        struct.pack_into("<II", entry, 0, len(data), len(ram))
        ram.extend(data)
        table.extend(entry)
    header = bytearray(header)
    for offset, value in ((24, len(ram)), (2112, len(table)),
                          (2116, len(fragments)), (2124, len(config))):
        struct.pack_into("<I", header, offset, value)
    pad = lambda b: bytes(b) + bytes((-len(b)) % page)
    image = bytes(header) + pad(ram) + pad(dtb) + pad(table) + pad(config)
    if len(image) >= len(stock):
        raise ValueError("Image does not fit partition")
    args.output.write_bytes(image)
    subprocess.run([sys.executable, str(args.avbtool), "add_hash_footer",
                    "--image", str(args.output), "--partition_name", "vendor_boot",
                    "--partition_size", str(len(stock)), "--salt", "00" * 32], check=True)
    result = unpack(args.output.read_bytes())
    if result[2:4] != (dtb, config) or len(args.output.read_bytes()) != len(stock):
        raise ValueError("Output validation failed")
    print("Experimental unsigned image:", args.output)


if __name__ == "__main__":
    main()
