#!/bin/sh
#bof
[ "$sgD" ] || a_i(){ c_url "$1" -o "$2" --create-dirs;}
wxmon_installed(){
	localVother="$(grep ^version "$scriptloc" | sed -e 's/version=//;s/"//g')"
	if [ "$su" = 1 ]; then
		remoteurl=https://raw.githubusercontent.com/ViktorJp/WXMON/master/wxmon.sh
		remoteVother="$(c_url "$remoteurl" | grep ^version | sed -e 's/version=//;s/"//g')"
		grepcheck=ViktorJp
	fi
	script_check
	if [ -z "$su" -a -z "$tpu" ] && [ "$wxmonUpdate" ]; then
		localver="$lvtpu"
		upd="${E_BG}$wxmonUpdate${NC}"
		if [ "$wxmonMD5" != "$(md5sum "$scriptloc" | awk '{print $1}')" ]; then
			[ -f "${add}"/availUpd.txt ] && sed -i '/^wxmon.*/d' "${add}"/availUpd.txt
			upd="${E_BG}${NC}$lvtpu"
			unset localver wxmonUpdate wxmonMD5
		fi
	fi
	[ -z "$updcheck" -a -z "$ss" ] && printf "${GN_BG} wx${NC} %-9s%-21s%${COR}s\\n" "open" "WXMON     $localver" " $upd"
	case_wx(){
		trap trap_ctrl 2
		trap_ctrl(){
			sleep 2
			echo "${NC}"
			exec "$0"
		}
		/jffs/scripts/wxmon.sh
		trap - 2
		sleep 2
		show_amtm menu
	}
}
install_wxmon(){
	p_e_l
	printf " This installs WXMON - Localized Weather Monitoring, extended forecasts, including aviation METARs and TAFs! (US/Global!)\\n on your router.\\n\\n"
	printf " Author: Viktor Jaep\\n snbforums.com/forums/asuswrt-merlin-addons.60/?prefix_id=47\\n"
	c_d
	a_i https://raw.githubusercontent.com/ViktorJp/WXMON/master/wxmon.sh /jffs/scripts/wxmon.sh && chmod a+rx /jffs/scripts/wxmon.sh && /jffs/scripts/wxmon.sh -setup

	sleep 2
	if [ -f /jffs/scripts/wxmon.sh ]; then
		show_amtm " WXMON  installed"
	else
		am=;show_amtm " WXMON  installation failed"
	fi
}
#eof
