#!/bin/bash
P="https://"
D="github.com"
BASE="${P}${D}"

# 1. 升级 Go 语言编译环境至 26.x（OpenList、MosDNS v5、Nikki 等现代插件必需）
rm -rf feeds/packages/lang/golang
git clone --depth 1 -b 26.x "${BASE}/sbwml/packages_lang_golang" feeds/packages/lang/golang

# 2. 移除官方源中版本较旧的同名网络组件，避免与新版插件冲突
rm -rf feeds/packages/net/{xray-core,v2ray-core,v2ray-geodata,sing-box,chinadns-ng,mosdns}

# 3. 将所有第三方插件克隆到 package/custom/ 目录（已更新 Passwall 最新组织路径）
mkdir -p package/custom
git clone --depth 1 -b main "${BASE}/Openwrt-Passwall/openwrt-passwall-packages.git" package/custom/passwall_packages
git clone --depth 1 -b main "${BASE}/Openwrt-Passwall/openwrt-passwall.git" package/custom/passwall
git clone --depth 1 -b main "${BASE}/Openwrt-Passwall/openwrt-passwall2.git" package/custom/passwall2
git clone --depth 1 -b main "${BASE}/nikkinikki-org/OpenWrt-nikki.git" package/custom/nikki
git clone --depth 1 -b master "${BASE}/vernesong/OpenClash.git" package/custom/openclash
git clone --depth 1 -b main "${BASE}/sbwml/luci-app-openlist2.git" package/custom/openlist
git clone --depth 1 -b main "${BASE}/gdy666/luci-app-lucky.git" package/custom/lucky
git clone --depth 1 -b v5 "${BASE}/sbwml/luci-app-mosdns.git" package/custom/mosdns
git clone --depth 1 "${BASE}/sirpdboy/luci-app-advanced.git" package/custom/luci-app-advanced
