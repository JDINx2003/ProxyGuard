# ProxyGuard for macOS

**v0.1 — 实验性工具，防火墙需手动配置** | [English](README.md)

为 macOS 上的 Claude Desktop 提供轻量级代理启动器。启动前检测本地 HTTP 代理，检测通过后附加 Electron 代理参数；另行配置 LuLu 出站防火墙，减少意外直连风险。不修改应用签名，不需要付费订阅。

> 不是已经验证的 Kill Switch，不能保证零泄露、服务地区资格或账号安全。请遵守服务条款及所在地适用规定。

## 使用方法

1. 安装 Claude Desktop、可信的本地 HTTP 代理客户端与 [LuLu](https://objective-see.org/products/lulu.html)。先阅读 [LuLu 配置](docs/lulu-setup.md)。
2. 开启代理，确认 HTTP 端口（默认 `127.0.0.1:1082`），参考 [Shadowrocket 配置](docs/shadowrocket.md)。
3. Cmd+Q 退出 Claude，等待辅助进程退出，在项目目录打开终端：

```sh
bash scripts/check-proxy.sh
bash scripts/launch.sh
```

其他端口示例：`PROXYGUARD_PORT=8080 bash scripts/launch.sh`。

4. Dock 快捷启动：打开「自动操作」→「应用程序」→「运行 Shell 脚本」，若项目存放在 `~/ProxyGuard`，填入 `exec /bin/bash "$HOME/ProxyGuard/scripts/launch.sh"`，保存并拖入 Dock。已经运行的 Claude 必须先退出。
5. 运行 `bash tests/network-check.sh` 查看网络连接快照，参考 [验证与故障排查](docs/troubleshooting.md)。

## 已观察到的结果

- 原配置中，代理打开时可访问 HTTPS，关闭时端口不可用。
- Claude 网络连接快照中观察到本地代理连接。
- 添加 LuLu 主程序、Helper 和目录规则后，Claude 仍能正常回复。
- 原 Automator 启动器已配置成功。

当前仓库脚本额外加入 TLS 证书验证的 HTTPS 探测、端口校验、已运行进程检查；新版脚本尚未在 macOS 上实测。VPN 突然断开、完整 IPv6/UDP/DNS 覆盖和跨版本兼容性均未验证。

## 局限

启动前检测不等于持续监控。Electron 参数仅覆盖其支持的协议和组件。LuLu 允许本地回环流量时，并不只放行指定代理端口；允许 DNS、允许列表、外部辅助进程以及 macOS 网络扩展的覆盖范围也会影响效果。启动器不会确认 LuLu 是否正在运行，不负责安装或修改防火墙规则。

参考：[Electron 官方文档](https://www.electronjs.org/docs/latest/api/command-line-switches) · [LuLu 官方文档](https://objective-see.org/products/lulu.html) · [LuLu 发布记录](https://github.com/objective-see/LuLu/releases)

MIT 许可仅适用于本项目原创脚本与文档。本项目与相关第三方厂商无隶属关系。
