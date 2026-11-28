# SPDX-License-Identifier: GPL-2.0-only
#
# Copyright (c) 2025 ImmortalWrt.org

include $(TOPDIR)/rules.mk

PKG_NAME:=aic8800
PKG_RELEASE:=1

PKG_SOURCE_PROTO:=git
PKG_SOURCE_URL:=https://github.com/radxa-pkg/aic8800.git
PKG_SOURCE_DATE:=2026-03-10
PKG_SOURCE_VERSION:=89f865b80f5f2ba6c0711c560e1d0191e87a1bf0
PKG_MIRROR_HASH:=fb54d2ac13109cf49c1b981424f26e3cc595826f033392284f6b3835a162e069

PKG_LICENSE:=GPL-2.0-only
PKG_BUILD_PARALLEL:=1

include $(INCLUDE_DIR)/kernel.mk
include $(INCLUDE_DIR)/package.mk

AIC8800_SDIO_DIR:=$(PKG_BUILD_DIR)/src/SDIO/driver_fw
AIC8800_SDIO_FW_PATH:=/lib/firmware/aic8800/sdio

define KernelPackage/aic8800-sdio
  SUBMENU:=Wireless Drivers
  TITLE:=AICSemi AIC8800 SDIO Wi-Fi and Bluetooth support
  URL:=https://github.com/radxa-pkg/aic8800
  DEPENDS:=+kmod-cfg80211 +kmod-mmc +kmod-bluetooth \
	+@DRIVER_11AC_SUPPORT +@DRIVER_11AX_SUPPORT
  FILES:= \
	$(AIC8800_SDIO_DIR)/driver/aic8800/aic8800_bsp/aic8800_bsp.ko \
	$(AIC8800_SDIO_DIR)/driver/aic8800/aic8800_fdrv/aic8800_fdrv.ko
  AUTOLOAD:=$(call AutoProbe,aic8800_bsp aic8800_fdrv)
endef

define KernelPackage/aic8800-sdio/description
  FullMAC cfg80211 driver for the SDIO variants of the AICSemi AIC8800
  family of Wi-Fi 6 and Bluetooth combo chips. The Bluetooth HCI
  transport runs over SDIO inside the same module. The firmware of the
  chip in use is packaged separately.
endef

define Package/aic8800-firmware-d80-sdio
  SECTION:=firmware
  CATEGORY:=Firmware
  TITLE:=AICSemi AIC8800D80 SDIO firmware
  URL:=https://github.com/radxa-pkg/aic8800
  DEPENDS:=+kmod-aic8800-sdio
  PKGARCH:=all
  LICENSE:=LicenseRef-AICSemi
  LICENSE_FILES:=
endef

define Package/aic8800-firmware-d80-sdio/description
  Wi-Fi and Bluetooth firmware and Bluetooth patches the aic8800 SDIO
  driver loads for the AIC8800D80.
endef

define Package/aic8800-userconfig-d80
  SECTION:=firmware
  CATEGORY:=Firmware
  TITLE:=AICSemi AIC8800D80 reference RF configuration
  URL:=https://github.com/radxa-pkg/aic8800
  DEPENDS:=+kmod-aic8800-sdio
  PKGARCH:=all
  LICENSE:=LicenseRef-AICSemi
  LICENSE_FILES:=
endef

define Package/aic8800-userconfig-d80/description
  Transmit power per rate, per-channel power offsets and crystal trim
  of the AICSemi reference design for the AIC8800D80, which the aic8800
  driver applies in place of its built-in values. This is data of the
  RF design, to be replaced by the values of the board where they
  differ.
endef

NOSTDINC_FLAGS:= \
	$(KERNEL_NOSTDINC_FLAGS) \
	-I$(PKG_BUILD_DIR) \
	-I$(STAGING_DIR)/usr/include/mac80211-backport/uapi \
	-I$(STAGING_DIR)/usr/include/mac80211-backport \
	-I$(STAGING_DIR)/usr/include/mac80211/uapi \
	-I$(STAGING_DIR)/usr/include/mac80211 \
	-include backport/autoconf.h \
	-include backport/backport.h \
	-DBUILD_OPENWRT \
	-Wno-error=missing-prototypes

define Build/Compile
	+$(KERNEL_MAKE) $(PKG_JOBS) \
		M="$(AIC8800_SDIO_DIR)/driver/aic8800" \
		NOSTDINC_FLAGS="$(NOSTDINC_FLAGS)" \
		CONFIG_AIC_FW_PATH="$(AIC8800_SDIO_FW_PATH)" \
		CONFIG_AIC8800_BTLPM_SUPPORT=n \
		CONFIG_SDIO_BT=y \
		modules
endef

define Package/aic8800-firmware-d80-sdio/install
	$(INSTALL_DIR) $(1)$(AIC8800_SDIO_FW_PATH)
	$(INSTALL_DATA) \
		$(AIC8800_SDIO_DIR)/fw/aic8800D80/fmacfwbt_8800d80_u02.bin \
		$(AIC8800_SDIO_DIR)/fw/aic8800D80/fmacfwbt_8800d80_h_u02.bin \
		$(AIC8800_SDIO_DIR)/fw/aic8800D80/fw_adid_8800d80_u02.bin \
		$(AIC8800_SDIO_DIR)/fw/aic8800D80/fw_patch_8800d80_u02.bin \
		$(AIC8800_SDIO_DIR)/fw/aic8800D80/fw_patch_8800d80_u02_ext0.bin \
		$(AIC8800_SDIO_DIR)/fw/aic8800D80/fw_patch_table_8800d80_u02.bin \
		$(1)$(AIC8800_SDIO_FW_PATH)/
endef

define Package/aic8800-userconfig-d80/install
	$(INSTALL_DIR) $(1)$(AIC8800_SDIO_FW_PATH)
	$(INSTALL_DATA) \
		$(AIC8800_SDIO_DIR)/fw/aic8800D80/aic_userconfig_8800d80.txt \
		$(1)$(AIC8800_SDIO_FW_PATH)/
endef

$(eval $(call KernelPackage,aic8800-sdio))
$(eval $(call BuildPackage,aic8800-firmware-d80-sdio))
$(eval $(call BuildPackage,aic8800-userconfig-d80))
