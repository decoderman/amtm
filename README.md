## amtm - the Asuswrt-Merlin Terminal Menu

amtm is a shell-based front end that manages popular scripts for wireless routers running [Asuswrt-Merlin](https://github.com/Asuswrt-Merlin) firmware.

> **License:** GPLv3 with additional terms (§7c/§7e) — see [`NOTICE.md`](./NOTICE.md). The code is free to fork and modify; the name **amtm** is reserved for this project — see [`TRADEMARK.md`](./TRADEMARK.md) before publishing a rebrand or fork.

Starting with Asuswrt-Merlin 384.15, amtm is included in the firmware.

**The file /amtm_fw/amtm is for firmware inclusion only**.

See the Asuswrt-Merlin wiki for the [usage of this firmware version](https://github.com/Asuswrt-Merlin/asuswrt-merlin.ng/wiki/AMTM).

News and more about amtm at [The home of amtm and Diversion](https://diversion.ch).
Discussion about [amtm - the Asuswrt-Merlin Terminal Menu](https://www.snbforums.com/forums/asuswrt-merlin-addons.60/?prefix_id=16).

**Note that amtm file serving is hosted on the [amtm and Diversion website](https://diversion.ch)**.

amtm v7.4 SHA-256 hash:
```Shell
c6410234caa76f7e1c17ce3b7ee3aad84da1cd216a27a71dcc2986196d3e4afb
```
amtm Public key:
```Shell
-----BEGIN PUBLIC KEY-----
MHYwEAYHKoZIzj0CAQYFK4EEACIDYgAEYVCZ8SJ7neGmmETP+7Naa3mYVk+dwvzY
pwV/m9+AgKnfTF3ASBxNnWur5CQoWnmbhwLUwpAYBbMNyiT48zEBXCy2Ky002UlQ
XZCO1By2sjg/phIhQ08PaKFsGxr5+Ufv
-----END PUBLIC KEY-----
```

### How to start amtm in Asuswrt-Merlin firmware 384.15 and newer
Enter this into your favorite SSH terminal:

```Shell
amtm
```

**Note that the standalone amtm legacy version for Asuswrt-Merlin firmware older than 384.15 is discontinued and no longer maintained. It remains at version 6.3, released on January 31 2026**

### Supported scripts in amtm

| Script name | Maintainer(s) | Infos |
|--------|------------|------|
| Diversion | thelonelycoder | [Link](https://www.snbforums.com/forums/asuswrt-merlin-addons.60/?prefix_id=10&starter_id=25480) |
| Skynet | Adamm | [Link](https://www.snbforums.com/forums/asuswrt-merlin-addons.60/?prefix_id=14) |
| Skynet Zero | underdose | [Link](https://www.snbforums.com/threads/skynet-zero-a-swapless-fork-of-skynet.97604/) |
| FlexQoS | dave14305, AMTM-OSR team | [Link](https://www.snbforums.com/forums/asuswrt-merlin-addons.60/?prefix_id=8&starter_id=58901) |
| YazFi | Jack Yaz, AMTM-OSR team | [Link](https://www.snbforums.com/forums/asuswrt-merlin-addons.60/?prefix_id=13&starter_id=53009) |
| scribe | cmkelley, AMTM-OSR team | [Link](https://www.snbforums.com/forums/asuswrt-merlin-addons.60/?prefix_id=7) |
| unbound Manager | Martineau | [Link](https://www.snbforums.com/forums/asuswrt-merlin-addons.60/?prefix_id=5) |
| connmon | Jack Yaz, AMTM-OSR team | [Link](https://www.snbforums.com/forums/asuswrt-merlin-addons.60/?prefix_id=18&starter_id=53009) |
| ntpMerlin | Jack Yaz, AMTM-OSR team | [Link](https://www.snbforums.com/forums/asuswrt-merlin-addons.60/?prefix_id=22&starter_id=53009) |
| scMerlin | Jack Yaz, AMTM-OSR team | [Link](https://www.snbforums.com/forums/asuswrt-merlin-addons.60/?prefix_id=23&starter_id=53009) |
| spdMerlin | Jack Yaz, AMTM-OSR team | [Link](https://www.snbforums.com/forums/asuswrt-merlin-addons.60/?prefix_id=19&starter_id=53009) |
| uiDivStats | Jack Yaz, AMTM-OSR team | [Link](https://www.snbforums.com/forums/asuswrt-merlin-addons.60/?prefix_id=15&starter_id=53009) |
| uiScribe | Jack Yaz, AMTM-OSR team | [Link](https://www.snbforums.com/forums/asuswrt-merlin-addons.60/?prefix_id=24&starter_id=53009) |
| DNSCrypt | bigeyes0x0, SomeWhereOverTheRainBow | [Link](https://www.snbforums.com/forums/asuswrt-merlin-addons.60/?prefix_id=29&starter_id=64179) |
| YazDHCP | Jack Yaz, AMTM-OSR team | [Link](https://www.snbforums.com/forums/asuswrt-merlin-addons.60/?prefix_id=31&starter_id=53009) |
| Vnstat | dev_null, AMTM-OSR team | [Link](https://www.snbforums.com/threads/beta-2-vnstat-on-merlin-ui-cli-and-email-data-use-monitoring-with-full-install-and-menu.70727/) |
| WireGuard Session Manager | Martineau | [Link](https://www.snbforums.com/forums/asuswrt-merlin-addons.60/?prefix_id=32&starter_id=13215) |
| Asuswrt-Merlin-AdGuardHome-Installer | SomeWhereOverTheRainBow | [Link](https://www.snbforums.com/threads/new-release-asuswrt-merlin-adguardhome-installer.76506/) |
| VPNMON-R3 | Viktor Jaep | [Link](https://www.snbforums.com/forums/asuswrt-merlin-addons.60/?prefix_id=36) |
| RTRMON | Viktor Jaep | [Link](https://www.snbforums.com/forums/asuswrt-merlin-addons.60/) |
| WICENS | Maverickcdn | [Link](https://www.snbforums.com/threads/wicens-wan-ip-change-email-notification-script.69294/) |
| KILLMON | Viktor Jaep | [Link](https://www.snbforums.com/threads/killmon-v1-05-feb-20-2023-ip4-ip6-vpn-kill-switch-monitor-configurator.81758/) |
| Dual WAN Failover | Ranger802004 | [Link](https://www.snbforums.com/threads/dual-wan-failover-v2-0-2-release.83674/) |
| BACKUPMON | Viktor Jaep | [Link](https://www.snbforums.com/threads/backupmon-v1-22-oct-2-2023-backup-restore-your-router-jffs-nvram-external-usb-drive.86645/) |
| Domain-based VPN Routing | Ranger802004 | [Link](https://www.snbforums.com/threads/domain-based-vpn-routing-script.79264/) |
| MerlinAU Firmware Auto-Updater | ExtremeFiretop | [Link](https://www.snbforums.com/threads/introducing-merlinau-the-ultimate-firmware-auto-updater-addon.88577/) |
| TAILMON Tailscale installer | Viktor Jaep | [Link](https://www.snbforums.com/threads/release-tailmon-v1-0-8-may-3-2024-wireguard-based-tailscale-installer-configurator-and-monitor.89860/) |
| WXMON Localized Weather Monitoring | Viktor Jaep | [Link](https://www.snbforums.com/threads/release-wxmon-v2-1-1-jul-3-2025-localized-weather-monitoring-extended-forecasts-including-aviation-metars-and-tafs-us-global.83479/) |
| ModSyslogUI System Log page UI filtering | kstamand | [Link](https://www.snbforums.com/threads/modsyslogui-v1-0-1-update-add-on-providing-system-log-page-ui-filtering-capabilities.96496/) |
| Unbound Stats for Asuswrt-Merlin | juched78, Martinski | [Link](https://www.snbforums.com/threads/unbound-stats-for-asuswrt-merlin-v1-4-6-2026-mar-28-generate-stats-for-unbound.95533/) |
| Wireless Report for AiMesh | JB_1366 | [Link](https://www.snbforums.com/threads/wireless-report-for-aimesh-v1-3-6-apr-11-2026.96861/) |
| Knock - Router Commands for non-admin users | rung | [Link](https://www.snbforums.com/threads/knock-v2-0-updated-1may2026-router-commands-for-non-admin-users.96390/) |
| Auto SSH-Key - SSH Keygen for AiMesh devices | JB_1366 | [Link](https://www.snbforums.com/threads/97834/) |
| IOCMON - Asuswrt-Merlin Security Intelligence Monitor | Viktor Jaep | [Link](https://www.snbforums.com/threads/97925/) |
| SendEmail - Script Tool to Send Email Notifications | Martinski | [Link](https://www.snbforums.com/threads/97946/) |
| ASN Manager - Advanced Policy-Based Routing for Asuswrt-Merlin | NoName79 | [Link](https://www.snbforums.com/threads/97832/) |
| Arteria - Live, animated map of your network’s traffic (AiMesh aware) | Scoty | [Link](https://www.snbforums.com/threads/98274/) |
| WiFi Insight - Asuswrt-Merlin WiFI Channel monitor | Scoty | [Link](https://www.snbforums.com/threads/98228/) |

amtm also offers an interface for managing a number of other features:

| Other amtm features | Maintainer(s) |
|----------------|-----------|
| Entware - Software repository for embedded devices | zyxmon, ryzhovau, themiron |
| USB disk check at boot | ColinTaylor, latenitetech, thelonelycoder |
| Format disk | thelonelycoder, ColinTaylor |
| Router LED control, smart router LED scheduler | thelonelycoder |
| Reboot scheduler via cron job | thelonelycoder |
| Swap file creation and management | thelonelycoder |
| amtm themes | thelonelycoder |
| email settings | thelonelycoder |
| 10 router games to choose from | thelonelycoder |
| Keep a history of entered shell commands | thelonelycoder
| Router date keeper | thelonelycoder
| amtm and third party script reset/remove options | thelonelycoder
| Show all cron jobs | thelonelycoder
| Reboot router command | thelonelycoder
| Scripts update notification | thelonelycoder
| Automatic 3rd-party script updates | thelonelycoder
| Add up to eight of your own personal scripts to the amtm menu | thelonelycoder
| Automatic AiMesh Node (script) updates | thelonelycoder

Feel free to visit and contribute to the AMTM Orphaned Script Revival repo [AMTM-OSR](https://github.com/AMTM-OSR).

[![amtm 6.7.2](https://cdn.imgchest.com/files/33d1eea4ed17.png "amtm 6.7.2")](https://cdn.imgchest.com/files/33d1eea4ed17.png "amtm 6.7.2")
