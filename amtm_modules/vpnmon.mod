#!/bin/sh
#bof
[ "$sgD" ] || a_i(){ c_url "$1" -o "$2" --create-dirs;}
vpnmon_installed(){
	localVother="$(grep ^version "$scriptloc" | awk '{print $1}' | sed -e 's/version=//;s/"//g')"
	if [ "$su" = 1 ]; then
		remoteurl=https://raw.githubusercontent.com/ViktorJp/VPNMON-R3/main/vpnmon-r3.sh
		remoteVother="$(c_url "$remoteurl" | grep ^version | awk '{print $1}' | sed -e 's/version=//;s/"//g')"
		grepcheck=VPNMON-R3
	fi
	script_check
	if [ -z "$su" -a -z "$tpu" ] && [ "$vpnmonUpdate" ]; then
		localver="$lvtpu"
		upd="${E_BG}$vpnmonUpdate${NC}"
		if [ "$vpnmonMD5" != "$(md5sum "$scriptloc" | awk '{print $1}')" ]; then
			[ -f "${add}"/availUpd.txt ] && sed -i '/^vpnmon.*/d' "${add}"/availUpd.txt
			upd="${E_BG}${NC}$lvtpu"
			unset localver vpnmonUpdate vpnmonMD5
		fi
	fi
	[ -z "$updcheck" -a -z "$ss" ] && printf "${GN_BG} vp${NC} %-9s%-21s%${COR}s\\n" "open" "VPNMON-R3      $localver" " $upd"
	case_vp(){
		trap trap_ctrl 2
		trap_ctrl(){
			sleep 2
			echo "${NC}"
			exec "$0"
		}
		[ ! -x /jffs/scripts/vpnmon-r3.sh ] && chmod 0755 /jffs/scripts/vpnmon-r3.sh
		/jffs/scripts/vpnmon-r3.sh
		trap - 2
		sleep 2
		show_amtm menu
	}
}
install_vpnmon(){
	p_e_l
	printf " This installs VPNMON-R3 - Monitor WAN,\\n Dual WAN or VPN Health & Reset Multiple VPN\\n Connections on your router.\\n\\n"
	printf " Author: Viktor Jaep\\n snbforums.com/forums/asuswrt-merlin-addons.60/?prefix_id=36\\n"
	c_d
	a_i https://raw.githubusercontent.com/ViktorJp/VPNMON-R3/main/vpnmon-r3.sh /jffs/scripts/vpnmon-r3.sh && chmod 755 /jffs/scripts/vpnmon-r3.sh && /jffs/scripts/vpnmon-r3.sh -setup
	sleep 2
	if [ -f /jffs/scripts/vpnmon-r3.sh ]; then
		show_amtm " VPNMON-R3 installed"
	else
		am=;show_amtm " VPNMON-R3 installation failed"
	fi
}
#eof
