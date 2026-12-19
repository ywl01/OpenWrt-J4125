#!/bin/bash
P="https://"
D="github.com"
BASE="${P}${D}"

# 1. 添加标准多包 Feeds 源 (Passwall全家桶 / Nikki / OpenClash / Alist / Lucky / MosDNS)
echo "src-git passwall_packages ${BASE}/xiaorouji/openwrt-passwall-packages.git;main" >> "feeds.conf.default"
echo "src-git passwall ${BASE}/xiaorouji/openwrt-passwall.git;main" >> "feeds.conf.default"
echo "src-git passwall2 ${BASE}/xiaorouji/openwrt-passwall2.git;main" >> "feeds.conf.default"
echo "src-git nikki ${BASE}/nikkinikki-org/OpenWrt-nikki.git;main" >> "feeds.conf.default"
echo "src-git openclash ${BASE}/vernesong/OpenClash.git;master" >> "feeds.conf.default"
echo "src-git alist ${BASE}/sbwml/luci-app-alist.git;main" >> "feeds.conf.default"
echo "src-git lucky ${BASE}/gdy666/luci-app-lucky.git;main" >> "feeds.conf.default"
echo "src-git mosdns ${BASE}/sbwml/luci-app-mosdns.git;v5" >> "feeds.conf.default"

# 2. 单仓库独立插件直接克隆到 package/ 目录（避免 feeds 索引结构报错）
git clone --depth 1 "${BASE}/tty228/luci-app-wechatpush.git" package/luci-app-wechatpush
git clone --depth 1 "${BASE}/sirpdboy/luci-app-advanced.git" package/luci-app-advanced
