# ANI-DeviceTree-Forge — Recovery Tree Report (`hotwav/note_16`)

| Property | Value |
| :--- | :--- |
| **Device** | HOTWAV Note 16 (`note_16`) |
| **Vendor / Platform** | `hotwav` / `ums9230` |
| **Android / API** | Android 15 (SDK 35, Shipping API 33) |
| **Kernel** | `5.15.197-android13-8-00005-g2d8ad9139b89-ab15063902` (GKI) |
| **Partition Layout** | Virtual A/B / Dynamic (`super`) |
| **Recovery Flavor** | `twrp` (`twrp_note_16`) |
| **Build Target** | `vendorbootimage` |
| **Display** | `720x1640` (`portrait_hdpi`) |
| **Generator Engine** | `twrpdtgen + ANI Live Patcher` |
| **Bundled GKI `.ko` Modules** | `117` |

## Safety & Testing Instructions

> **This build targets `vendor_boot`.** A `vendor_boot` image normally contains the recovery ramdisk and DTB, not the kernel, so it is not a standalone `fastboot boot` image. Do not treat `fastboot boot vendorboot.img` as a valid test. A device-specific test and restore procedure must be verified before any permanent write.

- **Target Scope:** Boot + Touch + ADB + USB-OTG/SD + Flashing.
- **FBE `/data` Decryption:** Stock `fileencryption=` flags were preserved as comments inside `recovery/root/system/etc/recovery.fstab`. Adding full Android 13–16+ Keymint/Gatekeeper FBE decryption requires matching vendor crypto HAL blobs and is intentionally left as an optional manual post-bringup step so the recovery boots reliably first.
- **GKI `vendor_boot` Caution:** On Android 12–16+ devices where recovery lives inside `vendor_boot`, **never** flash an untested image directly over `vendor_boot_a`/`vendor_boot_b` without keeping a backup of your stock `vendor_boot.img` (already saved inside your ANI dump!).

## Bundled Kernel Modules (`recovery/root/vendor/lib/modules/`)

- `agdsp_pd.ko`
- `apsys-dvfs.ko`
- `audio_mem.ko`
- `cfg80211.ko`
- `core.ko`
- `cpufreq_userspace.ko`
- `dmc_drv.ko`
- `extcon-usb-gpio.ko`
- `ft8057m_spi_ht08.ko`
- `gc7272_spi_ht08.ko`
- `ims_bridge.ko`
- `ion_ipc_trusty.ko`
- `kts_sync.ko`
- `lcdbias_ocp2131.ko`
- `leds-sc27xx-bltc.ko`
- `ledtrig-pattern.ko`
- `mcdt_hw_r2p0.ko`
- `mipiserdes_base.ko`
- `musb_hdrc.ko`
- `nt36528_spi_ht08.ko`
- `phy-sprd-commonphy.ko`
- `pinctrl-sprd.ko`
- `pwm-sprd.ko`
- `sc27xx_adc.ko`
- `sc27xx-poweroff.ko`
- `sc27xx_tsensor_thermal.ko`
- `sc27xx-vibra.ko`
- `silead_fp.ko`
- `sla_core.ko`
- `snd-soc-sprd-card.ko`
- `snd-soc-sprd-codec-sc2730-power-dev.ko`
- `snd-soc-sprd-dummy-codec.ko`
- `spi-sprd.ko`
- `sprd_apipe.ko`
- `sprd_battery_info.ko`
- `sprd-bc1p2.ko`
- `sprd_camsys_pw_domain.ko`
- `sprd_coresight.ko`
- `sprd_cp_dvfs.ko`
- `sprd_cpu_cooling.ko`
- `sprd_ddr_dvfs.ko`
- `sprd-dma.ko`
- `sprd-dmabuf.ko`
- `sprd_flash_drv.ko`
- `sprd_map.ko`
- `sprd-platform-pcm-routing.ko`
- `sprd_pmic_refout.ko`
- `sprd_pmic_syscon.ko`
- `sprd_pmic_wdt.ko`
- `sprd_skin_thm.ko`
- `sprd_tcpm.ko`
- `sprd_trng.ko`
- `sprd_typec_displayport.ko`
- `sprd_uid.ko`
- `sprd_usbpinmux.ko`
- `sprd-vsp-pw-domain.ko`
- `thermal-generic-adc.ko`
- `trusty-tui.ko`
- `unisoc_binder.ko`
- `unisoc_gnss_dbg.ko`
- `unisoc-iommu.ko`
- `unisoc_last_kmsg.ko`
- `unisoc_mm_emem.ko`
- `unisoc_mm_reclaim.ko`
- `unisoc_multi_control.ko`
- `unisoc_userlog.ko`
- `unisoc_wcn_bsp.ko`
- `zsmalloc.ko`
- `audio_sipc.ko`
- `gpio.ko`
- `pinctrl.ko`
- `cma_heap.ko`
- `ums9230_serdes.ko`
- `sprd_audio_usb_offload.ko`
- `pinctrl-sprd-qogirl6.ko`
- `snd-soc-sprd-codec-sc2730.ko`
- `snd-soc-sprd-codec-sc2730-power.ko`
- `sprd-dmaengine-pcm.ko`
- `bq2560x-charger.ko`
- `mmdvfs.ko`
- `sprd_sensor.ko`
- `sprd_coresight-etm4x.ko`
- `sprd_coresight-funnel.ko`
- `sprd_coresight-replicator.ko`
- `sprd_coresight-tmc.ko`
- `flash_ic_ocp8137.ko`
- `sc27xx_pd.ko`
- `sc27xx_typec.ko`
- `sprd-charger-manager.ko`
- `phy-sprd-qogirl6.ko`
- `jpg.ko`
- `sprd_cpp.ko`
- `sprd-gsp.ko`
- `vpu.ko`
- `sprd_aphang.ko`
- `mali_kbase.ko`
- `system_heap.ko`
- `sprd_fm.ko`
- `sprd_wlan_combo.ko`
- `sprdbt_tty.ko`
- `unisoc_gnss_common_ctl_all.ko`
- `zram.ko`
- `audio-dsp-dump.ko`
- `audio-pipe.ko`
- `snd-soc-sprd-pdm-r2p0.ko`
- `snd-soc-sprd-vbc-v4.ko`
- `sprd_audcp_boot.ko`
- `sprd_audcp_dvfs.ko`
- `sprd-compr-2stage-dma.ko`
- `sprd_camera.ko`
- `sprd_coresight-apetb-ctrl.ko`
- `musb_sprd.ko`
- `sc27xx_fuel_gauge.ko`
- `sprd-drm.ko`
- `unisoc_gnss_pmnotify_ctl.ko`
- `snd-soc-sprd-vbc-fe.ko`
- `sprd_coresight-apetb-main.ko`
