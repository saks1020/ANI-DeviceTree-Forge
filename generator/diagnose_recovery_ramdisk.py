"""Add init diagnostics to a single legacy-LZ4 newc recovery ramdisk."""
import struct


def unpack_lz4(data):
    import lz4.block
    if data[:4] != bytes.fromhex("02214c18"):
        raise ValueError("Expected legacy LZ4 recovery ramdisk")
    pos = 4
    out = bytearray()
    while pos + 4 <= len(data):
        size = struct.unpack_from("<I", data, pos)[0]
        pos += 4
        if size == 0:
            if any(data[pos:]):
                raise ValueError("Unexpected data after LZ4 terminator")
            break
        if size > len(data) - pos:
            raise ValueError("Truncated LZ4 block")
        out.extend(lz4.block.decompress(data[pos:pos + size], uncompressed_size=8 * 1024 * 1024))
        pos += size
    return bytes(out)


def pack_lz4(data):
    import lz4.block
    out = bytearray(bytes.fromhex("02214c18"))
    for pos in range(0, len(data), 8 * 1024 * 1024):
        block = lz4.block.compress(data[pos:pos + 8 * 1024 * 1024],
                                   mode="high_compression", compression=12, store_size=False)
        out.extend(struct.pack("<I", len(block)))
        out.extend(block)
    return bytes(out)


def add_diagnostics(data):
    raw = unpack_lz4(data)
    pos = 0
    replacement = None
    while pos + 110 <= len(raw):
        header = raw[pos:pos + 110]
        if header[:6] not in (b"070701", b"070702"):
            raise ValueError("Invalid newc header")
        fields = [int(header[i:i + 8], 16) for i in range(6, 110, 8)]
        size, namesize = fields[6], fields[11]
        name = raw[pos + 110:pos + 110 + namesize - 1].decode()
        start = (pos + 110 + namesize + 3) & ~3
        end = (start + size + 3) & ~3
        if end > len(raw):
            raise ValueError("Truncated newc entry")
        if name.removeprefix("./") == "init.recovery.service.rc":
            if replacement is not None or header[:6] != b"070701":
                raise ValueError("Unexpected recovery service entry")
            content = raw[start:start + size]
            label = b"    seclabel u:r:recovery:s0"
            if content.count(label) != 1 or b"forge-diag-v2" in content:
                raise ValueError("Unexpected recovery service definition")
            content = content.replace(label, label + b"\n    stdio_to_kmsg")
            content += b"""
on early-init
    write /dev/kmsg "forge-diag-v2 early-init"

on boot
    write /dev/kmsg "forge-diag-v2 boot"

on property:init.svc.recovery=running
    write /dev/kmsg "forge-diag-v2 recovery running"

on property:init.svc.recovery=stopped
    write /dev/kmsg "forge-diag-v2 recovery stopped"

on property:init.svc.recovery=restarting
    write /dev/kmsg "forge-diag-v2 recovery restarting"
"""
            new_header = bytearray(header)
            new_header[54:62] = f"{len(content):08x}".encode()
            replacement = (pos, start, end, bytes(new_header), content)
        pos = end
        if name == "TRAILER!!!":
            break
    else:
        raise ValueError("Missing newc trailer")
    if replacement is None:
        raise ValueError("Recovery service entry not found")
    pos, start, end, header, content = replacement
    entry = header + raw[pos + 110:start] + content
    entry += b"\0" * (-len(entry) % 4)
    result = pack_lz4(raw[:pos] + entry + raw[end:])
    if unpack_lz4(result) != raw[:pos] + entry + raw[end:]:
        raise ValueError("LZ4 round-trip failed")
    return result
