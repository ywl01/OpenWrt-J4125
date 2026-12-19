#!/bin/bash
P="https://"
D="github.com"
BASE="${P}${D}"

# 1. 添加 Passwall 依赖与主程序源 (支持 AnyTLS)
echo "src-git passwall_packages ${BASE}/xiaorouji/openwrt-passwall-packages.git;main" >> "feeds.conf.default"
echo "src-git passwall ${BASE}/xiaorouji/openwrt-passwall.git;main" >> "feeds.conf.default"
echo "src-git passwall2 ${BASE}/xiaorouji/openwrt-passwall2.git;main" >> "feeds.conf.default"

# 2. 添加 Nikki (支持最新 Mihomo 内核与 AnyTLS)
echo "src-git nikki ${BASE}/nikkinikki-org/OpenWrt-nikki.git;main" >> "feeds.conf.default"

# 3. 添加 OpenClash
echo "src-git openclash ${BASE}/vernesong/OpenClash.git;master" >> "feeds.conf.default"

# 4. 添加 Alist 网盘挂载
echo "src-git alist ${BASE}/sbwml/luci-app-alist.git;main" >> "feeds.conf.default"

# 5. 添加 Lucky (全能内网穿透/DDNS/反代/端口转发)
echo "src-git lucky ${BASE}/gdy666/luci-app-lucky.git;main" >> "feeds.conf.default"

# 6. 添加 MosDNS (高性能 DNS 分流)
echo "src-git mosdns ${BASE}/sbwml/luci-app-mosdns.git;v5" >> "feeds.conf.default"

# 7. 添加微信推送
echo "src-git wechatpush ${BASE}/tty228/luci-app-wechatpush.git;master" >> "feeds.conf.default"

# 8. 添加纯净无冲突的高级设置 (自带网页文件管理与配置编辑)
echo "src-git advanced ${BASE}/sirpdboy/luci-app-advanced.git;main" >> "feeds.conf.default"
