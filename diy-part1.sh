#!/bin/bash
# 1. 添加 Passwall 依赖与主程序源 (支持 AnyTLS)
echo "src-git passwall_packages https://github.com" >> "feeds.conf.default"
echo "src-git passwall https://github.com" >> "feeds.conf.default"
echo "src-git passwall2 https://github.com" >> "feeds.conf.default"

# 2. 添加 Nikki (支持最新 Mihomo 内核与 AnyTLS)
echo "src-git nikki https://github.com" >> "feeds.conf.default"

# 3. 添加 OpenClash
echo "src-git openclash https://github.com" >> "feeds.conf.default"

# 4. 添加 Alist 网盘挂载
echo "src-git alist https://github.com" >> "feeds.conf.default"

# 5. 添加 Lucky (全能内网穿透/DDNS/反代/端口转发)
echo "src-git lucky https://github.com" >> "feeds.conf.default"

# 6. 添加 MosDNS (高性能 DNS 分流)
echo "src-git mosdns https://github.com" >> "feeds.conf.default"

# 7. 添加微信推送
echo "src-git wechatpush https://github.com" >> "feeds.conf.default"

# 8. 添加综合插件库 (提供文件管理、高级设置、定时重启等实用小工具)
echo "src-git kenzo https://github.com" >> "feeds.conf.default"

