# ProxyGuard for macOS

**v0.1 — experimental, manual firewall configuration** | [简体中文](README_CN.md)

A small proxy-aware launcher for Claude Desktop on macOS. It checks a local HTTP proxy before launching the app with an explicit Electron proxy argument. A separately configured LuLu firewall adds an outbound filtering layer. No subscription or privileged script is required for the launcher itself.

> Not a verified kill switch. This project cannot guarantee zero network leaks, location changes, service eligibility or protection from account restrictions. Use only where you are authorized to access the service.

## How it works

```mermaid
flowchart TD
    A[Launch script] --> B{HTTPS proxy check}
    B -->|Fails| C[Stop and notify]
    B -->|Passes| D[Launch Claude with proxy argument]
    D --> E[LuLu outbound filtering]
    E --> F[Loopback proxy]
    E -. intended block .-> G[Direct external connections]
```

## Quick start

1. Install [Claude Desktop](https://claude.com/download), a trusted local HTTP proxy and [LuLu](https://objective-see.org/products/lulu.html). Read [firewall setup](docs/lulu-setup.md) before launching.
2. Connect your proxy. The default endpoint is `127.0.0.1:1082`; adjust the port to match your client (see [Shadowrocket setup](docs/shadowrocket.md)).
3. Quit Claude with Cmd+Q, wait for helpers to exit, and from the project directory run:

```sh
bash scripts/check-proxy.sh
bash scripts/launch.sh
```

For another loopback port: `PROXYGUARD_PORT=8080 bash scripts/launch.sh`.

4. For a Dock shortcut, create an Automator **Application**, add **Run Shell Script**, and use `exec /bin/bash "$HOME/ProxyGuard/scripts/launch.sh"` (assuming the project is stored at `~/ProxyGuard`). Save the application and drag it to the Dock. Quit Claude before using the launcher again.
5. Check current sockets: `bash tests/network-check.sh`. See [validation and troubleshooting](docs/troubleshooting.md).

## Validation status

| Check | Status |
|---|---|
| Local HTTP proxy reachable while connected | Observed in original setup |
| Proxy unavailable after manual VPN disconnect | Observed in original setup |
| Claude connections to loopback proxy | Observed in a socket snapshot |
| Claude replies after adding LuLu app, helper and directory rules | Observed in original setup |
| Original Automator launcher | User reported setup completed |
| Revised repository scripts on macOS | Not tested |
| Direct-connection blocking under all conditions, abrupt disconnect, IPv6/UDP/DNS | Not verified |
| Other macOS versions and proxy clients | Not verified |

The original setup used LuLu 4.6.0 and Shadowrocket. The repository's revised launcher is not the exact script used in the original test: it additionally performs a TLS-verified HTTPS check, refuses to start over an existing Claude process, and validates the port.

## Limitations

Electron's `--proxy-server` applies to supported HTTP/HTTPS/WebSocket traffic, not necessarily every native component. LuLu cannot observe every macOS network flow; localhost, DNS, allow lists, other processes, updates and existing connections can affect coverage. The startup probe verifies one HTTPS request, not the proxy's identity, routing policy, all destinations, or continuous tunnel health. LuLu configuration is manual; the launcher does not detect whether LuLu is active. The project does not install or redistribute either third-party app.

## References

- [Electron command-line switches](https://www.electronjs.org/docs/latest/api/command-line-switches)
- [LuLu official documentation](https://objective-see.org/products/lulu.html)
- [LuLu releases](https://github.com/objective-see/LuLu/releases)

Original scripts and documentation: MIT license. Third-party names and software belong to their respective owners. Unaffiliated with Anthropic, Objective-See or Shadowrocket.
