#
# Copyright (C) 2006-2020 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#
include $(TOPDIR)/rules.mk

PKG_NAME:=firmware-utils
PKG_RELEASE:=1

PKG_SOURCE_PROTO:=git
PKG_SOURCE_URL=https://github.com/dangowrt/firmware-utils.git
PKG_SOURCE_DATE:=2026-11-27
PKG_SOURCE_VERSION:=8b7e82288d23c757663316dcfbdc326414037bba
PKG_MIRROR_HASH:=58132d3f3aa4ebce1e8e702924b7d263cdb50b22505c77735abd1aace596ebd9

include $(INCLUDE_DIR)/host-build.mk
include $(INCLUDE_DIR)/cmake.mk

$(eval $(call HostBuild))
