#!/bin/bash

shopt -s extglob
SHELL_FOLDER=$(dirname $(readlink -f "$0"))

#bash $SHELL_FOLDER/../common/kernel_6.6.sh

sed -i '/bootargs-.* = " root=\/dev\/fit0 rootwait";/d' target/linux/mediatek/dts/*

sed -i "s/-stock//g" package/boot/uboot-envtools/files/mediatek_filogic
sed -i "s/-stock//g" target/linux/mediatek/filogic/base-files/etc/board.d/01_leds
sed -i "s/-stock//g" target/linux/mediatek/filogic/base-files/etc/board.d/02_network
sed -i "s/-stock//g" target/linux/mediatek/base-files/lib/preinit/05_set_preinit_iface

sed -i "s/openwrt-mediatek-filogic/kwrt-mediatek-filogic/g" target/linux/mediatek/image/filogic.mk

wget -N https://github.com/dailook/immortalwrt-mt798x-23.05/raw/refs/heads/openwrt-23.05/target/linux/generic/backport-5.4/498-mtd-spinor-Add-support-BY25Q256FS.patch -P target/linux/generic/backport-6.6/

