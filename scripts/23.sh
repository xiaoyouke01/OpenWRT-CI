#!/bin/bash

# 1. 修改默认 IP
sed -i '/lan)/s/192\.168\.[0-9.]*/192.168.100.253/' package/base-files/files/bin/config_generate
# ==============================================================================

# 2.移除要替换的包
#rm -rf feeds/packages/net/frp
rm -rf feeds/packages/lang/golang
rm -rf feeds/packages/lang/rust
#rm -rf feeds/packages/net/{xray-core,v2ray-geodata,sing-box,chinadns-ng,dns2socks,hysteria,ipt2socks,microsocks,naiveproxy,shadowsocks-libev,shadowsocks-rust,shadowsocksr-libev,simple-obfs,tcping,trojan-plus,tuic-client,v2ray-plugin,xray-plugin,geoview,shadow-tls}
#rm -rf feeds/luci/applications/luci-app-netdata

# 4. 更新 golang 和 rust
git clone https://github.com/sbwml/packages_lang_golang -b 27.x feeds/packages/lang/golang
git clone https://github.com/sbwml/packages_lang_rust feeds/packages/lang/rust
#git_sparse_clone openwrt-25.12 https://github.com/openwrt/packages lang/rust
#mv package/rust feeds/packages/lang/rust
# ==============================================================================

# 5. 主题与常规插件
# 添加argon主题
#git clone --depth=1 -b master https://github.com/jerrykuku/luci-theme-argon package/luci-theme-argon
#git clone --depth=1 -b master https://github.com/jerrykuku/luci-app-argon-config package/luci-app-argon-config
# 添加Lucky
#git clone --depth=1 -b main https://github.com/gdy666/luci-app-lucky package/lucky
