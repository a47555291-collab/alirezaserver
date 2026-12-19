<div align="center">

![Alireza Server](assets/cover.svg)

**English** · [فارسی 🇮🇷](README.fa.md)

![Release candidate](https://img.shields.io/badge/release-0.8.0--rc.17-998fff?style=flat-square) ![Linux](https://img.shields.io/badge/Linux-amd64-68dfca?style=flat-square) ![Ubuntu](https://img.shields.io/badge/Ubuntu-24.04-f98a56?style=flat-square) ![Debian](https://img.shields.io/badge/Debian-12%20%7C%2013-e07198?style=flat-square)

[🚀 Install](#install) · [📸 Screenshots](GALLERY.md) · [🔑 Get a license](https://t.me/Alirezaserver2bot) · [🛡 Security](SECURITY.md)

</div>

Manage Nova inbounds, OpenVPN clients, DNS and subscription delivery from a single dashboard. Use the web storefront or Telegram to sell your services. The [license bot](https://t.me/Alirezaserver2bot) manages access to the panel itself.

![Manual inbound editor](assets/inbound1240.png)

## Install

Use a fresh **Ubuntu 24.04** or **Debian 12/13** server on **x86-64** with sudo, Internet access and a recovery console. Back up existing services off-host first. The installer changes system services and networking, and downloads additional components. It needs an available DNS listener on the selected IP.

### 🚀 One-command installation

Run in an empty directory with `curl` installed. No Git required. Omit `sudo` as root. The [launcher](get.sh) verifies the installer checksum and Bash syntax. Keep `install.sh` here for maintenance.

```bash
curl -fsSL --retry 3 https://raw.githubusercontent.com/a47555291-collab/alirezaserver/main/get.sh -o get.sh && sudo bash get.sh
```

### Experimental shared ports

Test on a disposable Linux host with console recovery and off-host backups first. The main branch command applies only after publication. For a local copy use `sudo bash install.sh`. Initial setup builds the modified DNS-UI locally using Go 1.27.4, pinned modules and geo downloads. The build needs network access and free disk space. Performance on 1 GiB RAM has not been validated.

The migration re-enables local L7 once. It preserves later user changes. The integrated engine listens on internal TCP 18080 and 18443. Do not expose these ports. nftables redirects inbound web traffic to the engine. ACME, the panel host and unmatched names go to Nova or Xray. Keep panel names out of proxy groups. Check A/AAAA records and provider ingress for TCP 80 and 443. Policy table 30241 and priority 3024 must be free. Test both authorized and denied clients, public TLS, VPN sessions and reboot recovery before production use.

For emergency direct web access run `sudo systemctl stop alireza-dns-ui` from SSH. This also stops DNS temporarily. Inspect `journalctl -u alireza-dns-ui` if shared-front fails.

Stop if verification fails. Once installation finishes, open the panel address printed by the installer. Run `sudo alireza` to access the terminal menu.

> [!IMPORTANT]
> This is a release candidate. Validate it on a staging server before moving active subscribers. Live payments, sustained operation on 1 GiB RAM and end-to-end testing across every supported protocol are still unverified.

## Inside the panel

| Workspace | What you can do |
| --- | --- |
| 🌐 Inbounds | Create a manual listener, choose transport and security settings, or manage OpenVPN clients from the inbound card. |
| 📊 Subscriptions | Review usage, link an eligible service to a Nova account and download OpenVPN profiles separately. |
| 🛰 DNS | Manage a DNS-UI instance and client registration. |
| 🛒 Commerce | Configure plans, website checkout, Telegram sales and reseller offers. Merchant accounts are required for live payments. |
| ✨ Agent | Review proposed inbound changes, inspect active OpenVPN sessions and restart failed enabled instances after confirmation. |
| 🧰 Operations | Check health, back up add-on data and troubleshoot from the 35-option terminal menu. |

<table><tr><td><img src="assets/agent1340.png" alt="Agent"></td><td><img src="assets/bot1340.png" alt="Telegram service manager"></td></tr><tr><td><img src="assets/store1280.png" alt="Storefront"></td><td><img src="assets/subscription1340.png" alt="Subscription usage"></td></tr></table>

[View all mobile and desktop screenshots →](GALLERY.md) · Preview data is illustrative.

## 🔑 Plans and activation

The basic plan includes **one local node and one account**. Nova and OpenVPN accounts count toward the user allowance. External legacy accounts, DNS clients and admins are counted separately.

1. Open [@Alirezaserver2bot](https://t.me/Alirezaserver2bot) and send `/start`.
2. Choose an available plan and pay with Telegram Stars. Find issued keys under `/licenses`.
3. In the owner dashboard, select **License**, paste the key and click **Activate**.

A key binds to one installation. The license service receives the key, a random installation identifier and aggregate user and node counts over HTTPS. Checks run every 15 minutes. A previously verified plan can stay active offline for up to 24 hours, subject to expiry. Falling back to Basic restricts new accounts and nodes without erasing existing records. For payment help use `/paysupport` in the bot.

## Terminal reference

| Command | Purpose |
| --- | --- |
| `sudo alireza` | Open the interactive menu |
| `sudo alireza panels` | Show access addresses |
| `sudo bash install.sh --check` | Check installation health |
| `sudo bash install.sh --diagnose` | Show diagnostics |
| `sudo bash install.sh --backup` | Back up add-on data |
| `sudo bash install.sh --repair-cli` | Restore the terminal launcher |
| `sudo bash install.sh --update-status` | Check the last update result |

> [!WARNING]
> Menu option **35** removes the local installation and its data after confirmation. Keep backups off the server. Unlinking a subscription shortcut does not revoke the underlying provider credentials.

## Compatibility and source

Fresh installations use the native editor. Protocols exclusive to an older VPN-UI engine still require that engine. Linking a service adds it to the subscription **web page**. Client-specific import formats differ.

[Release notes](CHANGELOG.md) · [Component notices](NOTICE.md) · [Contributing](CONTRIBUTING.md) · [License](LICENSE)

## Automatic ingress and TLS

The installer manages AZ_PANEL_WEB in the host INPUT path before UFW. It permits TCP 80/443 and their connection-tracked DNS redirects. Keep 18080, 18443, 18185 and 8088 private. Every minute it checks enabled local Nova ports against live Xray and sing-box sockets. DNS and OpenVPN retain separate rules. UFW status alone does not show these rules. Inspect with `sudo iptables -S AZ_PANEL_WEB`. Use the installer rollback before removing the files.

Allow web traffic and required service ports at your provider. Public HTTP validation must reach this host. Check certificates with `sudo alireza tls-status`. Basic quota errors now return HTTP 409 on native user creation.
