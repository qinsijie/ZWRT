# SPDX-License-Identifier: GPL-2.0-only
#
# Skyworth SK-D840N (China Mobile GPON/XG-PON ONU, vid=5/TDY0A):
# ZX279133, 512 MiB DDR3, 256 MiB UNIM SPI-NAND (32 MiB zxboot 0x99999999
# pure-FIT slot at OEM kernel0 @0x200000 + 164 MiB dynamic UBI @0x5c00000,
# keeping OEM kernel1 @0x2200000 and all factory calibration/config partitions
# read-only), 1x 2.5G RTL8221B (@ MDIO1 PHY5) + 3x 1G + dual USB.
# Optical BOSA calibration (UX3361 MCU / GN28L95) is loaded automatically from
# the read-only JFFS2 "wlan" partition by zte-pon-calibrate.

define Device/skyworth_sk-d840n
  $(Device/zte-xgpon-onu-zxboot-ubi)
  DEVICE_VENDOR := Skyworth
  DEVICE_MODEL := SK-D840N
  DEVICE_DTS := zx279133-skyworth-d840n
  DEVICE_DTS_CONFIG := conf@133
  SUPPORTED_DEVICES += skyworth,sk-d840n
endef
TARGET_DEVICES += skyworth_sk-d840n
