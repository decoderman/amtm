#!/bin/sh
#bof

version=7.4
release="December 08 2026"
amtmTitle="Asuswrt-Merlin Terminal Menu"
rd_version=1.3 # Router date keeper
fw_version=1.4 # Firmware update notification
wl_MD5=df39155b8ffe72c91f37247307fb031d # shared-amtm-whitelist
amtm_mod_pub_sha256=fed415d70e860330455151a28c3d5779ae54629aeefd97b0bcb3b8e2a7a97f35
EMAIL_DIR="${add}/mail"
ASU_LOG="${add}"/amtmUpdate.log
[ -f "${add}"/amtmBranch ] && . "${add}"/amtmBranch
unset LD_LIBRARY_PATH # Workaround for Entware ELF binaries compiled with RUNPATH, thanks @Martinski

# Begin updates for /usr/sbin/amtm
r_m(){ [ -f "${add}/$1" ] && rm -f "${add}/$1";}
s_d_u(){ case "$amtmBranch" in LOCAL)amtmURL=http://diversion.arpa/amtm_fw;brTxt=$amtmBranch;;BETA)amtmURL=https://diversion.ch/amtm_fw_beta;brTxt=$amtmBranch;;*)amtmURL=https://fwupdate.asuswrt-merlin.net/amtm_fw;brTxt=;;esac;};s_d_u
amtmRev="${amtmRev:-0}"
if [ "$amtmRev" -lt 10 ]; then
	if [ "$amtmRev" = 1 ]; then g_m amtm_rev1.mod include; elif [ "$amtmRev" -ge 2 ]; then r_m amtm_rev1.mod; fi
	if [ "$amtmRev" -le 3 ]; then g_m amtm_rev3.mod include; elif [ "$amtmRev" -gt 3 ]; then r_m amtm_rev3.mod; fi
	if [ "$amtmRev" = 4 ]; then	g_m amtm_rev4.mod include; elif [ "$amtmRev" -gt 4 ]; then r_m amtm_rev4.mod; fi
	if [ "$amtmRev" = 5 ]; then	g_m amtm_rev5.mod include; elif [ "$amtmRev" -gt 5 ]; then r_m amtm_rev5.mod; fi
	if [ "$amtmRev" = 6 ]; then g_m amtm_rev6.mod include; elif [ "$amtmRev" -gt 6 ]; then r_m amtm_rev6.mod; fi
	if [ "$amtmRev" = 7 ]; then g_m amtm_rev7.mod include; elif [ "$amtmRev" -gt 7 ]; then r_m amtm_rev7.mod; fi
	if [ "$amtmRev" = 8 ]; then g_m amtm_rev8.mod include; elif [ "$amtmRev" -gt 8 ]; then r_m amtm_rev8.mod; fi
	if [ "$amtmRev" = 9 ]; then g_m amtm_rev9.mod include; elif [ "$amtmRev" -gt 9 ]; then r_m amtm_rev9.mod; fi
fi
# End updates for /usr/sbin/amtm

ascii_logo(){
	echo "              _"
	echo "   ____ ____ | |_  ____"
	echo "  / _  |    \|  _)|    \ "
	echo " ( ( | | | | | |__| | | |"
	echo "  \_||_|_|_|_|\___)_|_|_|"
	echo
	echo " $1"
	[ "$1" = "  Goodbye" ] && [ -f "${add}"/shell_history.mod ] && /bin/sh "${add}"/shell_history.mod -run >/dev/null 2>&1
}

about_amtm(){
	p_e_l
	echo " amtm, the $amtmTitle

 Version $version (built-in firmware version), released on $release
 amtm firmware file revision: $amtmRev

 amtm SHA-256 Signature:
 $(openssl dgst -sha256 "${add}/a_fw/amtm.mod" | awk '{print $NF}')

 Public Key:
 $(cat ${add}/a_fw/amtm.mod.pub)

 amtm is a front end that manages popular scripts
 for wireless routers running Asuswrt-Merlin firmware.

 For updates and discussion visit:
 https://www.snbforums.com/forums/asuswrt-merlin-addons.60/

 Proudly coded by thelonelycoder:
 Copyright (c) 2016-2066 thelonelycoder - All Rights Reserved
 https://www.snbforums.com/members/thelonelycoder.25480
 https://diversion.ch
 https://github.com/decoderman/amtm

 Contributors: Adamm, ColinTaylor, Martineau, Stuart MacDonald,
 RavenSystem, orionstar, Martinski and more:
 https://github.com/decoderman/amtm/graphs/contributors?all=1

 amtm is free to use under the GNU General
 Public License, version 3 (GPL-3.0).
 https://opensource.org/licenses/GPL-3.0"
	p_r_l
	p_e_t "return to menu"
	show_amtm menu
}

c_e(){ [ ! -f /opt/bin/opkg ] && show_amtm " $1 requires the Entware repository\\n installed. Enter ${GN_BG}en${NC} to install Entware now.";}
c_ntp(){ [ "$(nvram get ntp_ready)" = 0 ] && show_amtm " NTP not ready, check that router time is synced";}
c_url(){ [ -f /opt/bin/curl ] && curlv=/opt/bin/curl || curlv=/usr/sbin/curl;$curlv -fsNL --connect-timeout 10 --retry 3 --max-time 12 "$@";}
c_j_s(){ if [ ! -f "$1" ]; then echo "#!/bin/sh" >"$1"; echo >>"$1"; elif [ -f "$1" ] && ! head -1 "$1" | grep -qE "^#!/bin/sh"; then c_nl "$1"; echo >>"$1"; sed -i '1s~^~#!/bin/sh\n~' "$1";fi; d_t_u "$1"; c_nl "$1"; [ ! -x "$1" ] && chmod 0755 "$1";}
c_d(){ p_e_l;while true;do printf " Continue? [1=Yes e=Exit] ";read -r continue;case "$continue" in 1)echo;break;;[Ee])[ "$1" ] && r_m "$1";am=;show_amtm menu;break;;*)printf "\\n input is not an option\\n\\n";;esac done;}
o_g_s(){ show_amtm " ${R}Open games section with${NC} ${GN_BG} g ${NC} ${R}to play a game${NC}";}
p_e_t(){ printf "\\n Press Enter to $1 ";read -r;echo;}
s_p(){ for i in "$1"/*; do if [ -d "$i" ]; then s_p "$i";elif [ -f "$i" ]; then [ ! -w "$i" ] && chmod 0666 "$i";case "$i" in *.enc) ;; *) d_t_u "$i";; esac;fi;done;}
set_vars(){ updErr=;c_ntp;tpw=1;su=1;suUpd=0;}
tpu_check(){ rm -f /tmp/amtmNodeUpdate;su=1;suUpd=0;updErr=;tpu=1;> /tmp/amtm-tpu-check;show_amtm >/dev/null 2>&1;}
upd_check(){ su=1;suUpd=0;updErr=;tpu=1;updcheck=1;rm -f /tmp/amtmNodeUpdate;echo "Available script updates:" >/tmp/amtm-tpu-check;update_amtm;show_amtm;}
auto_script_update(){ trim_file "$ASU_LOG";set_vars;unset scriptUpd auUPD;rm -f "${add}"/availUpd.txt /tmp/amtmNodeUpdate;autoupdate=1;checkAUenabled=1;allowUpdateNodes=1;show_amtm >/dev/null 2>&1;}
trim_file(){ if [ -f "$1" ] && [ "$(wc -c < $1)" -gt "100000" ]; then sed -i '1,100d' "$1"; [ -n "$(tail -c1 "$1")" ] && echo >> "$1";sed -i "1s/^/Truncated log file, size over 100KB, on $(date)\n\n/" "$1";fi;}

v_c(){
	local v1 v2 v3 v4
	OIFS="$IFS"; IFS="."
	set -f; set -- ${1#v}; set +f
	IFS="$OIFS"
	v1="${1%%[!0-9]*}"; v1="${v1#"${v1%%[!0]*}"}"
	v2="${2%%[!0-9]*}"; v2="${v2#"${v2%%[!0]*}"}"
	v3="${3%%[!0-9]*}"; v3="${v3#"${v3%%[!0]*}"}"
	v4="${4%%[!0-9]*}"; v4="${v4#"${v4%%[!0]*}"}"
	printf "%d%03d%03d%03d\n" "${v1:-0}" "${v2:-0}" "${v3:-0}" "${v4:-0}"
}

g_s_f(){
	[ -f "${add}/a_fw/amtm.mod.sig" ] && rdl=re
	g_m amtm.mod new "/tmp"
	p="${add}/a_fw/amtm.mod.pub.tmp"
	if [ ! -f "${add}/a_fw/amtm.mod.pub" ]; then
		g_m amtm.mod.pub new "${add}/a_fw"
	elif [ -f "${add}/a_fw/amtm.mod.pub" -a "$(grep ^amtm_mod_pub_sha256= "/tmp/amtm.mod" | cut -d'=' -f2)" != "$(openssl dgst -sha256 "${add}/a_fw/amtm.mod.pub" | awk '{print $NF}')" ]; then
		a_m "${R} ! Signature public key has changed${NC}"
		a_m "${R} ! Check diversion.ch if a new key was issued${NC}"
		a_m " - ${GN}The current amtm SHA-256 Signature is shown in\\n   option a in amtm${NC}\\n"
		g_m amtm.mod.pub new "${add}/a_fw"
	else
		p="${add}/a_fw/amtm.mod.pub"
	fi

	g_m amtm.mod.sig new "${add}/a_fw"
	g_m amtm.modules.sig new "${add}/a_fw"
	g_m amtm.modules.hash new "${add}/a_fw"

	a_m "\\n   Starting file verification"

	s="${add}/a_fw/amtm.modules.sig.tmp"
	h="${add}/a_fw/amtm.modules.hash.tmp"
	t=/tmp/amtm.modules.sha256

	if [ -f "$p" -a -f "$s" -a -f "$h" ]; then
		openssl base64 -d -in $s -out $t >/dev/null 2>&1
		if [ -s "$t" ]; then
			if openssl dgst -sha256 -verify $p -signature $t $h >/dev/null 2>&1; then
				mv -f "$p" "${add}/a_fw/amtm.mod.pub"
				mv -f "$s" "${add}/a_fw/amtm.modules.sig"
				mv -f "$h" "${add}/a_fw/amtm.modules.hash"
				a_m " - Signature amtm.modules ${GN}verified${NC}"
			else
				a_m " - Signature amtm.modules ${R}rejected${NC}"
			fi
		else
			a_m " - Signature amtm.modules ${R}base64 failed${NC}"
		fi
	else
		a_m " - Signature amtm.modules ${R}missing${NC}"
	fi
	rm -f $t

	. "${add}"/a_fw/amtm.modules.hash
	file=amtm.mod
	[ "$(md5sum "/tmp/amtm.mod" | awk '{print $1}')" = "$(eval "echo \${${file%.*}}")" ] && OK=" ${GN}hash-OK${NC}" || OK=" ${R}hash-NOK${NC}"
	a_m " - Module ${GN}$file${NC} ${rdl}downloaded$OK"
	mv -f /tmp/amtm.mod "${add}/a_fw"

	rdl=

	p="${add}/a_fw/amtm.mod.pub"
	s="${add}/a_fw/amtm.mod.sig.tmp"
	h="${add}/a_fw/amtm.mod"
	t=/tmp/amtm.mod.sha256

	if [ -f "$p" -a -f "$s" -a -f "$h" ]; then
		openssl base64 -d -in $s -out $t >/dev/null 2>&1
		if [ -s "$t" ]; then
			if openssl dgst -sha256 -verify $p -signature $t $h >/dev/null 2>&1; then
				mv -f "$s" "${add}/a_fw/amtm.mod.sig"
				a_m " - Signature amtm.mod ${GN}verified${NC}"
			else
				a_m " - Signature amtm.mod ${R}rejected${NC}"
			fi
		else
			a_m " - Signature amtm.mod ${R}base64 failed${NC}"
		fi
	else
		a_m " - Signature amtm.mod ${R}missing${NC}"
	fi
	rm -f $t
}

v_sig(){
	p="${add}/a_fw/amtm.mod.pub"
	s="${add}/a_fw/amtm.mod.sig"
	h="${add}/a_fw/amtm.mod"
	t=/tmp/amtm.mod.sha256

	if [ -f "$p" -a -f "$s" -a -f "$h" ]; then
		openssl base64 -d -in $s -out $t >/dev/null 2>&1
		if [ -s "$t" ]; then
			if openssl dgst -sha256 -verify $p -signature $t $h >/dev/null 2>&1; then
				amtmSig=verified
			else
				amtmSig=rejected
			fi
		else
			amtmSig=base64_failed
		fi
	else
		amtmSig=missing
	fi
	rm -f $t

	p="${add}/a_fw/amtm.mod.pub"
	s="${add}/a_fw/amtm.modules.sig"
	h="${add}/a_fw/amtm.modules.hash"
	t=/tmp/amtm.modules.sha256

	if [ -f "$p" -a -f "$s" -a -f "$h" ]; then
		openssl base64 -d -in $s -out $t >/dev/null 2>&1
		if [ -s "$t" ]; then
			if openssl dgst -sha256 -verify $p -signature $t $h >/dev/null 2>&1; then
				. "$h"
				for i in $(find "$add" -name "*.mod"); do
					file_count=$((file_count + 1))
					file=$(echo $i | sed 's/-/_/g')
					file=${file##*/}
					if [ "$(md5sum "$i" | awk '{print $1}')" = "$(eval "echo \${${file%.*}}")" ]; then
						md5_count=$((md5_count + 1))
					fi
				done
				[ "$file_count" -eq "$md5_count" ] && ModSig=verified || ModSig=rejected
			else
				ModSig=rejected
			fi
		else
			ModSig=base64_failed
		fi
	else
		ModSig=missing
	fi
	rm -f $t
}

g_i_m(){
	for i in "$1"/*; do
		if [ ! -d "$i" -a "${i##*.}" = mod ]; then
			rdl=re
			g_m "${i##*/}" new
		fi
	done
	s_p "${add}"
	rdl=
}

check_email_conf(){
	if [ ! -f ${EMAIL_DIR}/email.conf -o ! -f ${EMAIL_DIR}/emailpw.enc ]; then
		[ "$1" ] && r_m "$1";am=
		show_amtm " Setup mail settings in ${GN_BG} em${NC} first"
	else
		unset FROM_ADDRESS TO_NAME TO_ADDRESS USERNAME SMTP PORT PROTOCOL
		. ${EMAIL_DIR}/email.conf
		if [ -z "$FROM_ADDRESS" -o -z "$TO_NAME" -o -z "$TO_ADDRESS" -o -z "$USERNAME" -o -z "$SMTP" -o -z "$PORT" -o -z "$PROTOCOL" ]; then
			[ "$1" ] && r_m "$1";am=
			show_amtm " email settings not set or incomplete.\\n Use ${GN_BG} em${NC} to setup mail settings."
		fi
	fi
}

# Remove Download Master _if_ installed after Entware
if [ -f /opt/.asusrouter ] && grep "mount-entware.mod" /jffs/scripts/post-mount >/dev/null 2>&1; then
	g_m rmDLmaster.mod include
fi

# Remove now unsupported .mod file
r_m x3mRouting.mod

[ ! -f "${add}/a_fw/amtm.mod.pub" ] && g_s_f

show_amtm(){
	# Correct invalid HDD Hibernation value during swap file creation from 0 to 300
	if [ "$(nvram get usb_idle_timeout)" = 0 ]; then
		nvram set usb_idle_timeout=300
		nvram commit
		a_m " - HDD Hibernation value correctly set to 300"
	fi
	check_internet
	if [ -f "${add}"/nodeUpdate.conf ]; then
		g_m node_update.mod include
		. "${add}"/nodeUpdate.conf
	fi
	if [ -f /tmp/amtmscriptUpd ]; then
		. /tmp/amtmscriptUpd
		rm -f /tmp/amtmscriptUpd
	fi
	s_d_u
	c_t
	[ "$su" = 1 ] && [ "$theme" = solarized ] && COR=30
	if [ -z "$su" -a -s "${add}"/availUpd.txt ]; then
		. "${add}"/availUpd.txt
	else
		[ -z "$updcheck" -a -z "$tpu" ] && r_m availUpd.txt
	fi
	unset IFS dlok dfc end3rdps jumpScript scnt ksc
	if [ -z "$updcheck" ]; then
		echo
		clear
		[ -z "$amtmSig" -o -z "$ModSig" ] && v_sig
		[ "$amtmSig" = "verified" ] && validation="${GN}$amtmSig${NC}" || validation="${R}$amtmSig${NC}"
		[ "$ModSig" = "verified" ] && modvalidation="Modules ${GN}$ModSig${NC}" || modvalidation="Modules ${R}$ModSig${NC}"

		printf "${R_BG}%-27s%s\\n" " amtm $version $brTxt" "by thelonelycoder ${NC}"
		printf " Signature amtm $validation, $modvalidation\\n\\n"

		nv_odmpid="$(nvram get odmpid)"
		[ -z "$nv_odmpid" ] && model="$(nvram get productid)" || model="$nv_odmpid"
		extendno="$(nvram get extendno)"
		[ "${#extendno}" -gt 8 ] && extendno="$(echo "$extendno" | cut -b 1-7).."
		[ "$extendno" = "0" ] && extendno= || extendno="_$extendno"
		awmBuildno="$(nvram get buildno)"
		nv_firmver="$(nvram get firmver)"
		firmver_clean="$nv_firmver"
		while [ "${firmver_clean#*.}" != "$firmver_clean" ]; do
			firmver_clean="${firmver_clean%%.*}${firmver_clean#*.}"
		done
		[ "$(v_c "$awmBuildno")" -ge "$(v_c 388)" -o "$(v_c "$nv_firmver")" -ge "$(v_c 3.0.0.6)" ] && fwVersion="$firmver_clean.$awmBuildno$extendno" || fwVersion="$awmBuildno$extendno"
		uname_r="$(uname -r)"
		uname_r="${uname_r%brcmarm}"
		printf " $model ($(uname -m)) Kernel-$uname_r\\n FW-$fwVersion @ $(nvram get lan_ipaddr)\\n"

		OM='Operation Mode:'
		nv_sw_mode="$(nvram get sw_mode)"
		nv_wlc_psta="$(nvram get wlc_psta)"
		case "$nv_sw_mode" in
			1) echo " $OM Wireless router";;
			2) echo " $OM Repeater";;
			3) 	case "$nv_wlc_psta" in
					0) echo " $OM Access Point (AP)";;
					1) echo " $OM Media Bridge";;
					2) echo " $OM Repeater/AiMesh Node";;
					*) echo " $OM sw_mode:$nv_sw_mode,wlc_psta:$nv_wlc_psta,Unknown";;
				esac;;
			4) echo " $OM Media Bridge";;
			5) echo " $OM AiMesh Node";;
			*) echo " $OM sw_mode:$nv_sw_mode,wlc_psta:$nv_wlc_psta,Unknown";;
		esac
		printf " $(TZ="$(nvram get time_zone_x)" date)\\n"
		printf "\\n${R_BG}%-44s ${NC}\\n\\n" " amtm - the $amtmTitle"
		if [ -f /opt/bin/opkg ]; then
			thisDev="$(readlink /tmp/opt)"
			thisDev="/${thisDev#/tmp/}"
			{ read -r _ t_sz t_us _; read -r _ sz us _ pct _; } <<EOF
$(df -kh "${thisDev%/entware}" 2>/dev/null)
EOF
			printf "${R_BG}%-44s ${NC}\\n\\n" " ${thisDev%/entware} $t_sz $sz $t_us $us ($pct)"
		fi
		[ "$ss" ] && printf "${GN_BG}%-44s ${NC}\\n\\n" "    3rd-party scripts"
		shared_amtm_wl=/jffs/addons/shared-whitelists/shared-amtm-whitelist
		if [ ! -f /jffs/addons/shared-whitelists/shared-Diversion-whitelist ]; then
			cur_md5="$(md5sum "$shared_amtm_wl" 2>/dev/null)"
			cur_md5="${cur_md5%% *}"
			if [ ! -f "$shared_amtm_wl" ] || [ "$wl_MD5" != "$cur_md5" ]; then
				mkdir -p /jffs/addons/shared-whitelists
				cat <<-EOF >"$shared_amtm_wl"
				asuswrt-merlin.net
				big.oisd.nl
				bin.entware.net
				codeload.github.com
				diversion.ch
				drv.ms
				entware.diversion.ch
				entware.net
				fwupdate.asuswrt-merlin.net
				garycnew.github.io
				github.com
				localhost.localdomain
				maurerr.github.io
				mirrors.bfsu.edu.cn
				mirrors.cernet.edu.cn
				mirrors.cqupt.edu.cn
				mirrors.nju.edu.cn
				oisd.nl
				onedrive.live.com
				openstreetmap.org
				pgl.yoyo.org
				pkg.entware.net
				raw.githubusercontent.com
				small.oisd.nl
				snbforums.com
				someonewhocares.org
				sourceforge.net
				sunrisesunset.io
				urlhaus.abuse.ch
				www.asuswrt-merlin.net
				www.snbforums.com
				EOF
				a_m " - shared-amtm-whitelist created or updated"
			fi
		else
			rm -f "$shared_amtm_wl"
		fi
	fi
	case "$am $1" in *update*) cleanup=on ;; esac

	modules='/opt/bin/diversion Diversion 1 Diversion¦-¦the¦Router¦Adblocker EntReq
	/jffs/scripts/firewall skynet 2 Skynet¦-¦the¦Router¦Firewall
	/jffs/addons/flexqos/flexqos.sh FlexQoS 3 FlexQoS¦-¦Flexible¦QoS¦Enhancement osr
	/jffs/scripts/YazFi YazFi 4 YazFi¦-¦enhanced¦guest¦WiFi osr EntRec
	/jffs/scripts/scribe scribe 5 scribe¦-¦syslog-ng¦and¦logrotate osr EntReq
	spacer
	/jffs/scripts/ASNmanager.sh ASNmanager 6 ASN¦Manager¦-¦Advanced¦Policy-Based¦Routing
	/jffs/addons/unbound/unbound_manager.sh unbound_manager 7 unbound¦Manager¦-¦unbound¦utility EntReq
	/jffs/scripts/MerlinAU.sh MerlinAU 8 MerlinAU¦-¦The¦Ultimate¦Firmware¦Auto-Updater
	/jffs/scripts/iocmon.sh IOCMON 9 IOCMON¦-¦Asuswrt-Merlin¦Security¦Intelligence¦Monitor EntRec
	/jffs/addons/SendEmail.d/SendEmail.sh SendEmail se SendEmail¦-¦Script¦Tool¦to¦Send¦Email¦Notifications
	spacer
	/jffs/scripts/connmon connmon j1 connmon¦-¦Internet¦uptime¦monitor osr EntReq
	/jffs/scripts/dn-vnstat Vnstat vn vnStat¦-¦Data¦use¦monitoring osr EntReq
	/jffs/scripts/rtrmon.sh rtrmon rt RTRMON¦-¦Monitor¦your¦Routers¦Health EntReq
	/jffs/scripts/killmon.sh killmon km KILLMON¦-¦VPN¦kill¦switch¦monitor¦&¦configurator EntReq
	/jffs/scripts/backupmon.sh backupmon bm BACKUPMON¦-¦Backup¦and¦restore¦your¦Router
	spacer
	/jffs/scripts/ntpmerlin ntpMerlin j2 ntpMerlin¦-¦NTP¦Daemon osr EntReq
	/jffs/scripts/scmerlin scMerlin j3 scMerlin¦-¦Quick¦access¦control osr EntRec
	/jffs/scripts/spdmerlin spdMerlin j4 spdMerlin¦-¦Automatic¦speedtest osr EntReq
	/jffs/scripts/wxmon.sh wxmon wx WXMON¦-¦Localized¦Weather¦Monitoring EntReq
	/jffs/addons/wireless_report/wirelessreport.sh Wireless_Report wr Wireless¦Report¦-¦Wireless¦Report¦for¦AiMesh
	spacer
	/jffs/scripts/uiDivStats uiDivStats j5 uiDivStats¦-¦Diversion¦WebUI¦stats osr
	/jffs/scripts/uiScribe uiScribe j6 uiScribe¦-¦WebUI¦for¦scribe¦logs osr
	/jffs/scripts/YazDHCP YazDHCP j7 YazDHCP¦-¦Expansion¦of¦DHCP¦assignments osr
	/jffs/addons/modsyslogui/modsyslogui ModSyslogUI ms ModSyslogUI¦-¦System¦Log¦page¦UI¦filtering
	/jffs/addons/unbound/unbound_stats.sh unbound_stats us Unbound¦Stats¦-¦Generate¦Stats¦for¦Unbound
	spacer
	/opt/etc/AdGuardHome/installer AdGuardHome ag Asuswrt-Merlin-AdGuardHome-Installer EntReq
	/jffs/scripts/wicens.sh wicens wi WICENS¦-¦WAN¦IP¦Change¦Email¦Notification¦Script
	/jffs/scripts/wan-failover.sh WAN_Failover wf Dual¦WAN¦Failover¦-¦replaces¦ASUS¦WAN¦Failover
	/jffs/scripts/knock.sh Knock kn Knock¦-¦Router¦Commands¦for¦non-admin¦users
	/jffs/addons/AutoSSHKey/autosshkey.sh AutoSSH_Key as Auto¦SSH-Key¦-¦SSH¦Keygen¦for¦AiMesh¦devices
	spacer
	/jffs/scripts/vpnmon-r3.sh vpnmon vp VPNMON-R3¦-¦Monitor¦health¦of¦WAN¦DW¦VPN EntReq
	/jffs/scripts/domain_vpn_routing.sh vpn_routing vr Domain-based¦VPN¦Routing
	/jffs/addons/wireguard/wg_manager.sh wireguard_manager wg WireGuard¦Session¦Manager EntReq
	/jffs/dnscrypt/installer dnscrypt di dnscrypt¦installer
	/jffs/scripts/tailmon.sh tailmon tm TAILMON¦-¦Tailscale¦installer¦and¦monitor EntReq
	spacer
	/jffs/addons/arteria/arteria.sh Arteria ar Arteria¦-¦A¦live¦animated¦network¦traffic¦map
	/jffs/addons/wifiinsight/wifiinsight.sh WiFiInsight in WiFi¦Insight¦-¦Asuswrt-Merlin¦WiFI¦Channel¦monitor
	end3rdps
	/opt/bin/opkg entware en Entware¦-¦Software¦repository¦for¦embedded¦devices
	osr
	tpucheck
	ntps
	/jffs/addons/amtm/personalscript.conf personal_script p Run¦your¦personal¦script¦from¦amtm
	/jffs/addons/amtm/games/games.conf games g Router¦Games¦-¦so¦much¦fun! EntReq
	/jffs/addons/amtm/mail/email.conf email em Email¦settings
	/jffs/addons/amtm/fw_update.mod fw_update fw Firmware¦update¦notification
	/jffs/addons/amtm/sc_update.mod sc_update sc Scripts¦update¦notification
	spacer
	/jffs/addons/amtm/disk_check.mod disk_check dc Disk¦check¦script
	fdisk
	/jffs/addons/amtm/ledcontrol.conf led_control lc LED¦control¦-¦Scheduled¦LED¦control
	/jffs/addons/amtm/reboot_scheduler.mod reboot_scheduler rs Reboot¦scheduler
	spacer
	/jffs/addons/amtm/.ash_history shell_history sh Shell¦history¦-¦Keep¦history¦of¦shell¦commands
	/jffs/addons/amtm/routerdate router_date rd Router¦date¦keeper¦-¦Keeps¦router¦date¦when¦rebooting'
	IFS='
	'
	set -f
	for i in $modules; do
		case "$i" in
			spacer) 	[ -z "$updcheck" -a "$atii" ] || [ "$ss" ] && echo
						atii=;;
			end3rdps) 	[ -z "$updcheck" -a "$atii" ] || [ "$ss" ] && echo
						atii=;end3rdps=1
						scnt=1
						if [ -s "${add}"/amtmUpdate.conf ]; then
							. "${add}"/amtmUpdate.conf
							if ! grep -q 'knownScriptsCount' "${add}"/amtmUpdate.conf && [ -z "$knownScriptsCount" ]; then
								echo "knownScriptsCount=$ksc" >> "${add}"/amtmUpdate.conf
							elif [ "$ksc" != "$knownScriptsCount" ]; then
								sed -i "s/knownScriptsCount.*/knownScriptsCount=$ksc/g" "${add}"/amtmUpdate.conf
							fi
							knownScriptsCount=$ksc
						fi
						if [ -f /tmp/amtm-autoupdate ]; then
							logger -t "amtm autoupdate" "End update check"
							rm -f /tmp/amtm-autoupdate;sg_z
							unset autoupdate checkAUenabled;exit 0
						fi
						if [ "$autoupdate" ]; then
							touch /tmp/amtm-autoupdate
						fi
						[ "$updateNodes" = enabled ] && [ "$allowUpdateNodes" -o "$onlyCheckNodes" ] && update_nodes
						;;
			osr)		[ "$ss" ] && printf "${GN_BG}%-40s ${NC}\\n\\n" " * AMTM Orphaned Script Revival (AMTM-OSR) repo";;
			tpucheck) 	if [ -z "$asuc" ]; then
							if [ "$tpu" ]; then
								[ ! -s /tmp/amtm-tpu-check ] && rm /tmp/amtm-tpu-check
								if [ -f /tmp/amtm-tpu-check ] && [ "$updcheck" ]; then
									sed -i 's:<br>::g' /tmp/amtm-tpu-check
									if [ "$(wc -l < /tmp/amtm-tpu-check)" -eq 1 ]; then
										echo "No script updates available at this time in amtm." >/tmp/amtm-tpu-check
										r_m availUpd.txt
									fi
									if [ ! -f /tmp/amtm-no-delete ]; then
										cat /tmp/amtm-tpu-check
										rm /tmp/amtm-tpu-check
									fi
								fi
								exit 0
							fi
							[ "$dlok" ] && tps=1 || tps=
							[ -z "$su" -a "$scriptUpd" ] && unset scriptUpd auUPD
							[ -z "$su" -a -s "${add}"/availUpd.txt ] && . "${add}"/availUpd.txt
						else
							rm -f /tmp/amtm-tpu-check;unset asuc su suUpd updErr tpu
						fi;;
			ntps) 		if [ "$ss" ]; then
							[ -f /opt/bin/opkg ] && nl= || nl=\\n
							printf "$nl${GN_BG}%-44s ${NC}\\n\\n" "    amtm scripts (non 3rd-party scripts)"
						else
							[ "$atii" ] || [ "$ss" ] && echo
							atii=
						fi;;
			fdisk) 		if [ -f "${add}"/amtm-format-disk.log ]; then
							if [ -z "$su" -a -z "$ss" ]; then
								atii=1
								printf "${GN_BG} fd${NC} %-9s%s\\n" "run" "Format disk         ${GN_BG}fdl${NC} show log"
							fi
						else
							[ "$ss" ] && [ -z "$su" ] && printf "${E_BG} fd${NC} %-9s%s\\n" "run" "Format disk"
						fi
						case_fd(){
							echo
							g_m format_disk.mod include
							[ -f "${add}"/format_disk.mod ] && format_disk || show_amtm menu
						};;
			*) 			scriptloc="${i%% *}"
						i_rest="${i#* }"
						f2="${i_rest%% *}"
						scriptname="$f2"
						case "$f2" in
							skynet)	if [ -f "$scriptloc" ] && grep -qm1 'underd0se' "$scriptloc"; then
										jumpScript=1;[ -f "${add}/${f2}.mod" ] && r_m ${f2}.mod
									fi
									;;
								*)	jumpScript=
									;;
						esac
						if [ -f "$scriptloc" -a -z "$jumpScript" ]; then
							[ -z "$scnt" ] && ksc=$((ksc+1))
							g_m ${f2}.mod include
							[ -f "${add}/${f2}.mod" ] && ${f2}_installed
						else
							i_rest2="${i_rest#* }"
							f3="${i_rest2%% *}"
							if [ "$ss" ]; then
								case "$i" in *osr*) f5="${GN}*${NC}" ;; *) f5= ;; esac
								case "$i" in
									*EntReq*) f6=", ${R}Requires Entware${NC}" ;;
									*EntRec*) f6=", ${GN}Entware recommended${NC}" ;;
									*) f6= ;;
								esac
								bsp=' '
								case "${#f3}" in 1)	ssp=' ';; 2) ssp=;; 3)unset bsp ssp;; esac
								i_rest3="${i_rest2#* }"
								f4="${i_rest3%% *}"
								f4_spaced="$f4"
								while [ "${f4_spaced#*¦}" != "$f4_spaced" ]; do
									f4_spaced="${f4_spaced%%¦*} ${f4_spaced#*¦}"
								done
								printf "${E_BG}$bsp${f3}$ssp${NC} %-9s%s\\n" "install" "$f4_spaced$f5$f6"
							fi
							if [ -z "$end3rdps" ]; then
								[ -s "${add}"/availUpd.txt -a -f "${add}/${f2}.mod" ] && sed -i "/^$scriptname.*/d" "${add}"/availUpd.txt
								if [ -s "${add}"/amtmUpdateScripts ]; then
									while read -r upd_line; do
										case "$upd_line" in
											*"$scriptname"*)
												sed -i "/$scriptname/d" "${add}"/amtmUpdateScripts
												break
												;;
										esac
									done < "${add}"/amtmUpdateScripts
								fi
							fi
							r_m ${f2}.mod
							case $f3 in
								1)					case_1(){ c_e Diversion;g_m Diversion.mod include;[ "$dlok" = 1 ] && install_Diversion || show_amtm menu;};;
								2)					case_2(){ g_m skynet.mod include;[ "$dlok" = 1 ] && install_skynet || show_amtm menu;};;
								3)					case_3(){ g_m FlexQoS.mod include;[ "$dlok" = 1 ] && install_FlexQoS || show_amtm menu;};;
								4)					case_4(){ g_m YazFi.mod include;[ "$dlok" = 1 ] && install_YazFi || show_amtm menu;};;
								5)					case_5(){ c_e scribe;g_m scribe.mod include;[ "$dlok" = 1 ] && install_scribe || show_amtm menu;};;
								6)					case_6(){ g_m ASNmanager.mod include;[ "$dlok" = 1 ] && install_ASNmanager || show_amtm menu;};;
								7)					case_7(){ c_e 'unbound Manager';g_m unbound_manager.mod include;[ "$dlok" = 1 ] && install_unbound_manager || show_amtm menu;};;
								8)					case_8(){ g_m MerlinAU.mod include;[ "$dlok" = 1 ] && install_MerlinAU || show_amtm menu;};;
								9)					case_9(){ g_m IOCMON.mod include;[ "$dlok" = 1 ] && install_IOCMON || show_amtm menu;};;
								[Ss][Ee])			case_se(){ g_m SendEmail.mod include;[ "$dlok" = 1 ] && install_SendEmail || show_amtm menu;};;
								[Jj]1)				case_j1(){ c_e connmon;g_m connmon.mod include;[ "$dlok" = 1 ] && install_connmon || show_amtm menu;};;
								[Jj]2)				case_j2(){ c_e ntpMerlin;g_m ntpMerlin.mod include;[ "$dlok" = 1 ] && install_ntpMerlin || show_amtm menu;};;
								[Jj]3)				case_j3(){ g_m scMerlin.mod include;[ "$dlok" = 1 ] && install_scMerlin || show_amtm menu;};;
								[Ww][Ii])			case_wi(){ g_m wicens.mod include;[ "$dlok" = 1 ] && install_wicens || show_amtm menu;};;
								[Jj]4)				case_j4(){ c_e spdMerlin;g_m spdMerlin.mod include;[ "$dlok" = 1 ] && install_spdMerlin || show_amtm menu;};;
								[Ww][Xx])			case_wx(){ c_e WXMON;g_m wxmon.mod include;[ "$dlok" = 1 ] && install_wxmon || show_amtm menu;};;
								[Ww][Rr])			case_wr(){ g_m Wireless_Report.mod include;[ "$dlok" = 1 ] && install_Wireless_Report || show_amtm menu;};;
								[Jj]5)				case_j5(){ g_m uiDivStats.mod include;[ "$dlok" = 1 ] && install_uiDivStats || show_amtm menu;};;
								[Jj]6)				case_j6(){ g_m uiScribe.mod include;[ "$dlok" = 1 ] && install_uiScribe || show_amtm menu;};;
								[Jj]7)				case_j7(){ g_m YazDHCP.mod include;[ "$dlok" = 1 ] && install_YazDHCP || show_amtm menu;};;
								[Mm][Ss])			case_ms(){ g_m ModSyslogUI.mod include;[ "$dlok" = 1 ] && install_ModSyslogUI || show_amtm menu;};;
								[Uu][Ss])			case_us(){ c_e 'Unbound Stats';g_m unbound_stats.mod include;[ "$dlok" = 1 ] && install_unbound_stats || show_amtm menu;};;
								[Vv][Nn])			case_vn(){ c_e Vnstat;g_m Vnstat.mod include;[ "$dlok" = 1 ] && install_Vnstat || show_amtm menu;};;
								[Vv][Pp])			case_vp(){ c_e VPNMON-R3;g_m vpnmon.mod include;[ "$dlok" = 1 ] && install_vpnmon || show_amtm menu;};;
								[Kk][Mm])			case_km(){ c_e KILLMON;g_m killmon.mod include;[ "$dlok" = 1 ] && install_killmon || show_amtm menu;};;
								[Rr][Tt])			case_rt(){ c_e RTRMON;g_m rtrmon.mod include;[ "$dlok" = 1 ] && install_rtrmon || show_amtm menu;};;
								[Tt][Mm])			case_tm(){ c_e TAILMON;g_m tailmon.mod include;[ "$dlok" = 1 ] && install_tailmon|| show_amtm menu;};;
								[Bb][Mm])			case_bm(){ g_m backupmon.mod include;[ "$dlok" = 1 ] && install_backupmon || show_amtm menu;};;
								[Dd][Ii])			case_di(){ g_m dnscrypt.mod include;[ "$dlok" = 1 ] && install_dnscrypt || show_amtm menu;};;
								[Aa][Rr])			case_ar(){ g_m Arteria.mod include;[ "$dlok" = 1 ] && install_Arteria || show_amtm menu;};;
								[Ii][Nn])			case_in(){ g_m WiFiInsight.mod include;[ "$dlok" = 1 ] && install_WiFiInsight || show_amtm menu;};;
								[Ww][Gg])			case_wg(){ c_e 'WireGuard Session Manager';g_m wireguard_manager.mod include;[ "$dlok" = 1 ] && install_wireguard_manager || show_amtm menu;};;
								[Aa][Gg])			case_ag(){ c_e 'Asuswrt-Merlin-AdGuardHome-Installer';g_m AdGuardHome.mod include;[ "$dlok" = 1 ] && install_AdGuardHome || show_amtm menu;};;
								[Ww][Ff])			case_wf(){ g_m WAN_Failover.mod include;[ "$dlok" = 1 ] && install_WAN_Failover || show_amtm menu;};;
								[Kk][Nn])			case_kn(){ c_e Knock;g_m Knock.mod include;[ "$dlok" = 1 ] && install_Knock || show_amtm menu;};;
								[Aa][Ss])			case_as(){ g_m AutoSSH_Key.mod include;[ "$dlok" = 1 ] && install_AutoSSH_Key || show_amtm menu;};;
								[Vv][Rr])			case_vr(){ g_m vpn_routing.mod include;[ "$dlok" = 1 ] && install_vpn_routing || show_amtm menu;};;
								[Ee][Nn]|[Ee][Pp])	case_en(){ g_m entware_setup.mod include;[ "$dlok" = 1 ] && install_Entware || show_amtm menu;};;
								[Pp])				case_p(){ g_m personal_script.mod include;[ "$dlok" = 1 ] && install_personal_script || show_amtm menu;};;
								[Gg])				case_g(){ c_e 'router Games';g_m games.mod include;[ "$dlok" = 1 ] && install_Games || show_amtm menu;};;
								[Dd][Cc])			case_dc(){ g_m disk_check.mod include;[ "$dlok" = 1 ] && install_disk_check || show_amtm menu;};;
								[Ll][Cc])			case_lc(){ g_m led_control.mod include;[ "$dlok" = 1 ] && install_led_control || show_amtm menu;};;
								[Ee][Mm])			case_em(){ g_m email.mod include;[ "$dlok" = 1 ] && install_email || show_amtm menu;};;
								[Ff][Ww])			case_fw(){ g_m fw_update.mod include;[ "$dlok" = 1 ] && install_fw_update || show_amtm menu;};;
								[Ss][Cc])			case_sc(){ g_m sc_update.mod include;[ "$dlok" = 1 ] && install_sc_update || show_amtm menu;};;
								[Rr][Ss])			case_rs(){ g_m reboot_scheduler.mod include;[ "$dlok" = 1 ] && install_reboot_scheduler|| show_amtm menu;};;
								[Ss][Hh])			case_sh(){ g_m shell_history.mod include;[ "$dlok" = 1 ] && install_shell_history || show_amtm menu;};;
								[Rr][Dd])			case_rd(){ g_m router_date.mod include;[ "$dlok" = 1 ] && install_router_date || show_amtm menu;};;
							esac
						fi;;
		esac
	done
	set +f
	unset IFS swl swsize swpsize swtxt mpsw cleanup
	gms(){ g_m swap.mod include;[ "$dlok" = 0 ] && show_amtm menu;}
	if [ -f /jffs/scripts/post-mount ]; then
		while read -r p1 p2 p3; do
			if [ "$p1" = "swapon" ]; then
				swl="$p2"
				break
			fi
		done < /jffs/scripts/post-mount
	fi
	swap_count=0
	while read -r _ ; do swap_count=$((swap_count+1)); done < /proc/swaps
	if [ "$swap_count" -eq 2 ]; then
		{ read -r _; read -r swap_file _; } < /proc/swaps
		if [ -f "$swl" ] && [ "$swl" = "$swap_file" ]; then
			swsize="$(du -h "$swl" 2>/dev/null)"
			[ "$(/bin/uname -o | grep -iw Merlin-LTS)" ] && swsize="${swsize%%/*}" || swsize="${swsize%%[[:space:]]*}"
		else
			gms;check_swap
		fi
	elif [ -f /jffs/configs/fstab ] && grep -qF "swap" /jffs/configs/fstab; then
		gms;check_swap
	elif [ "$swl" ] && [ ! -f "$swl" ]; then
		gms;check_swap
	fi
	if [ "$swtxt" ] && ! grep -q 'do-not-check-swap' /jffs/scripts/post-mount; then
		a_m "$swtxt"
	fi
	if [ -f "$swl" ]; then
		atii=1
		swl_clean="${swl#/tmp}"
		swl_clean="${swl_clean%/myswap.swp}"
		[ -z "$su" -a -z "$ss" ] && printf "${GN_BG} sw${NC} %-9s%s ${GN}%s${NC} $swsize\\n" "manage" "Swap file" "$swl_clean"
		case_swp(){
			gms;manage_swap manage
		}
	elif [ "$swl" ] && [ "$swpsize" ]; then
		atii=1
		[ -z "$su" -a -z "$ss" ] && printf "${GN_BG}   ${NC} %-9s%s ${GN_BG}%s${NC}\\n" "Swap" "Partition" "${GN_BG}$swl${NC} ${swpsize}M"
		case_swp(){
			show_amtm " amtm does not manage swap partitions"
		}
	elif [ "$mpsw" ]; then
		atii=1
		[ -z "$su" -a -z "$ss" ] && printf "${GN_BG} sw${NC} %-9s%s ${GN_BG}%s${NC}\\n" "delete" "Swap files"
		case_swp(){
			gms;manage_swap multidelete
		}
	else
		[ "$ss" ] && printf "${E_BG} sw${NC} %-9s%s\\n" "create" "Swap file"
		case_swp(){
			gms;manage_swap create
		}
	fi

	[ "$atii" -a -z "$ss" -a -z "$su" ] && echo
	atii=

	if [ -z "$su" -a -z "$ss" ]; then
		printf "${GN_BG} cj${NC} %-9s%s\\n" "show" "all cron jobs"
		printf "${GN_BG} au${NC} %-9s%s\\n" "edit" "Automatic Script updates"
		[ -f "${add}"/node_update.mod ] && printf "${GN_BG} an${NC} %-9s%s\\n" "edit" "Automatic Node updates"
	elif [ ! -f "${add}"/node_update.mod -a "$ss" ]; then
		printf "${E_BG} an${NC} %-9s%s\\n" "install" "Automatic Node updates - Update scripts on AiMesh Nodes"
	fi
	if [ "$ss" ]; then
		[ "$su" ] || printf "${GN_BG} i ${NC} %-9s%s\\n" "hide" "inactive scripts"
	else
		[ "$su" ] || printf "${E_BG} i ${NC} %-9s%s\\n" "show" "available scripts"
	fi

	if [ "$su" = 1 ]; then
		update_amtm
		unset corr1 corr2
		if [ "$amtmUpd" = 0 ]; then
			vversion="${GN_BG} uu ${NC} force update"
			corr1=-2
		else
			[ "$theme" = solarized ] && corr2=+1
			vversion="        $version"
		fi
		printf "${GN_BG} m ${NC} %-9s%-$((21$corr2))s%$((COR$corr1))s\\n" "menu" "amtm  $vversion" "$thisrem"
	else
		echo
		if [ "$amtmUpdate" ]; then
			printf "${GN_BG} uu${NC} %-9s%-$((21$corr2))s%$((COR$corr1))s\\n" "update" "amtm          $version" "${E_BG}$amtmUpdate${NC}"
		else
			echo "    amtm options"
			[ "$ss" ] || printf "${GN_BG} u ${NC} update   ${GN_BG} rr${NC} reboot\\n"
		fi
		printf "${GN_BG} e ${NC} exit     ${GN_BG} t ${NC} theme  ${GN_BG} r ${NC} reset  ${GN_BG} a ${NC} about\\n"
	fi
	[ "$ss" ] && ssi=1 || ssi=
	if [ "$auUPD" ]; then
		unset scriptUpd auUPD su suUpd am tpText tpw autoupdate
		a_m " Script(s) have been automatically\\n updated by amtm."
		sg_n;sg_z
	fi
	unset ss atii upd
	if [ "$su" = 1 ]; then
		su=
		if [ "$suUpd" = 1 ] || [ "$amtmUpd" -gt 0 ]; then
			tpText="${R}3rd-party script update(s) available!${NC} Use\\n the scripts own update function to update."
			if [ "$amtmUpd" -gt 0 ]; then
				if [ -z "$autoupdate" ]; then
					p_e_l
					[ -s "$sgD/n" ] && sed "s/^/ ${R}! /;s/\$/${NC}/" "$sgD/n" && echo
					if [ "$suUpd" = 1 -a "$scriptUpd" = 1 ]; then
						printf " $tpText\\n\\n Scripts with update versions marked\\n with * can be updated directly with amtm.\\n"
						p_e_l
					elif [ "$suUpd" = 1 -a "$nodeUpd" = 1 ]; then
						printf " ${R}Node update(s) are available!${NC}\\n"
						p_e_l
					fi
					amtmUpdText="updated from $version to $amtmRemotever"
					[ "$amtmUpd" = 1 ] && printf " ${R}amtm $amtmRemotever is now available!${NC}\\n\\n See SNB Forum post and / or\\n https://diversion.ch for what's new.\\n"
					if [ "$amtmUpd" = 2 ]; then
						printf " ${R}amtm MD5 hash change detected${NC}\\n"
						amtmUpdText="MD5 update applied."
					fi
					echo
					MD5_info

					if [ "$scriptUpd" = 1 -a "$nodeUpd" ]; then
						printf " 1. Update amtm, Nodes and 3rd-party scripts\\n 2. Update amtm only\\n\\n"
						isel=2
					elif [ "$scriptUpd" = 1 -a -z "$nodeUpd" ]; then
						printf " 1. Update amtm and 3rd-party scripts\\n 2. Update amtm only\\n\\n"
						isel=2
					elif [ -z "$scriptUpd" -a "$nodeUpd" ]; then
						printf " 1. Update amtm and Nodes\\n 2. Update amtm only\\n\\n"
						isel=2
					else
						printf " 1. Update amtm now\\n\\n"
						isel=1
					fi
					while true; do
						printf " Enter selection [1-$isel e=Exit] ";read -r continue
						case "$continue" in
							1)		if [ "$scriptUpd" = 1 -a "$nodeUpd" ]; then
										echo "set_vars;scriptUpd=1;auUPD=1;allowUpdateNodes=1;no3rdphint=1" >/tmp/amtmscriptUpd
									elif [ "$scriptUpd" = 1 -a -z "$nodeUpd" ]; then
										echo "set_vars;scriptUpd=1;auUPD=1;no3rdphint=1" >/tmp/amtmscriptUpd
									elif [ -z "$scriptUpd" -a "$nodeUpd" ]; then
										echo "allowUpdateNodes=1;no3rdphint=1" >/tmp/amtmscriptUpd
									fi
									no3rdphint=1
									break;;
							2)		break;;
							[Ee])	show_amtm menu;break;;
							*)		printf "\\n input is not an option\\n\\n";;
						esac
					done
					a_m "$amtmUpdText"
					g_s_f
					g_i_m "${add}"
					[ -s "${add}"/availUpd.txt ] && . "${add}"/availUpd.txt
					if [ "$amtmUpdate" ] && [ "$amtmMD5" != "$(md5sum "${add}"/a_fw/amtm.mod | awk '{print $1}')" ]; then
						[ -s "${add}"/availUpd.txt ] && sed -i '/^amtm.*/d' "${add}"/availUpd.txt
						unset amtmUpdate amtmMD5
					fi
					[ -z "$no3rdphint" ] && [ "$tpw" = 1 -a "$tps" = 1 ] && a_m "\\n For ${R}3rd-party script updates${NC}, use their\\n own update function."
					exec "$0" " amtm $am"
				elif [ "$autoupdate" -a "$amtmUpd" = 1 ]; then
					updcheck=1
					printf "$(date +"%b %d %Y %T") Automatic update of amtm\\n" | tee -a "$ASU_LOG"
					[ "$scriptUpd" = 1 ] && echo "set_vars;scriptUpd=1;auUPD=1;autoupdate=1" >/tmp/amtmscriptUpd
					g_s_f
					g_i_m "${add}"
					if [ "$updErr" = 1 ]; then
						printf "amtm Automatic update aborted, could not retrieve version\\n" >>"$ASU_LOG"
						logger -t "amtm autoupdate" "amtm Automatic update aborted, could not retrieve version"
					else
						printf "amtm sucessfully updated from v$version to v$amtmRemotever\\n" >>"$ASU_LOG"
						logger -t "amtm autoupdate" "amtm sucessfully updated from v$version to v$amtmRemotever"
					fi
					exec "$0" " amtm $am"
				else
					exit 0
				fi
			elif [ "$scriptUpd" = 1 -o "$nodeUpd" ]; then
				if [ -z "$autoupdate" ]; then
					p_e_l
					if [ "$suUpd" = 1 -a "$scriptUpd" = 1 ]; then
						printf " $tpText\\n\\n Scripts with update versions marked\\n with * can be updated directly with amtm.\\n"
						p_e_l
					elif [ "$suUpd" = 1 -a "$nodeUpd" = 1 ]; then
						printf " ${R}Node update(s) are available!${NC}\\n"
						p_e_l
					fi
					while true; do
						if [ "$scriptUpd" = 1 -a "$nodeUpd" ]; then
							printf " 1. Update 3rd-party scripts and Nodes\\n\\n"
						elif [ "$scriptUpd" = 1 -a -z "$nodeUpd" ]; then
							printf " 1. Update 3rd-party scripts\\n\\n"
						elif [ -z "$scriptUpd" -a "$nodeUpd" ]; then
							printf " 1. Update Nodes\\n\\n"
						fi
						printf " Enter selection [1=Yes e=Exit] ";read -r continue
						case "$continue" in
							1)		[ "$nodeUpd" ] && nodeUpdCmd=';allowUpdateNodes=1' || nodeUpdCmd=
									echo "set_vars;scriptUpd=1;auUPD=1$nodeUpdCmd" >/tmp/amtmscriptUpd;show_amtm
									break;;
							[Ee])	show_amtm menu;break;;
							*)		printf "\\n input is not an option\\n\\n";;
						esac
					done
				elif [ "$autoupdate" ]; then
					updcheck=1
					echo "set_vars;scriptUpd=1;auUPD=1;autoupdate=1" >/tmp/amtmscriptUpd;show_amtm
				fi
			else
				[ "$suUpd" = 1 ] && a_m " $tpText"
			fi
		else
			if [ "$updErr" = 1 ]; then
				if [ "$autoupdate" ]; then
					printf "$(date +"%b %d %Y %T") Automatic update(s) aborted, could not retrieve version\\n" | tee -a "$ASU_LOG"
					rm -f /tmp/amtm-autoupdate;autoupdate=;exit 0
				else
					a_m " Update(s) aborted, could not retrieve version"
				fi
			else
				if [ "$autoupdate" ]; then
					printf "$(date +"%b %d %Y %T") Automatic update check: Everything's up to date\\n" | tee -a "$ASU_LOG"
					logger -t "amtm autoupdate" "End update check: Everything is up to date"
					unset autoupdate checkAUenabled
					rm -f /tmp/amtm-autoupdate;autoupdate=;exit 0
				else
					a_m " Everything's up to date ($(date +"%b %d %Y %R"))"
				fi
			fi
		fi
	fi
	[ "$sfp" = 1 ] && s_p "${add}"
	unset sfp dfc
	rm -f /tmp/amtm-dl

	[ -t 0 ] && [ -z "$sgNs" ] && sg_n
	if [ "$1" = menu -a -z "$am" ] && [ -z "$MD5Show" -a -z "$NoMD5" ]; then
		p_e_l
	else
		p_e_l
		MD5_info
		if [ "$am" ]; then
			if [ "$1" = menu ]; then
				printf "%b\\n" "${am#\\n}"
			else
				printf "%b\\n%b\\n" "$1" "$am"
			fi
			am=
		else
			printf "%b\\n" "$1"
		fi
		p_e_l
	fi
	if [ "$isAsuCompatible" = no ]; then
		printf " ${E_BG}*incompatible${NC} = Script is not amtmupdate\\n compatible. Contact the developer.\\n"
		isAsuCompatible=
		p_e_l
	fi
	freeze() { printf "\033[%dA\033[J" "${1:-1}"; }
	while true; do
		printf "${R_BG} Enter amtm option ${NC} ";read -r selection
		s_d_u
		case "$selection" in
			1)						case_1;break;;
			2)						case_2;break;;
			3)						case_3;break;;
			4)						case_4;break;;
			5)						case_5;break;;
			6)						case_6;break;;
			7)						case_7;break;;
			8)						case_8;break;;
			9)						case_9;break;;
			[Ss][Ee])				case_se;break;;
			[Jj]1)					case_j1;break;;
			[Jj]2)					case_j2;break;;
			[Jj]3)					case_j3;break;;
			[Jj]3u)					case_j3u;break;;
			[Ww][Ii])				case_wi;break;;
			[Jj]4)					case_j4;break;;
			[Ww][Xx])				case_wx;break;;
			[Ww][Rr])				case_wr;break;;
			[Jj]5)					case_j5;break;;
			[Jj]5u)					case_j5u;break;;
			[Jj]6)					case_j6;break;;
			[Jj]7)					case_j7;break;;
			[Mm][Ss])				case_ms;break;;
			[Uu][Ss])				case_us;break;;
			[Vv][Nn])				case_vn;break;;
			[Vv][Pp])				case_vp;break;;
			[Kk][Mm])				case_km;break;;
			[Rr][Tt])				case_rt;break;;
			[Tt][Mm])				case_tm;break;;
			[Bb][Mm])				case_bm;break;;
			[Dd][Ii])				case_di;break;;
			[Aa][Rr])				case_ar;break;;
			[Ii][Nn])				case_in;break;;
			[Ww][Gg])				case_wg;break;;
			[Aa][Gg])				case_ag;break;;
			[Ww][Ff])				case_wf;break;;
			[Kk][Nn])				case_kn;break;;
			[Aa][Ss])				case_as;break;;
			[Vv][Rr])				case_vr;break;;
			[Ee][Nn]|[Ee][Pp])		case_en;break;;
			[Dd][Cc])				case_dc;break;;
			dcl|DCL)				s_l_f disk_check.log;break;;
			dce|DCE)				[ -f "${add}"/disk_check_err.log ] && rm "${add}"/disk_check_err.log;show_amtm "disk_check_err.log dismissed";break;;
			[Ff][Dd])				case_fd;break;;
			fdl|FDL)				s_l_f amtm-format-disk.log;break;;
			[Ll][Cc])				c_ntp;case_lc;break;;
			[Rr][Ss])				c_ntp;case_rs;break;;
			[Ss][Ww])				case_swp;break;;
			[Ee][Mm])				case_em;break;;
			[Ff][Ww])				case_fw;break;;
			[Ss][Cc])				case_sc;break;;
			[Pp])					case_p;break;;
			[Pp][1-8]|[Pp][1-8]e)	[ -s "${add}"/personalscript.conf ] && case_pr $selection || case_p;break;;
			[Gg])					if [ -f "${add}"/games/games.conf ]; then [ "$more" = "more" ] && more=less || more=more;show_amtm menu; else case_g;fi;break;;
			[Gg]r)					case_gr;break;;
			[Gg]1|[Gg]1r)			[ "$sgs" != "hide" ] && o_g_s || case_g1;break;;
			[Gg]2|[Gg]2r)			[ "$sgs" != "hide" ] && o_g_s || case_g2;break;;
			[Gg]3|[Gg]3r)			[ "$sgs" != "hide" ] && o_g_s || case_g3;break;;
			[Gg]4|[Gg]4r)			[ "$sgs" != "hide" ] && o_g_s || case_g4;break;;
			[Gg]5|[Gg]5r)			[ "$sgs" != "hide" ] && o_g_s || case_g5;break;;
			[Gg]6|[Gg]6r)			[ "$sgs" != "hide" ] && o_g_s || case_g6;break;;
			[Gg]7|[Gg]7r)			[ "$sgs" != "hide" ] && o_g_s || case_g7;break;;
			[Gg]8|[Gg]8r)			[ "$sgs" != "hide" ] && o_g_s || case_g8;break;;
			[Gg]9|[Gg]9r)			[ "$sgs" != "hide" ] && o_g_s || case_g9;break;;
			[Gg]10|[Gg]10r)			[ "$sgs" != "hide" ] && o_g_s || case_g10;break;;
			[Ss][Hh])				case_sh;break;;
			[Rr][Dd])				case_rd;break;;
			[Cc][Jj])				c_j;break;;
			[Aa][Uu])				if [ -s "${add}"/amtmUpdate.conf -a "$knownScriptsCount" ]; then
										[ "$knownScriptsCount" != "$(wc -l < ${add}/amtmUpdateScripts)" ] && auto_script_updates || auto_script_updates silent
									else
										auto_script_updates
									fi
									break;;
			[Aa][Nn])				if [ -f "${add}"/node_update.mod ]; then
										g_m node_update.mod include
										show_node_options
									else
										g_m node_update.mod include
										install_node_update
									fi
									break;;
			[Ii])					c_ntp;if [ "$ssi" ]; then ss=;more=less;else ss=1;more=more;fi;show_amtm menu;break;;
			[Uu])					trim_file "$ASU_LOG";set_vars;unset scriptUpd auUPD autoupdate;onlyCheckNodes=1
									rm -f "${add}"/availUpd.txt /tmp/amtmNodeUpdate;show_amtm menu;break;;
			[Tt]|[Cc][Tt])			theme_amtm;break;;
			[Mm])					show_amtm menu;break;;
			[Uu][Uu])				c_ntp;tpw=1;autoupdate=;no3rdphint=1;update_amtm;break;;
			[Rr])					reset_amtm;break;;
			[Aa])					about_amtm;break;;
			[Ee])					clear
									ascii_logo '  Goodbye'
									echo
									exit 0;break;;
			[Rr][Rr]|reboot)		p_e_l   # hidden, reboot router
									printf " OK then,\\n do you want to reboot this router now?\\n"
									c_d
									clear
									ascii_logo '  Rebooting...'
									printf "   amtm reboots this router now\\n\\n"
									service reboot >/dev/null 2>&1 &
									exit 0
									break;;
			[Rr][Nn])				clear # hidden, reboot router right now
									ascii_logo '  Rebooting...'
									printf "   amtm reboots this router now\\n\\n"
									service reboot >/dev/null 2>&1 &
									exit 0
									break;;
			beta)					# hidden, use BETA or RELEASE server
									if c_url https://diversion.ch/amtm_fw_beta/amtm_fw_beta | grep -q '^# beta'; then
										c_url -Os https://diversion.ch/amtm_fw_beta/amtm_fw_beta
										. amtm_fw_beta
									else
										show_amtm " No BETA version to test at this time."
									fi
									break;;
			local)					# hidden, only use if you ARE thelonelycoder
									c_url -Os http://diversion.arpa/verify
									if [ -f verify ] && grep -q '01081291' verify; then
										. verify
									else
										rm -f verify
										show_amtm " You are not thelonelycoder!"
									fi
									break;;
			*) 						freeze 1; continue ;;
		esac
	done
}

c_j(){
	p_e_l
	printf "\\n The following cron jobs are active (cru l):\\n"
	p_e_l
	if [ ! "$(ls -A /var/spool/cron/crontabs)" ] || [ ! -s "/var/spool/cron/crontabs/$(nvram get http_username)" ]; then
		echo " (there are no cron jobs set at the moment)"
		p_e_l
	else
		printf " .---------------- minute       (0 - 59)\\n |  .------------- hour         (0 - 23)\\n |  |  .---------- day of month (1 - 31)\\n"
		printf " |  |  |  .------- month        (1 - 12) OR Jan,Feb,mar ...\\n |  |  |  |  .---- day of week  (0 - 6) Sunday = 0 or 7, OR Sun,mon,Tue ...\\n"
		printf " |  |  |  |  |\\n *  *  *  *  *  command to be executed  #job_name#  ( * = every ... )\\n\\n"
		cru l | sed 's/^/ /'
	fi
	p_e_t "return to menu"
	show_amtm menu
}

MD5_info(){
	[ "$MD5Show" ] && printf " ${E_BG} MD5 upd ${NC} = Script file hash change.\\n\\n";MD5Show=
	[ "$NoMD5" ] && printf " No MD5 = Script suppresses MD5 hash check.\\n\\n";NoMD5=
}

s_l_f(){
	if [ -f "${add}/$1" ]; then
		p_e_l
		printf " $1 has this content:\\n\\n START FILE\\n"
		p_e_l
		sed -e 's/^/ /' "${add}/$1"
		p_e_l
		printf " END FILE\\n"
		p_e_l
		if [ "$1" = .ash_history ]; then
			p_e_t "return to menu"
		else
			while true; do
				printf " Delete log file now? [1=Yes e=Exit] ";read -r continue
				case "$continue" in
					1)		r_m $1
							[ "$1" = disk_check.log ] && r_m disk_check_err.log
							show_amtm " $1 deleted"
							break;;
					[Ee])	show_amtm menu;break;;
					*)		printf "\\n input is not an option\\n\\n";;
				esac
			done
		fi
	else
		show_amtm " No $1 found"
	fi
}

check_internet(){
	if [ "$autoupdate" -a "$checkAUenabled" ] || [ "$su" -a "$tpu" -o "$su" -a "$tpw" ]; then
		if [ -z "$autoupdate" -a -z "$updcheck" ]; then
			p_e_l
			printf " Internet connection check:"
		fi
		# Server ping order changes at 01-19, 20-39 and 40-59 minutes router time when u or autoupdate runs.
		case "$(date +"%M")" in
			[0-1][0-9]) ping1=8.8.8.8;to1=Google
						ping2=80.74.145.140;to2=diversion.ch
						ping3=1.1.1.1;to3=Cloudfare;;
			[2-3][0-9]) ping1=1.1.1.1;to1=Cloudfare
						ping2=8.8.8.8;to2=Google
						ping3=80.74.145.140;to3=diversion.ch;;
			[4-5][0-9]) ping1=80.74.145.140;to1=diversion.ch
						ping2=1.1.1.1;to2=Cloudfare
						ping3=8.8.8.8;to3=Google;;
		esac
		if ping -c3 -W3 $ping1 >/dev/null; then
			[ -z "$autoupdate" -a -z "$updcheck" ] && printf " OK to $to1\\n"
		elif ping -c3 -W3 $ping2 >/dev/null; then
			[ -z "$autoupdate" -a -z "$updcheck" ] && printf " OK to $to2\\n"
		elif ping -c3 -W3 $ping3 >/dev/null; then
			[ -z "$autoupdate" -a -z "$updcheck" ] && printf " OK to $to3\\n"
		else
			if [ "$autoupdate" -a "$checkAUenabled" ] || [ "$su" -a "$tpu" ]; then
				logger -t "amtm" "No internet access detected, aborting update check"
				unset autoupdate checkAUenabled allowUpdateNodes onlyCheckNodes tpw tpu su suUpd
				exit 0
			else
				printf "\\n"
				unset autoupdate checkAUenabled allowUpdateNodes onlyCheckNodes tpw tpu su suUpd
				show_amtm " No internet access detected, aborting\\n update check"
			fi
		fi
		if [ "$autoupdate" -a "$checkAUenabled" ]; then
			logger -t "amtm autoupdate" "Begin update check"
		else
			sleep 2
		fi
	fi
}

auto_script_updates(){
	[ ! -f "${add}"/amtmUpdateScripts ] && touch "${add}"/amtmUpdateScripts
	asu_loop(){
		printf " Disable/Enable script for ${GN}amtmupdate${NC} in amtm\n\n"
		printf " When enabled, this setting allows amtm to
 update scripts automatically. If you prefer
 instead to keep the script at its current
 version level, you may disable the setting.\n\n"

		printf " Scripts that disable auto updates by amtm
 are not shown here. For example, MerlinAU
 disables updating its script via amtm when
 its own built-in 'automatic script update'
 feature is enabled.\n\n"

		i=0
		for script in $(grep "^[^#]" "${add}"/amtmUpdateScripts); do
			i="$((i+1))"
			[ "$i" -ge 10 ] && spce= || spce=" "
			printf " $spce$i: ${GN}$script${NC}, enabled\\n"
			eval "scriptSel$i=$script"
		done
		for script in $(grep "^#[^#]" "${add}"/amtmUpdateScripts); do
			i="$((i+1))"
			[ "$i" -ge 10 ] && spce= || spce=" "
			printf " $spce$i: ${R}${script#\#}${NC}, disabled in amtm\\n"
			eval "scriptSel$i=${script#\#}"
		done

		while true; do
			printf "\\n Disable/Enable script in amtm [1-$i e=Exit] ";read -r script
			case "$script" in
						 [Ee]) 	show_amtm menu;;
				  ''|*[!0-9]*) 	printf "\\n input is not a number\\n";;
			[1-9]|[1-9][0-9]*) 	if [ "$script" -gt "$i" ]; then
									printf "\\n input is outside selection\\n"
								else
									script=$(eval "echo \"\$scriptSel$script\"")
									if grep -q "^#$script" "${add}"/amtmUpdateScripts; then
										sed -i "/^#$script/d" "${add}"/amtmUpdateScripts
										echo "$script" >>"${add}"/amtmUpdateScripts
										auto_script_updates "$script enabled for amtmupdate in amtm"
									else
										sed -i "/^$script/d" "${add}"/amtmUpdateScripts
										echo "#$script" >>"${add}"/amtmUpdateScripts
										auto_script_updates "$script disabled for amtmupdate in amtm"
									fi
								fi
								;;
							*)	printf "\\n input is not an option\\n";;
			esac
		done
	}

	if [ -z "$1" ]; then
		p_e_l;printf " Refreshing supported scripts list... ";asuc=1;amtm tpu;asuc=;printf "Done.\n"
	elif [ "$1" != silent ]; then
		p_e_l;printf " $1\\n"
	fi

	p_e_l
	if [ -s "${add}"/amtmUpdateScripts ]; then
		cat "${add}"/amtmUpdateScripts | sed '/^[[:space:]]*$/d' | sort -uo "${add}"/amtmUpdateScripts
		printf " Automatic ${GN}Script update${NC} settings

 This list shows 3rd-party scripts that
 support the ${GN}amtmupdate${NC} command parameter.

 It allows amtm to directly update a script
 if a version change is detected when the
 the ${GN}u${NC} update command is executed or
 Automatic Script updates are scheduled.\n\n"

		printf " Supported scripts and current status:\n"
		for script in $(grep "^[^#]" "${add}"/amtmUpdateScripts); do
			printf " - ${GN}$script${NC}, enabled\n"
		done
		for script in $(grep "^#[^#]" "${add}"/amtmUpdateScripts); do
			printf " - ${R}${script#\#}${NC}, disabled in amtm\n"
		done
		for script in $(grep "^##" "${add}"/amtmUpdateScripts); do
			s_clean="${script#\#\#}"
			printf " - ${R}${s_clean}${NC}, disabled by ${s_clean}\n"
		done
	else
		printf  " No supported 3rd-party scripts found.\n\n"
	fi
	printf " - ${GN}amtm${NC}, enabled for Automatic Script update\n"

	if [ "$asuUpdDay" ]; then
		printf "\\n 1. Edit Automatic Script update schedule ${GN}$asuUpdDay @ 23:45${NC}\\n"
		asuChkTxt=" The update check runs ${GN}$asuUpdDay @ 23:45${NC}\\n\\n"
	else
		asuUpdDay=Sunday
		asuChkTxt=
		printf "\\n 1. Set Automatic Script update schedule\\n"
	fi

	printf " 2. Disable/Enable amtmupdate for scripts in amtm\\n 3. View amtmupdate log\\n 4. Reset supported scripts list\\n 5. Add-on signatures\\n"

	while true; do
		printf "\\n Enter selection [1-5 e=Exit] ";read -r continue
		case "$continue" in
			1)		p_e_l
					printf " Automatic Script update schedule options\\n\\n$asuChkTxt"
					printf " 1. Set update check frequency\\n 2. Remove Automatic Script update schedule\\n"

					while true; do
						printf "\\n Enter selection [1-2 e=Exit] ";read -r continue
						case "$continue" in
							1)		p_e_l
									printf " This sets the day(s) the\\n Automatic Script update runs.\\n\\n"
									printf " Day                   Twice a week\\n"
									printf " ------------    OR    --------------------------\\n"
									printf " 1. Monday             91. Monday & Thursday\\n"
									printf " 2. Tuesday            92. Tuesday & Friday\\n"
									printf " 3. Wednesday          93. Wednesday & Saturday\\n"
									printf " 4. Thursday           94. Thursday & Sunday\\n"
									printf " 5. Friday             95. Friday & Monday\\n"
									printf " 6. Saturday           96. Saturday & Tuesday\\n"
									printf " 7. Sunday             97. Sunday & Wednesday\\n"
									printf " 8. Check daily\\n"
									while true; do
										printf "\\n Select update day(s): [1-8 OR 91-97 e=Exit] ";read -r input
										case "$input" in
											1)		asuUpdDay=Monday;asuUpdDOW=Mon;break;;
											2)		asuUpdDay=Tuesday;asuUpdDOW=Tue;break;;
											3)		asuUpdDay=Wednesday;asuUpdDOW=Wed;break;;
											4)		asuUpdDay=Thursday;asuUpdDOW=Thu;break;;
											5)		asuUpdDay=Friday;asuUpdDOW=Fri;break;;
											6)		asuUpdDay=Saturday;asuUpdDOW=Sat;break;;
											7)		asuUpdDay=Sunday;asuUpdDOW=Sun;break;;
											8)		asuUpdDay=Daily;asuUpdDOW=*;break;;
											91)		asuUpdDay="Monday & Thursday";asuUpdDOW="Mon,Thu";break;;
											92)		asuUpdDay="Tuesday & Friday";asuUpdDOW="Tue,Fri";break;;
											93)		asuUpdDay="Wednesday & Saturday";asuUpdDOW="Wed,Sat";break;;
											94)		asuUpdDay="Thursday & Sunday";asuUpdDOW="Thu,Sun";break;;
											95)		asuUpdDay="Friday & Monday";asuUpdDOW="Fri,Mon";break;;
											96)		asuUpdDay="Saturday & Tuesday";asuUpdDOW="Sat,Tue";break;;
											97)		asuUpdDay="Sunday & Wednesday";asuUpdDOW="Sun,Wed";break;;
											[Ee]) 	show_amtm menu;;
											*) 	printf "\\n input is not an option\\n";;
										esac
									done
									sed -i '/asuUpdDay/d;/asuUpdDOW/d' "${add}"/amtmUpdate.conf
									printf "asuUpdDay=\"$asuUpdDay\"\\nasuUpdDOW=\"$asuUpdDOW\"\\n" >> "${add}"/amtmUpdate.conf
									cru a amtm_Automatic_script_update "45 23 * * $asuUpdDOW amtm autoupdate"
									c_j_s /jffs/scripts/services-start
									sed -i '/amtm_Automatic_script_update/d' /jffs/scripts/services-start
									echo "cru a amtm_Automatic_script_update \"45 23 * * $asuUpdDOW amtm autoupdate\" # Added by amtm" >> /jffs/scripts/services-start
									auto_script_updates "Automatic Script update schedule\\n set to $asuUpdDay @ 23:45"
									break;;
							2)		p_e_l
									printf " Remove Automatic Script update schedule?\\n"
									c_d
									cru d amtm_Automatic_script_update
									sed -i '/amtm_Automatic_script_update/d' /jffs/scripts/services-start
									r_w_e /jffs/scripts/services-start
									sed -i '/asuUpdDay/d' "${add}"/amtmUpdate.conf
									sed -i '/asuUpdDOW/d' "${add}"/amtmUpdate.conf
									unset asuUpdDay asuUpdDOW
									auto_script_updates "Automatic Script update schedule removed"
									break;;
							[Ee])	show_amtm menu;;
							*)		printf "\\n input is not an option\\n";;
						esac
					done
					break;;
			2)		p_e_l
					asu_loop
					auto_script_updates
					break;;
			3)		s_l_f amtmUpdate.log;break;;
			4)		p_e_l
					printf " This resets the supported scripts list and\\n its settings in amtm.\\n"
					c_d
					r_m amtmUpdateScripts
					auto_script_updates
					break;;
			5)		sg_m;auto_script_updates silent;break;;
			[Ee])	break;;
			*)		printf "\\n input is not an option\\n";;
		esac
	done
	show_amtm menu
}

asu_check(){
	[ ! -f "${add}"/amtmUpdateScripts ] && touch "${add}"/amtmUpdateScripts
	asuCompatible=no # Default for asu
	if grep -qm1 'amtmupdate' "$scriptloc"; then
		asuCompatible=yes
		if grep -q "^#$scriptname" "${add}"/amtmUpdateScripts; then
			[ -z "$updcheck" ] && printf "Automatic Script update disabled in amtm for $scriptname.\\n"
			sed -i "/^##$scriptname/d;/^$scriptname/d" "${add}"/amtmUpdateScripts
		else
			$scriptloc amtmupdate check >/dev/null 2>&1
			if [ "$?" -eq 0 ]; then
				sed -i "/^##$scriptname/d" "${add}"/amtmUpdateScripts
				[ ! "$(grep "^$scriptname" "${add}"/amtmUpdateScripts)" ] && echo "$scriptname" >>"${add}"/amtmUpdateScripts
				[ -z "$asuc" ] && allowAutoUpdate=1
			else
				sed -i "/^$scriptname/d" "${add}"/amtmUpdateScripts
				[ ! "$(grep "^##$scriptname" "${add}"/amtmUpdateScripts)" ] && echo "##$scriptname" >>"${add}"/amtmUpdateScripts
				[ -z "$updcheck" ] && printf "Automatic Script update disabled in $scriptname.\\n"
			fi
		fi
	elif grep -q "$scriptname" "${add}"/amtmUpdateScripts; then
		sed -i "/^$scriptname/d" "${add}"/amtmUpdateScripts
	fi
}

# Signatures of 3rd-party scripts: checked before amtm installs or updates them
sgD="${add}/sig"
sg_o(){ [ -x /usr/sbin/openssl ] && sgO=/usr/sbin/openssl || sgO=openssl;$sgO pkeyutl -help 2>&1 | grep -q rawin && sgR=1 || sgR=;}
sg_h(){ $sgO dgst -sha256 "$1" 2>/dev/null | sed 's/.*= *//';}
sg_f(){ sed '1d;$d' "$1" | tr -d '\r\n ' | $sgO dgst -sha256 | sed 's/.*= *//';}
sg_id(){ sgI="${1#*://*/}";sgI="${sgI%%/*}/$(echo "${sgI#*/}" | cut -d/ -f1)/${1##*/}";}
sg_g(){ awk -v i="$sgI" '$1==i{print $2,$3}' "$sgD/$1" 2>/dev/null;}
sg_s(){ if cmp -s "$1" "$2" || [ ! -s "$1" -a ! -f "$2" ]; then :;elif cp "$1" "$2.t" && cmp -s "$1" "$2.t"; then mv -f "$2.t" "$2";else rm -f "$2.t";fi;rm -f "$1";}
sg_w(){ local t=/tmp/amtm_sgw.$$;rm -f $t;(set -C;{ awk -v i="$sgI" '$1!=i' "$sgD/$1" 2>/dev/null;[ -z "$2" ] || echo "$sgI $2";} >$t) && sg_s $t "$sgD/$1";}
sg_d(){ local c r;rm -f "$2";c=$(c_url "$1" -o "$2" -w '%{http_code}' 2>/dev/null);r=$?;if [ $r = 0 ]; then sgG=ok;elif [ $r = 22 ] && [ "$c" = 404 -o "$c" = 410 ]; then sgG=no;else sgG=dl;fi;}
sg_n(){ sgNs=1;[ -s "$sgD/n" ] && while read -r sgN;do a_m " ${R}! $sgN${NC}";done <"$sgD/n";}
sg_t(){ case " $1 " in *" ${2:-x} "*|*" ${3:-x} "*) return 0;; esac;return 1;}
sg_e(){ case "$1" in *[0-9a-f]*) return 0;; esac;return 1;}
sg_k(){ { $sgO pkeyutl -verify -pubin -inkey "$1" -rawin -in "$3" -sigfile "$2" || $sgO dgst -sha256 -verify "$1" -signature "$2" "$3" || $sgO dgst -sha384 -verify "$1" -signature "$2" "$3" || $sgO dgst -sha512 -verify "$1" -signature "$2" "$3" || $sgO dgst -sha256 -verify "$1" -sigopt rsa_padding_mode:pss -sigopt rsa_pss_saltlen:auto -signature "$2" "$3";} >/dev/null 2>&1;}
sg_v(){
	local f="$1" d=/tmp/amtm_sg.$$ b="$1" n k i s t=0 r v= hq= hm= x= gp=
	sgS=none;sgK=;sgQ=;sgA=;sgP=;sgT=;sgE=;sgU=;sgC=
	rm -rf $d;mkdir -m 700 $d || { sgS=chk;sgT='no work folder';return;}
	n=$(grep -n '^#-----BEGIN SIGNATURE-----$' "$f" | tail -n1 | cut -d: -f1)
	if [ "$n" ]; then
		sgE=1;b=$d/b;head -n $((n-1)) "$f" >$b;tail -n +$n "$f" >$d/e
		if grep -qv '^#' $d/e || [ "$(tail -n1 $d/e)" != '#-----END SIGNATURE-----' ] || ! cat $b $d/e | cmp -s - "$f"; then sgS=bad;sgT='its signature block holds more than comments'
		else sed '1d;$d;s/^#//' $d/e | $sgO base64 -d >$d/s 2>/dev/null;fi
	fi
	awk -v d=$d '/^-----BEGIN PUBLIC KEY-----$/{c++;p=1}p&&c<9{print >(d"/k"c)}/^-----END PUBLIC KEY-----$/{p=0}' "$b"
	for i in 1 2 3 4 5 6 7 8; do
		k=$d/k$i;[ -s $k ] || continue
		case $(sed -n 2p $k) in
			MDAwCwYJYIZIAWUDBAMUAyEA*) sgP="$sgP S$(sg_f $k)";mv $k $d/q$i;hq=1;;
			MIIKMjALBglghkgBZQMEAxMDggoh*) sgP="$sgP M$(sg_f $k)";mv $k $d/m$i;hm=1;;
			*) s=$($sgO pkey -pubin -in $k -outform DER 2>/dev/null | $sgO dgst -sha256 | sed 's/.*= *//')
			case $s in e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855|"") rm -f $k;continue;; esac
			sgA="$sgA $s";echo $s >$k.f
			case $(sed -n 2p $k) in MCowBQYDK2VwAyEA*) [ "$sgR" ] || { sgC=1;: >$k.x;continue;};; esac
			v=1;;
		esac
	done
	while [ "$sgS" != bad ]; do
		if [ -z "$sgE" ]; then
			grep -q '^-----BEGIN PGP PUBLIC KEY BLOCK-----' "$b" && gp=1
			[ "$2" ] && [ "$sgA$sgP$3$gp" ] || break
			rm -f $d/s;sg_d "$2.sig" $d/r
			[ $sgG = dl ] && { [ "$sgA$sgP$3" ] && sgS=dl;break;}
			grep -q 'BEGIN PGP' $d/r 2>/dev/null && { sgS=chk;sgT='GPG signature, not checkable here';break;}
			[ -s $d/r ] && tr -d '\r\n ' <$d/r | $sgO base64 -d -A >$d/s 2>/dev/null
		fi
		[ -s $d/r -o -s $d/s ] || { [ $t = 1 ] && sgS=bad && sgT='the signature does not match';break;}
		for s in $d/s $d/r; do [ -s $s ] || continue;for i in 1 2 3 4 5 6 7 8; do k=$d/k$i;[ -s $k.f ] && [ ! -f $k.x ] && sg_k $k $s "$b" && sgK=$(cat $k.f) && break 2;done;done
		[ "$sgK" ] && { sgS=ok;break;}
		if [ -z "$sgE" -a -s $d/r ]; then x=;case $(($(wc -c <$d/r))) in 64|128|256|384|512) ;; *) case $(dd if=$d/r bs=1 count=1 2>/dev/null) in "$(printf '\210')") x=2;; "$(printf '\211')") x=3;; "$(printf '\302')") x=23;; esac;; esac
		for i in 2 3; do case $x in *$i*) case $(dd if=$d/r bs=1 skip=$i count=1 2>/dev/null) in "$(printf '\003')"|"$(printf '\004')"|"$(printf '\005')"|"$(printf '\006')") sgS=chk;sgT='GPG signature, not checkable here';break 2;; esac;; esac;done;fi
		[ "$sgC" ] && { sgS=chk;sgT='Ed25519 not checkable with this OpenSSL';break;}
		[ "$v" ] || { sgS=chk;[ "$sgC" ] && sgT='Ed25519 not checkable with this OpenSSL' || sgT='no public key in the script';break;}
		t=$((t+1));[ $t = 1 -a -z "$sgE" ] && { sleep 2;continue;}
		sgS=bad;sgT='the signature does not match';break
	done
	if [ "$sgS" != bad -a "$sgS" != dl -a -z "$sgE" ] && [ "$2" -a "$hq" ]; then
		sg_d "$2.sig2" $d/z
		if [ $sgG = ok ] && [ -s $d/z ]; then
			r=1;for i in 1 2 3 4 5 6 7 8; do [ -s $d/q$i ] || continue;sg_q "$b" $d/z $d/q$i;case $? in 0) r=0;sgQ=S$(sg_f $d/q$i);break;; 2) r=2;; esac;done
			case $r in 0) sgS=ok;; 1) sgS=bad;sgT='the post-quantum signature does not match';; *) sgU=1;sgT='post-quantum signature not checked';; esac
		elif [ $sgG = dl ]; then sgS=dl;fi
	fi
	n=$(grep -n '^#-----BEGIN ML-DSA-87 SIGNATURE-----$' "$b" | tail -n1 | cut -d: -f1)
	if [ "$sgS" = ok -a "$n" ]; then
		if [ "$(tail -n1 "$b")" != '#-----END ML-DSA-87 SIGNATURE-----' ] || tail -n +$n "$b" | grep -qv '^#'; then sgS=bad;sgT='its post-quantum signature block holds more than comments'
		elif [ "$hm" ] && $sgO list -signature-algorithms 2>/dev/null | grep -q ML-DSA-87; then
			head -n $((n-1)) "$b" >$d/mb;tail -n +$((n+1)) "$b" | sed '$d;s/^#//' | $sgO base64 -d >$d/ms 2>/dev/null
			r=;for i in 1 2 3 4 5 6 7 8; do [ -s $d/m$i ] && $sgO pkeyutl -verify -pubin -inkey $d/m$i -rawin -in $d/mb -sigfile $d/ms >/dev/null 2>&1 && r=M$(sg_f $d/m$i) && break;done
			[ "$r" ] && sgQ=$r || { sgS=bad;sgT='the post-quantum signature does not match';}
		elif [ "$hm" ]; then sgU=1;sgT='post-quantum signature not checkable with this OpenSSL';fi
	fi
	rm -rf $d
}
sg_q(){
	local h z c k d=/tmp/amtm_sgq.$$ r=1
	h=$(sg_h "$1");z=$(tr -d '\r\n ' <"$2");k=$(sed '1d;$d' "$3" | tr -d '\r\n ')
	[ ${#k} = 68 ] && case $k in *[!A-Za-z0-9+/=]*) return 1;; esac || return 1
	[ ${#z} = 10476 ] && case $z in *[!A-Za-z0-9+/=]*) return 1;; esac || return 1
	c="$h $(echo "$z" | md5sum | cut -c1-32) $(sg_f "$3")"
	grep -qx "$c" "$sgD/c" 2>/dev/null && return 0
	rm -rf $d;mkdir -m 700 $d || return 2
	if $sgO list -signature-algorithms 2>/dev/null | grep -qi SLH-DSA-SHA2-128s; then
		echo "$h" >$d/m;echo "0$h" >$d/n;echo "$z" | $sgO base64 -d -A -out $d/s 2>/dev/null
		$sgO pkeyutl -verify -pubin -inkey "$3" -rawin -in $d/m -sigfile $d/s >/dev/null 2>&1 && ! $sgO pkeyutl -verify -pubin -inkey "$3" -rawin -in $d/n -sigfile $d/s >/dev/null 2>&1 && r=0
	fi
	if [ $r = 1 ]; then
		sg_a >$d/v
		r=$(printf 'B %s\nT %s\nK %s\n' "$z" "$h" "$k" | awk -f $d/v 2>/dev/null)
		case $r in ok) r=0;; bad) r=1;; *) r=2;; esac
	fi
	[ $r = 0 ] && { tail -n 19 "$sgD/c" 2>/dev/null;echo "$c";} >$d/c && sg_s $d/c "$sgD/c"
	rm -rf $d;return $r
}
sg_c(){
	local l p q s h n KS QS x=
	sg_o;sg_id "$1";mkdir -p "$sgD";sgB=;sgL=;sgW=;rS=
	l=$(sg_g p);p=${l% *};q=${l#* }
	sg_v "$2" "$1" "$l"
	rS=$sgS;rK=$sgK;rQ=$sgQ;rT=$sgT;rA=$sgA;rP=$sgP;rE=$sgE;rU=$sgU;rC=$sgC
	[ "$rS" = none -a -z "$l" ] && return
	[ "$rS" = dl ] && { sgB=1;sgW='signature could not be downloaded, try again later';return;}
	rH=$(sg_h "$2")
	iA=;iP=;s=$(sg_g s);s=${s% *};h=
	if [ -f "$3" ]; then
		h=$(sg_h "$3")
		[ -z "$l" -o "$s" = "$h" ] && { sg_v "$3";iA=$sgA;iP=$sgP;}
	fi
	KS="${p#-} $iA";QS="${q#-} $iP"
	case $rS in
		bad) sgB=1
			x=$(awk -v h=$rH '$1==h{print $2}' "$sgD/b" 2>/dev/null);n=$(date +%s)
			if [ -z "$rE$sgY" ] && [ $((n-${x:-$n})) -lt 900 ]; then [ "$x" ] || { { tail -n 19 "$sgD/b" 2>/dev/null;echo "$rH $n";} >/tmp/amtm_sgx.$$ && sg_s /tmp/amtm_sgx.$$ "$sgD/b";};sgW='signature does not match yet, checked again later'
			else sgL="BAD signature, $rT";fi;x=;;
		chk) if [ "$l" ]; then sgL="signature not checkable, $rT";sg_x;else sgW="signature not checked, $rT";fi;;
		none) sgL='signature removed';sg_x;;
		ok) sgW=signed;[ "$rQ" ] && sgW='signed + post-quantum'
			if sg_e "$KS$QS"; then
				[ "$rK" ] && sg_e "$KS" && ! sg_t "$KS" "$rK" && x='signing key changed'
				[ "$rQ" ] && sg_e "$QS" && ! sg_t "$QS" "$rQ" && x='signing key changed'
				sg_t "$KS $QS" "$rK" "$rQ" || x='signing key changed'
				[ -z "$x" ] && sg_e "$q" && [ -z "$rQ$rU" ] && x='post-quantum signature removed'
				[ -z "$x" ] && sg_e "$p" && [ -z "$rK$rC" ] && x='signature removed'
			fi
			if [ "$x" ]; then sgL=$x;sg_x;else sg_p;fi
			[ "$rT" ] && sgW="$sgW, $rT";;
	esac
	[ -n "$h" -a "$h" != "$s" ] || return
	if [ "$h" = "$rH" -a "$rS" = ok -a -z "$sgL" ]; then sg_w s "$h";return;fi
	[ -n "$l" -a -n "$s" ] || return
	grep -q '^#-----BEGIN SIGNATURE-----$' "$3" || return
	sg_v "$3"
	if [ "$sgS" = ok ] && sg_t "$KS $QS${sgL:- $rK $rQ}" "$sgK" "$sgQ"; then [ "$sgL" ] || sg_w s "$h"
	elif ! grep -qsx "$h" "$sgD/w"; then { tail -n 19 "$sgD/w" 2>/dev/null;echo $h;} >/tmp/amtm_sgx.$$ && sg_s /tmp/amtm_sgx.$$ "$sgD/w";sgL="${sgL:+$sgL; }installed copy changed since it was verified${sgT:+, $sgT}";fi
}
sg_p(){ local k=${rK:-${rC:+${p#-}}} n=${rQ:-${rU:+${q#-}}};sg_w p "${k:--} ${n:--}";sg_w k;}
sg_x(){ sg_w k "${rK:--} ${rQ:--}";grep -qs '^sigStrict=1' "${add}"/amtmUpdate.conf && sgB=1;}
sg_l(){ mkdir -p "$sgD";logger -t amtm "$scriptname: $1";a_m " ${R}! $scriptname: $1${NC}";grep -qsF "$scriptname: $1" "$sgD/n" || { echo "$(date +"%b %d %Y %T") $scriptname: $1" >>"$sgD/n";sg_y "$scriptname signature warning" "$scriptname: $1";};}
sg_y(){
	local b=/tmp/amtm_sgm.$$
	[ -f "$EMAIL_DIR/email.conf" -a -f "$EMAIL_DIR/emailpw.enc" ] && ! grep -qs '^sigMail=0' "${add}"/amtmUpdate.conf || return 0
	(unset IFS;. "$EMAIL_DIR/email.conf";rm -f $b;set -C
	printf 'From: "amtm" <%s>\nTo: "%s" <%s>\nSubject: %s router: %s\nDate: %s\n\n%b\n' "$FROM_ADDRESS" "$TO_NAME" "$TO_ADDRESS" "${FRIENDLY_ROUTER_NAME:-$(nvram get productid)}" "$1" "$(date -R)" "$2" >$b &&
	/usr/sbin/curl -s --connect-timeout 10 --max-time 30 --url $PROTOCOL://$SMTP:$PORT/$SMTP --mail-from "$FROM_ADDRESS" --mail-rcpt "$TO_ADDRESS" --upload-file $b --ssl-reqd --crlf --user "$USERNAME:$(/usr/sbin/openssl aes-256-cbc $emailPwEnc -d -in "$EMAIL_DIR/emailpw.enc" -pass pass:ditbabot,isoi)" $SSL_FLAG || logger -t amtm 'add-on signature email not sent, check the email settings') >/dev/null 2>&1
	rm -f $b
}
sg_z(){ [ -s /tmp/amtm_sgu ] && sg_y 'add-ons updated by amtm' "$(cat /tmp/amtm_sgu)";rm -f /tmp/amtm_sgu;}
sg_r(){ echo "- $scriptname $localver -> $remotever, $1, SHA-256 $h" >>/tmp/amtm_sgu;}
sg_u(){
	local b=/tmp/amtm_sgb.$$ r h o
	o=$(sg_h "$scriptloc")
	[ "$rS" = ok ] || { "$scriptloc" amtmupdate;r=$?;h=$(sg_h "$scriptloc");[ "$h" != "$o" ] && sg_r "${sgW:-unsigned}";return $r;}
	rm -rf $b;mkdir -m 700 $b && cp -p "$scriptloc" $b/f || { sg_l 'no backup could be made, update skipped';return 1;}
	"$scriptloc" amtmupdate;r=$?
	h=$(sg_h "$scriptloc")
	if [ "$h" = "$rH" ]; then [ "$sgL" ] || sg_w s "$h";sg_r "$sgW${sgL:+, $sgL}"
	elif [ "$h" != "$(sg_h $b/f)" ]; then
		sg_v "$scriptloc"
		if [ "$sgS" = ok ] && sg_t "$rK $rA $rQ $rP" "$sgK" "$sgQ"; then [ "$sgL" ] || sg_w s "$h";sg_r "signed${sgL:+, $sgL}"
		elif [ "$sgS" = ok -o "$sgS" = bad -o "$rE" ]; then cp -p $b/f "$scriptloc" && sg_l "update is not the verified release, previous script put back" || sg_l "update is not the verified release, previous script could not be put back";r=1
		else sg_l 'installed update is not the release amtm verified';sg_r 'not verified';fi
	fi
	rm -rf $b;return $r
}
a_i(){
	case "$2" in */*) mkdir -p "${2%/*}";; esac
	c_url "$1" -o "$2.new" || { rm -f "$2.new";return 1;}
	sgY=1;sg_c "$1" "$2.new" "$2";sgY=
	[ "$sgW$sgL" ] && printf "\\n Signature: ${sgW:-$sgL}\\n"
	[ "$rS" = ok ] && printf " Key SHA-256: ${rK:-$rQ}\\n"
	local scriptname="${1##*/}"
	[ "$sgL" ] && sg_l "$sgL"
	if [ "$sgB" ]; then
		rm -f "$2.new";logger -t amtm "$scriptname not installed: ${sgL:-$sgW}"
		printf " ${R}Not installed: ${sgL:-$sgW}${NC}\\n";p_e_t continue;return 1
	fi
	[ -n "$sgL" -a -n "$sgW" ] && printf " ${R}! $sgL${NC}\\n"
	mv -f "$2.new" "$2" || { rm -f "$2.new";return 1;};[ "$rS" = ok -a -z "$sgL" ] && sg_w s "$rH";return 0
}
sg_a(){
	cat <<'SLH'
function I0(i,c){HX="0123456789abcdef";for(i=0;i<16;i++){c=substr(HX,i+1,1);HV[c]=i;HV[toupper(c)]=i}
split("1116352408 1899447441 3049323471 3921009573 961987163 1508970993 2453635748 2870763221 3624381080 310598401 607225278 1426881987 1925078388 2162078206 2614888103 3248222580 3835390401 4022224774 264347078 604807628 770255983 1249150122 1555081692 1996064986 2554220882 2821834349 2952996808 3210313671 3336571891 3584528711 113926993 338241895 666307205 773529912 1294757372 1396182291 1695183700 1986661051 2177026350 2456956037 2730485921 2820302411 3259730800 3345764771 3516065817 3600352804 4094571909 275423344 430227734 506948616 659060556 883997877 958139571 1322822218 1537002063 1747873779 1955562222 2024104815 2227730452 2361852424 2428436474 2756734187 3204031479 3329325298",KK," ")
split("1779033703 3144134277 1013904242 2773480762 1359893119 2600822924 528734635 1541459225",IV0," ")}
function Wh(v){return sprintf("%04x%04x",int(v/65536),v%65536)}
function Hw(s){return((((((HV[substr(s,1,1)]*16+HV[substr(s,2,1)])*16+HV[substr(s,3,1)])*16+HV[substr(s,4,1)])*16+HV[substr(s,5,1)])*16+HV[substr(s,6,1)])*16+HV[substr(s,7,1)])*16+HV[substr(s,8,1)]}
function Rr(x,n){return or(rshift(x,n),and(lshift(x,32-n),4294967295))}
function Cp(blk,i,t,a,b,c,d,e,f,g,h,s0,s1,ch,mj,t1,t2){
for(i=0;i<16;i++)W[i]=Hw(substr(blk,i*8+1,8))
for(i=16;i<64;i++){
s0=xor(xor(Rr(W[i-15],7),Rr(W[i-15],18)),rshift(W[i-15],3))
s1=xor(xor(Rr(W[i-2],17),Rr(W[i-2],19)),rshift(W[i-2],10))
W[i]=(W[i-16]+s0+W[i-7]+s1)%4294967296}
a=ST1;b=ST2;c=ST3;d=ST4;e=ST5;f=ST6;g=ST7;h=ST8
for(i=0;i<64;i++){
s1=xor(xor(Rr(e,6),Rr(e,11)),Rr(e,25))
ch=xor(and(e,f),and((4294967295-e),g))
t1=(h+s1+ch+KK[i+1]+W[i])%4294967296
s0=xor(xor(Rr(a,2),Rr(a,13)),Rr(a,22))
mj=xor(xor(and(a,b),and(a,c)),and(b,c))
t2=(s0+mj)%4294967296
h=g;g=f;f=e;e=(d+t1)%4294967296;d=c;c=b;b=a;a=(t1+t2)%4294967296}
ST1=(ST1+a)%4294967296;ST2=(ST2+b)%4294967296;ST3=(ST3+c)%4294967296;ST4=(ST4+d)%4294967296
ST5=(ST5+e)%4294967296;ST6=(ST6+f)%4294967296;ST7=(ST7+g)%4294967296;ST8=(ST8+h)%4294967296}
function Ss(s){ST1=Hw(substr(s,1,8));ST2=Hw(substr(s,9,8));ST3=Hw(substr(s,17,8));ST4=Hw(substr(s,25,8));ST5=Hw(substr(s,33,8));ST6=Hw(substr(s,41,8));ST7=Hw(substr(s,49,8));ST8=Hw(substr(s,57,8))}
function Sg(){return Wh(ST1)Wh(ST2)Wh(ST3)Wh(ST4)Wh(ST5)Wh(ST6)Wh(ST7)Wh(ST8)}
function S2(x,st,pre,n,bits,i,pad){
Ss(st);n=length(x)/2;bits=(n+pre)*8
pad=x "80";while((length(pad)/2)%64!=56)pad=pad "00"
pad=pad Wh(int(bits/4294967296))Wh(bits%4294967296)
for(i=1;i<=length(pad);i+=128)Cp(substr(pad,i,128))
return Sg()}
function S1(x){return S2(x,IVH,0)}
function Zz(n,s){s="";while(n-->0)s=s "0";return s}
function Th(ad,m){return substr(S2(ad m,MID,64),1,32)}
function B1(v){return sprintf("%02x",v)}
function B4(v){return Wh(v)}
function Ad(lay,tr,typ,kp,w2,w3){return B1(lay)tr B1(typ)B4(kp)B4(w2)B4(w3)}
function Tx(hi,lo,l32){l32=(hi%32)*134217728+lo;return Wh(int(hi/32))Wh(l32)}
function Bi(s,i,v){v=0;for(i=1;i<=length(s);i++)v=v*2+substr(s,i,1);return v}
function Hb(s,i,o,v,j,t){o="";for(i=1;i<=length(s);i++){v=HV[substr(s,i,1)];t="";for(j=0;j<4;j++){t=(v%2)t;v=int(v/2)}o=o t}return o}
function Hi(s,i,v){v=0;for(i=1;i<=length(s);i++)v=v*16+HV[substr(s,i,1)];return v}
function Wo(sig,msg,lay,tr,kp,i,cs,dg,c,x,j,tmp,d){
cs=0;for(i=1;i<=32;i++)cs+=15-HV[substr(msg,i,1)]
cs=cs*16;dg=msg substr(sprintf("%04x",cs),1,3)
tmp=""
for(i=0;i<35;i++){d=HV[substr(dg,i+1,1)];x=substr(sig,i*32+1,32)
for(j=d;j<15;j++)x=Th(Ad(lay,tr,0,kp,i,j),x)
tmp=tmp x}
return Th(Ad(lay,tr,1,kp,0,0),tmp)}
function Xm(idx,sx,msg,lay,tr,node,auth,j,ti){
node=Wo(substr(sx,1,35*32),msg,lay,tr,idx);auth=substr(sx,35*32+1)
ti=idx
for(j=0;j<9;j++){
if(int(idx/PW[j])%2==0){ti=int(ti/2);node=Th(Ad(lay,tr,2,0,j+1,ti),node substr(auth,j*32+1,32))}
else{ti=int((ti-1)/2);node=Th(Ad(lay,tr,2,0,j+1,ti),substr(auth,j*32+1,32)node)}}
return node}
function Fo(sf,md,tr,kp,i,idx,sk,auth,node,j,ti,roots,bits){
roots="";bits=Hb(md)
for(i=0;i<14;i++){
idx=Bi(substr(bits,i*12+1,12))
sk=substr(sf,i*13*32+1,32);auth=substr(sf,i*13*32+33,12*32)
ti=i*4096+idx;node=Th(Ad(0,tr,3,kp,0,ti),sk)
for(j=0;j<12;j++){
if(int(idx/PW[j])%2==0){ti=int(ti/2);node=Th(Ad(0,tr,3,kp,j+1,ti),node substr(auth,j*32+1,32))}
else{ti=int((ti-1)/2);node=Th(Ad(0,tr,3,kp,j+1,ti),substr(auth,j*32+1,32)node)}}
roots=roots node}
return Th(Ad(0,tr,4,kp,0,0),roots)}
function H2(v){return substr("0123456789abcdef",int(v/16)+1,1)substr("0123456789abcdef",v%16+1,1)}
function B6(s,i,n,c,v,b,p,o){o="";n=length(s);v=0;b=0
for(i=1;i<=n;i++){c=substr(s,i,1);if(c=="=")break
if(!(c in B6T))return "x"
v=v*64+B6T[c];b+=6
if(b>=8){b-=8;p=PW[b];o=o H2(int(v/p));v=v%p}}
return o}
function Tt(s,i,o){o="";for(i=1;i<=length(s);i++){if(!(substr(s,i,1)in CHT))return "x";o=o H2(CHT[substr(s,i,1)])}return o}
BEGIN{if(xor(5,3)!=6||and(6,3)!=2||xor(4294967295,1)!=4294967294||and(lshift(2147483649,1),4294967295)!=2||rshift(4294967295,31)!=1||or(2147483648,1)!=2147483649){Q=1;exit}
for(i=0;i<33;i++)PW[i]=i?PW[i-1]*2:1
for(i=0;i<64;i++)B6T[substr("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/",i+1,1)]=i
for(i=33;i<127;i++)CHT[sprintf("%c",i)]=i
I0();IVH="";for(i=1;i<=8;i++)IVH=IVH Wh(IV0[i])}

$1=="B"{SG=B6($2)}$1=="K"{PK=substr(B6($2),37)}$1=="T"{MS=Tt($2)"0a"}
END{if(Q)exit
if(length(PK)!=64||length(SG)!=15712||PK~/[^0-9a-f]/||SG~/[^0-9a-f]/||MS~/[^0-9a-f]/){print "bad";exit}
seed=substr(PK,1,32);root=substr(PK,33,32)
Ss(IVH);Cp(seed Zz(96));MID=Sg()
R=substr(SG,1,32);sf=substr(SG,33,14*13*32);sht=substr(SG,33+14*13*32)
mp="0000" MS
inner=S1(R seed root mp)
dg=substr(S1(R seed inner "00000000")S1(R seed inner "00000001"),1,60)
md=substr(dg,1,42)
tb=substr(Hb(substr(dg,43,14)),3);hi=Bi(substr(tb,1,27));lo=Bi(substr(tb,28,27))
leaf=Hi(substr(dg,57,4))%512
node=Fo(sf,md,Tx(hi,lo),leaf)
for(j=0;j<7;j++){
node=Xm(leaf,substr(sht,j*44*32+1,44*32),node,j,Tx(hi,lo))
leaf=lo%512;lo=(hi%512)*262144+int(lo/512);hi=int(hi/512)}
print(node==root?"ok":"bad")}
SLH
}
sg_m(){
	local i=0 v l p q n=
	p_e_l
	grep -qs '^sigStrict=1' "${add}"/amtmUpdate.conf && v='block the update' || v='warn only'
	printf " Add-on signatures\\n\\n amtm checks the signature of 3rd-party scripts\\n signed by their author before it installs or\\n updates them. A bad signature is always refused.\\n The signing key is remembered on first use.\\n\\n"
	[ -s "$sgD/n" ] && printf " ${R}$(cat "$sgD/n")${NC}\\n\\n" && rm -f "$sgD/n"
	[ -s "$sgD/p" ] && while read -r l p q;do [ "$q" = - ] && q= || q=' + post-quantum';[ "$p" = - ] && p='post-quantum only' q=;printf " - ${GN}$l${NC}\\n   $p$q\\n" | sed 's/\([0-9a-f]\{16\}\)[0-9a-f]*/\1../g';done <"$sgD/p"
	[ -s "$sgD/k" ] && printf "\\n ${R}Key changes to review${NC}\\n" && while read -r l p q;do i=$((i+1));[ "$p$q" = -- ] && p='no signature';[ "$q" = - ] && q=;printf " $i. $l\\n    new: $p $q\\n" | sed 's/\([0-9a-f]\{16\}\)[0-9a-f]*/\1../g';done <"$sgD/k"
	grep -qs '^sigMail=0' "${add}"/amtmUpdate.conf && l=off || l=on
	printf "\\n On a key change: ${GN}$v${NC}\\n Email on warnings and updates: ${GN}$l${NC}\\n t. Toggle warn only / block the update\\n m. Toggle email\\n"
	[ $i = 1 ] && n='1 ' || n="1-$i ";[ $i -gt 0 ] && printf " ${n% }. Accept the new key\\n" || n=
	while true;do
		printf "\\n Enter selection [${n}t m e=Exit] ";read -r v
		case "$v" in
			[Tt])	if grep -qs '^sigStrict=1' "${add}"/amtmUpdate.conf;then sed -i '/^sigStrict=/d' "${add}"/amtmUpdate.conf;else echo sigStrict=1 >>"${add}"/amtmUpdate.conf;fi;sg_m;break;;
			[Mm])	if grep -qs '^sigMail=0' "${add}"/amtmUpdate.conf;then sed -i '/^sigMail=/d' "${add}"/amtmUpdate.conf;else echo sigMail=0 >>"${add}"/amtmUpdate.conf;fi;sg_m;break;;
			[Ee])	break;;
			[1-9]|[1-9][0-9])	l=$(sed -n "${v}p" "$sgD/k" 2>/dev/null)
					if [ "$l" ];then sgI=${l%% *};l=${l#* };if [ "$l" = "- -" ]; then sg_w p;else sg_w p "$l";fi;sg_w k;sg_w s;sg_m;break;else printf "\\n input is outside selection\\n";fi;;
			*)		printf "\\n input is not an option\\n";;
		esac
	done
}

script_check(){
	atii=1;auDontCheck=
	[ "$localVother" ] && localver=$localVother || localver="$(grep "$scriptgrep" "$scriptloc" | grep -m1 -oE '[0-9]{1,2}([.][0-9]{1,2})([.][0-9]{1,2})')"
	upd="${E_BG}${NC}$localver"
	lvtpu=$localver
	if [ "$su" = 1 -a -z "$asuc" ]; then
		[ ! -f "${add}"/amtmUpdateScripts ] && touch "${add}"/amtmUpdateScripts
		[ "$checkAUenabled" -a "$autoupdate" -a "$(grep "#$scriptname" "${add}"/amtmUpdateScripts)" ] && auDontCheck=1
		if [ -z "$auDontCheck" ]; then
			c_url "$remoteurl" -o /tmp/amtm_script_check
			if grep -qF -m1 "$grepcheck" /tmp/amtm_script_check 2>/dev/null; then
				[ "$remoteVother" ] && remotever=$remoteVother || remotever="$(grep -m1 "$scriptgrep" /tmp/amtm_script_check 2>/dev/null | grep -oE '[0-9]{1,2}([.][0-9]{1,2})([.][0-9]{1,2})')"
				case "$remotever" in *[!0-9A-Za-z._-]*) remotever= ;; esac
				sg_c "$remoteurl" /tmp/amtm_script_check "$scriptloc";[ "$sgL" ] && sg_l "v$remotever: $sgL";[ -n "$sgB" -a -z "$sgL" ] && logger -t amtm "$scriptname: v$remotever skipped, $sgW"
				[ "$localmd5Other" ] && localmd5=$localmd5Other || localmd5="$(md5sum "$scriptloc" 2>/dev/null)"
				localmd5="${localmd5%% *}"
				upd="${GN_BG}$localver${NC}"
				asu_check

				if [ "$asuCompatible" = "yes" ]; then
					if [ "$(v_c $localver)" -gt "$(v_c $remotever)" ]; then
						upd="${E_BG}<- $remotever${NC}"
					elif [ "$(v_c $localver)" -lt "$(v_c $remotever)" ] || [ "$forceScriptUpdate" ]; then
						if [ "$allowAutoUpdate" -a "$auUPD" -a -z "$sgB" ]; then
							[ "$autoupdate" ] && auUPDTxt='Automatic update of' || auUPDTxt=Updating
							logger -t "amtm autoupdate" "$auUPDTxt $scriptname"
							printf "$(date +"%b %d %Y %T") $auUPDTxt $scriptname${sgW:+ ($sgW)}\\n" | tee -a "$ASU_LOG"
							sg_u
							if [ "$?" -eq 0 ]; then
								printf "$scriptname sucessfully updated from v$localver to v$remotever\\n" >>"$ASU_LOG"
								logger -t "amtm autoupdate" "$scriptname sucessfully updated from v$localver to v$remotever"
								[ "$forceScriptUpdate" ] && auUPDAGHbinUpdate=1
							else
								logger -t "amtm autoupdate" "$scriptname update v$localver to v$remotever failed"
								printf "$scriptname update v$localver to v$remotever failed\\n" | tee -a "$ASU_LOG"
							fi
							localver=
							upd="${GN_BG}$remotever${NC}"
						else
							if [ "$allowAutoUpdate" -a -z "$sgB" ]; then
								scriptUpd=1
								upd="*${E_BG}-> $remotever${NC}"
								[ "$autoupdate" ] && logger -t "amtm autoupdate" "$scriptname update available, updating..."
							else
								upd="${E_BG}-> $remotever${NC}"
							fi
							[ "$sgB" ] && upd="${E_BG}-> $remotever !sig${NC}"
							if [ "$forceScriptUpdate" -a "$(v_c $localver)" -eq "$(v_c $remotever)" ]; then
								forceOnlyUpdate=1
							else
								[ "$forceScriptUpdate" ] && tpUpd="-> $remotever ($forceScriptUpdate)" || tpUpd="-> $remotever"
							fi
							if [ "$tpu" ]; then
								[ "$forceScriptUpdate" ] && echo "- $scriptname $localver -> $remotever ($forceScriptUpdate)${sgW:+ ($sgW)} <br>" >>/tmp/amtm-tpu-check || echo "- $scriptname $localver -> $remotever${sgW:+ ($sgW)} <br>" >>/tmp/amtm-tpu-check
							fi
							[ "$autoupdate" -a "$sgB" ] || suUpd=1
						fi
					else
						if grep -q -m1 '^# amtm NoMD5check' "$scriptloc"; then
							localver="No MD5";NoMD5=1
						else
							if [ -z "$autoupdate" ]; then
								[ "$remotemd5Other" ] && remotemd5=$(grep -v '^readonly RELEASE_ASSET_KIND=' /tmp/amtm_script_check | md5sum 2>/dev/null) || remotemd5="$(md5sum /tmp/amtm_script_check 2>/dev/null)"
								remotemd5="${remotemd5%% *}"
								if [ "$localmd5" != "$remotemd5" ]; then
									upd="${E_BG}-> MD5 upd${NC}"
									tpUpd="-> MD5 upd"
									[ "$tpu" ] && echo "- $scriptname $localver, MD5 update available <br>" >>/tmp/amtm-tpu-check
									suUpd=1;MD5Show=1
								else
									localver=
								fi
							else
								localver=
							fi
						fi
					fi
					if [ -z "$tpu" -o "$updcheck" ] && [ "$tpUpd" -a -z "$autoupdate" ] && [ -z "$forceOnlyUpdate" ]; then
						echo "$(echo $scriptname)Update=\"$tpUpd\"">>"${add}"/availUpd.txt
						echo "$(echo $scriptname)MD5=\"$localmd5\"">>"${add}"/availUpd.txt
					fi
				else
					localver="${E_BG}*incompatible${NC}"; upd=
					isAsuCompatible=no
				fi
			else
				upd=" ${E_BG}upd err${NC}"
				updErr=1
				a_m " ! $scriptname: ${R}$(echo $remoteurl | awk -F[/:] '{print $4}')${NC}\\n is unreachable or file check failed."
				[ "$autoupdate" ] && logger -t "amtm autoupdate" "$scriptname Server $(echo $remoteurl | awk -F[/:] '{print $4}') is unreachable or file check failed."
			fi
		else
			logger -t "amtm autoupdate" "$scriptname disabled for autoupdate."
		fi
	else
		localver=
		[ "$asuc" ] && asu_check
	fi
	unset tpUpd localVother remoteVother remotever localmd5 remotemd5 allowAutoUpdate forceScriptUpdate forceOnlyUpdate localmd5Other remotemd5Other auDontCheck
	rm -f /tmp/amtm_script_check
}

update_amtm(){
	urlNOK=
	c_url "$amtmURL/amtm.mod" -o /tmp/amtm_check.mod
	if ! grep -q "^version=" /tmp/amtm_check.mod 2>/dev/null; then
		urlNOK=1
		f_b_url
		c_url "$amtmURL/amtm.mod" -o /tmp/amtm_check.mod
	fi
	if [ "$urlNOK" ] && ! grep -q "^version=" /tmp/amtm_check.mod 2>/dev/null; then
		if [ "$su" = 1 ]; then
			updErr=1
			thisrem=" ${E_BG}upd err${NC}"
			amtmUpd=0
			d_name="${amtmURL#*//}"; d_name="${d_name%%/*}"
			a_m " ! amtm: ${R}${d_name}${NC} is unreachable"
			[ "$autoupdate" ] && logger -t "amtm autoupdate" "amtm 1 Server ${d_name} is unreachable"
		else
			d_name="${amtmURL#*//}"; d_name="${d_name%%/*}"
			show_amtm " ! amtm: ${R}${d_name}${NC} is unreachable"
		fi
	else
		urlNOK=
	fi
	dfc=
	if [ -z "$urlNOK" ]; then
		amtmRemotever="$(grep -m1 "^version=" /tmp/amtm_check.mod 2>/dev/null)"
		amtmRemotever="${amtmRemotever#version=}"
		case "$amtmRemotever" in *[!0-9A-Za-z._-]*) amtmRemotever=0 ;; esac
		localmd5="$(md5sum "${add}"/a_fw/amtm.mod 2>/dev/null)"
		localmd5="${localmd5%% *}"
		remotemd5="$(md5sum /tmp/amtm_check.mod 2>/dev/null)"
		remotemd5="${remotemd5%% *}"
		rm -f /tmp/amtm_check.mod

		if [ "$su" = 1 ]; then
			if [ "$(v_c $version)" -lt "$(v_c $amtmRemotever)" ]; then
				thisrem="${E_BG}-> $amtmRemotever${NC}"
				thisUpd="-> $amtmRemotever"
				[ "$updcheck" ] && echo "- amtm $version $thisUpd" >>/tmp/amtm-tpu-check
				amtmUpd=1
				[ "$autoupdate" ] && logger -t "amtm autoupdate" "amtm update available: $version to $amtmRemotever."
			elif [ "$localmd5" != "$remotemd5" -a -z "$autoupdate" ]; then
				thisrem="${E_BG}-> MD5 upd${NC}"
				thisUpd="-> MD5 upd"
				[ "$updcheck" ] && echo "- amtm $version, MD5 hash change detected" >>/tmp/amtm-tpu-check
				amtmUpd=2;MD5Show=1
				[ "$autoupdate" ] && logger -t "amtm autoupdate" "amtm $version: MD5 hash change detected."
			else
				thisrem="${GN_BG}$version${NC}"
				amtmUpd=0
			fi
			if [ "$amtmUpd" -gt 0 -a -z "$autoupdate" ]; then
				echo "amtmUpdate=\"$thisUpd\"">>"${add}"/availUpd.txt
				echo "amtmMD5=\"$localmd5\"">>"${add}"/availUpd.txt
			fi
		else
			if [ "$version" != "$amtmRemotever" ]; then
				a_m "updated from $version to $amtmRemotever"
			elif [ "$localmd5" != "$remotemd5" ]; then
				a_m "MD5 update applied"
			else
				a_m "force updated to $amtmRemotever"
			fi
			g_s_f
			g_i_m "${add}"
			[ -s "${add}"/availUpd.txt ] && . "${add}"/availUpd.txt
			if [ "$amtmUpdate" ] && [ "$amtmMD5" != "$(md5sum "${add}"/a_fw/amtm.mod | awk '{print $1}')" ]; then
				[ -s "${add}"/availUpd.txt ] && sed -i '/^amtm.*/d' "${add}"/availUpd.txt
				unset amtmUpdate amtmMD5
			fi
			[ -z "$autoupdate" -a -z "$no3rdphint" ] && [ "$tpw" = 1 -a "$tps" = 1 ] && a_m "\\n For ${R}3rd-party script updates${NC}, use their\\n own update function."
			unset tpw no3rdphint
			exec "$0" " amtm $am"
		fi
	else
		if [ "$updcheck" ]; then
			echo "$am" >>/tmp/amtm-tpu-check
			logger -s -t "amtm updcheck" "Exited check, Server $d_name is unreachable"
			exit 0
		elif [ "$autoupdate" = 1 ]; then
			logger -s -t "amtm autoupdate" "amtm Server $d_name is unreachable"
			exit 0
		elif [ "$updErr" = 1 -a "$tpu" = 1 ]; then
			logger -s -t "amtm updcheck" "Server $d_name is unreachable"
			exit 0
		else
			logger -t "amtm" "Server error during update check"
		fi
	fi
}

reset_amtm(){
	rm_entware() {
		if [ -f "/jffs/scripts/services-stop" ]; then
			[ -f /opt/etc/init.d/rc.unslung ] && /opt/etc/init.d/rc.unslung stop
			sleep 2
			sed -i '/rc.unslung stop/d' /jffs/scripts/services-stop
			r_w_e /jffs/scripts/services-stop
		fi
		rm -rf "$(readlink /tmp/opt)"
		# if readlink above returns nothing we try it the hard way.
		opkgFile=$(/usr/bin/find /mnt/*/entware/bin/opkg 2> /dev/null)
		if [ -f "$opkgFile" ]; then
			rm -rf "${opkgFile%/bin/opkg}"
		else
			opkgUnknown=$(/usr/bin/find /mnt/*/entware*/bin/opkg 2> /dev/null)
			[ "$opkgUnknown" ] && rm -rf "${opkgUnknown%/bin/opkg}"
		fi
		# remove dead /opt if it still exists after all the hard work above
		if [ -L /tmp/opt ]; then
			rm -f /tmp/opt 2> /dev/null
			rm -f /opt 2> /dev/null
		fi
	}

	p_e_l
	printf " amtm reset options\\n\\n Enter option for more info.\\n\\n Use ${E_BG} i ${NC} to see the list of 3rd-party\\n and amtm's own (non 3rd-party) scripts.\\n\\n"
	printf " 1. Reset amtm.\\n    This resets amtm and its own settings.\\n    3rd-party scripts are NOT affected.\\n\\n"
	printf " 2. Reset amtm, remove scripts and Entware.\\n    This resets amtm and its own settings\\n    and removes all 3rd-party scripts,\\n    including Entware - if installed.\\n    3rd-party scripts WILL be removed.\\n\\n"
	printf " 3. Remove Entware.\\n    This removes the Entware repository.\\n    3rd-party scripts depending on Entware\\n    may no longer work after removing.\\n"
	while true; do
		printf "\\n Enter selection [1-3 e=Exit] ";read -r continue
		case "$continue" in
			1)		p_e_l
					printf " This resets all amtm settings.\\n\\n Note that resetting amtm will NOT remove or\\n uninstall any 3rd-party scripts.\\n\\n"
					printf " However, when found it will remove the Disk\\n check script and log, the Format disk log,\\n the Reboot scheduler, the LED control and\\n"
					printf " email settings you may have set.\\n"
					c_d
					if [ -f /jffs/scripts/pre-mount ] && grep -q "disk_check.mod run # Added by amtm" /jffs/scripts/pre-mount; then
						sed -i '\~disk_check.mod run # Added by amtm~d' /jffs/scripts/pre-mount
						r_w_e /jffs/scripts/pre-mount
					fi
					if [ -f /jffs/scripts/init-start ] && grep -q "amtm_RebootScheduler" /jffs/scripts/init-start; then
						sed -i '\~amtm_RebootScheduler~d' /jffs/scripts/init-start
						r_w_e /jffs/scripts/init-start
						cru d amtm_RebootScheduler
					fi
					if [ -f /jffs/scripts/init-start ] && grep -q "routerdate restore" /jffs/scripts/init-start; then
						sed -i '\~routerdate restore~d' /jffs/scripts/init-start
						r_w_e /jffs/scripts/init-start
						cru d amtm_RouterDate
					fi
					if [ -f /jffs/scripts/services-stop ] && grep -q "routerdate save" /jffs/scripts/services-stop; then
						sed -i '\~routerdate save~d' /jffs/scripts/services-stop
						r_w_e /jffs/scripts/services-stop
					fi
					if [ -f "${add}"/led_control.mod ]; then
						sh "${add}"/led_control.mod -on -p >/dev/null 2>&1
						rm "${add}"/led*
						if [ "$auraLED" ] && [ "$(nvram get ledg_scheme)" = 0 -a "$(nvram get ledg_scheme_old)" ]; then
							nvram set ledg_scheme=$(nvram get ledg_scheme_old)
							nvram commit
							service restart_leds
							sleep 1
						fi
						cru d amtm_LEDcontrol_on
						cru d amtm_LEDcontrol_off
						cru d amtm_LEDcontrol_update
						if [ "$(nvram get led_disable)" = 1 ]; then
							nvram set led_disable=0
							nvram commit
							service restart_leds
						fi
					fi
					if [ -f /jffs/scripts/services-start ] && grep -q "${add}/led.*" /jffs/scripts/services-start; then
						sed -i "\~${add}/led.*~d" /jffs/scripts/services-start
						r_w_e /jffs/scripts/services-start
					fi
					if [ -f /jffs/scripts/services-start ] && grep -q "^/bin/sh ${add}/shell_history.mod" /jffs/scripts/services-start; then
						sed -i "\~${add}/shell.*~d" /jffs/scripts/services-start
						r_w_e /jffs/scripts/services-start
						rm -f /home/root/.ash_history /tmp/amtm_sort_s_h
					fi
					if [ -f /jffs/scripts/services-start ] && grep -q "amtm_Automatic_script_update" /jffs/scripts/services-start; then
						cru d amtm_Automatic_script_update
						sed -i '/amtm_Automatic_script_update/d' /jffs/scripts/services-start
						r_w_e /jffs/scripts/services-start
					fi
					if [ -f /jffs/scripts/update-notification ] && grep -q "created by amtm" /jffs/scripts/update-notification; then
						rm -f /jffs/scripts/update-notification
					fi
					[ -f "$shared_amtm_wl" ] && rm -f "$shared_amtm_wl"
					rm -rf "${add}"

					clear
					ascii_logo "  amtm settings reset"
					echo
					echo "   Goodbye!"
					echo
					exit 0
					break;;
			2)		p_e_l
					printf " This resets amtm and removes all\\n 3rd-party scripts including Entware - if\\n installed - from this router.\\n\\n"
					printf " Note that this option will NOT restore the\\n router settings (NVRAM) to default.\\n\\n It empties these directories:\\n"
					printf " - /jffs/addons\\n - /jffs/configs\\n - /jffs/scripts\\n\\n Additionally, if found it removes:\\n"
					printf " - directory /jffs/dnscrypt\\n - directory /mnt/*/skynet\\n - Entware repository\\n - the SWAP file\\n\\n The router automatically reboots after this.\\n"
					c_d
					rm_entware
					if [ -f "$swl" ]; then
						sync; echo 3 > /proc/sys/vm/drop_caches
						swapoff "$swl"
						rm -f "$swl"
					fi
					if [ -f /jffs/scripts/services-start ] && grep -q "${add}/led.*" /jffs/scripts/services-start; then
						if [ "$auraLED" ] && [ "$(nvram get ledg_scheme)" = 0 -a "$(nvram get ledg_scheme_old)" ]; then
							nvram set ledg_scheme=$(nvram get ledg_scheme_old)
							nvram commit
						fi
						if [ "$(nvram get led_disable)" = 1 ]; then
							nvram set led_disable=0
							nvram commit
						fi
					fi
					rm -rf /jffs/configs/*
					rm -rf /jffs/scripts/*
					rm -rf /jffs/addons/*
					rm -rf /jffs/dnscrypt
					skynetcfg=$(/usr/bin/find /mnt/*/skynet/skynet.cfg 2> /dev/null)
					[ -f "$skynetcfg" ] && rm -rf "${skynetcfg%/skynet.cfg}"

					trap '' 2
					clear
					ascii_logo '  Everything reset and removed. Goodbye!'
					printf "\\n   amtm reboots this router now\\n\\n"
					service reboot >/dev/null 2>&1 &
					exit 0
					break;;
			3)		p_e_l
					printf " This removes Entware from this router.\\n\\n Beware that if you have scripts installed\\n that depend on Entware that they no longer\\n"
					printf " work after removing.\\n\\n You have been warned.\\n\\n The router automatically reboots after this.\\n"
					c_d
					if [ -f /jffs/scripts/post-mount ]; then
						sed -i '/mount-entware./d' /jffs/scripts/post-mount
						r_w_e /jffs/scripts/post-mount
					fi
					if [ -d /jffs/addons/diversion ]; then
						rm -f /jffs/addons/diversion/mount-entware.div
						[ "$(ls -A /jffs/addons/diversion)" ] || rm -rf /jffs/addons/diversion
					fi
					r_m mount-entware.mod
					[ -L /tmp/opt ] && rmText="Removed all traces of Entware" || rmText="Entware not found but removed all traces if found"
					rm_entware

					trap '' 2
					clear
					printf "\\n $rmText.\\n amtm reboots this router now\\n\\n"
					service reboot >/dev/null 2>&1 &
					exit 0
					break;;
			[Ee])	show_amtm menu;break;;
			*)		printf "\\n input is not an option\\n";;
		esac
	done
}
#eof
