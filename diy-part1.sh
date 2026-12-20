#!/bin/bash
P="https://"
D="github.com"
BASE="${P}${D}"

# 1. 添加标准多包 Feeds 源 (Passwall全家桶 / Nikki / OpenClash / OpenList / Lucky / MosDNS)
echo "src-git passwall_packages ${BASE}/xiaorouji/openwrt-passwall-packages.git;main" >> "feeds.conf.default"
echo "src-git passwall ${BASE}/xiaorouji/openwrt-passwall.git;main" >> "feeds.conf.default"
echo "src-git passwall2 ${BASE}/xiaorouji/openwrt-passwall2.git;main" >> "feeds.conf.default"
echo "src-git nikki ${BASE}/nikkinikki-org/OpenWrt-nikki.git;main" >> "feeds.conf.default"
echo "src-git openclash ${BASE}/vernesong/OpenClash.git;master" >> "feeds.conf.default"
echo "src-git openlist ${BASE}/sbwml/luci-app-openlist2.git;main" >> "feeds.conf.default"
echo "src-git lucky ${BASE}/gdy666/luci-app-lucky.git;main" >> "feeds.conf.default"
echo "src-git mosdns ${BASE}/sbwml/luci-app-mosdns.git;v5" >> "feeds.conf.default"

# 2. 克隆独立单包插件 (网页高级设置与文件管理)
git clone --depth 1 "${BASE}/sirpdboy/luci-app-advanced.git" package/luci-app-advanced
