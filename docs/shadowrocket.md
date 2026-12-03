# Local HTTP proxy / 本地代理

In Shadowrocket on macOS, locate Settings → Proxy and verify the local HTTP proxy port. In the original setup the endpoint was `127.0.0.1:1082`. No subscription configuration, routing changes, or certificate installation is required by this project. Do not expose the proxy on your LAN.

在小火箭的「设置 → 代理」中核对 HTTP 端口；默认值以自己客户端为准。其他支持本地 HTTP 代理的客户端理论上也可用，但尚未实测。

Connect the proxy, then run `bash scripts/check-proxy.sh`. Quit Claude before disconnecting the proxy and repeat the check. It should fail if the local proxy stops serving requests. If it still succeeds, this launcher cannot infer that your VPN is disconnected. The test accesses example.com without authenticating to Claude; it does not prove traffic is tunneled or establish the exit location.
