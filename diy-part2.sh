#!/bin/bash
# 1. 修改默认管理 IP 为 192.168.5.1
sed -i 's/192.168.1.1/192.168.5.1/g' package/base-files/files/bin/config_generate

# 2. 修改默认主机名
sed -i 's/ImmortalWrt/OpenWrt-J4125/g' package/base-files/files/bin/config_generate

# 3. 首次开机自动设置网口：eth1 设为 WAN 口，eth0/eth2/eth3 全部划入 LAN 桥接
mkdir -p package/base-files/files/etc/uci-defaults
cat << 'EOF' > package/base-files/files/etc/uci-defaults/99-custom-network
#!/bin/sh
# 清理默认 br-lan 网桥端口列表，重新指定为 eth0 eth2 eth3
uci -q delete network.@device[0].ports
uci add_list network.@device[0].ports='eth0'
uci add_list network.@device[0].ports='eth2'
uci add_list network.@device[0].ports='eth3'

# 将 WAN 和 WAN6 接口绑定到 eth1
uci set network.wan.device='eth1'
uci set network.wan6.device='eth1'

uci commit network
exit 0
EOF
chmod +x package/base-files/files/etc/uci-defaults/99-custom-network
