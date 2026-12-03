# LuLu setup / 防火墙设置

Install from https://objective-see.org/products/lulu.html and approve the requested system extension and network/content filter in macOS Settings. Do not disable SIP or bypass certificate warnings. The original setup used version 4.6.0.

Quit Claude first. In LuLu Rules, add **Block** rules for any remote address (`*`) and any port (`*`) for these paths (verify they exist on your version):

- `/Applications/Claude.app`
- `/Applications/Claude.app/Contents/Frameworks/Claude Helper.app`
- `/Applications/Claude.app/Contents/` as a **folder** rule, displayed with a trailing `*` in the tested UI.

Keep Allow Localhost Traffic enabled for this baseline configuration; it permits all loopback traffic, not just port 1082. Review overlapping allow rules, global allow lists, DNS exceptions, and any new helpers. Do not enable broad exemptions simply to make an app work. More restrictive per-endpoint rules are a possible future experiment, not a validated feature of this project.

在 LuLu 中依次新增主程序、Helper、Contents 目录的任意地址/端口阻止规则，确认目录规则确实显示为通配目录而非单个程序。保留本地回环流量放行；这不是只放行 1082。不要对整个系统设置阻止规则。保持 LuLu 运行。

Re-launch through the script and review sockets and LuLu logs. A successful reply establishes functionality, not enforcement. To roll back, remove only the rules created for this project and restore settings you changed. Do not delete application files.

LuLu's official documentation notes that some network traffic may not pass through network extensions. Do not treat this as a complete firewall or proven kill switch.
