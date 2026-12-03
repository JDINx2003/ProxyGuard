# Validation and troubleshooting / 验证与排查

## Before use

- Check that LuLu is active and its outbound rules actually match the application and helpers. Inspect global exemptions and allow lists.
- Check the local port with the proxy connected and disconnected, with Claude fully quit.
- Reconnect, start with the launcher and verify ordinary application functionality. Inspect `bash tests/network-check.sh`; the expected observed endpoint is the loopback proxy. A socket snapshot cannot detect all flows.
- Do not deliberately risk authenticated traffic to prove enforcement. A proper disconnect experiment should use a disposable, non-authenticated test target and independent packet/flow monitoring; include new connections, existing connections, IPv4, IPv6, UDP, DNS, sleep/resume, app updates, and manual/abrupt disconnects. No such comprehensive test has been completed.

## Common issues

- Proxy probe fails: check client status, actual HTTP port and TLS errors. Never use `curl -k` to silence a certificate mismatch.
- Claude already running: quit with Cmd+Q and wait for helpers; avoid killing arbitrary processes.
- Claude cannot connect: inspect LuLu rules and loopback setting; do not broadly allow every destination to work around a failure.
- Shortcut fails: verify the absolute path to launch.sh and that the project folder still exists.
- Updates: review binary paths and rules again. The launcher does not enforce firewall status.

排查时先确认代理端口、证书校验与防火墙规则。不要公开真实 IP、账号标识、Cookie、节点订阅链接或完整私人日志。回滚只删除本项目相关规则和启动器，不修改 Claude 应用文件。
