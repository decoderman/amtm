#!/bin/sh
#bof
[ "$sgD" ] || a_i(){ c_url "$1" -o "$2" --create-dirs;}
rtrmon_installed(){
	localVother="$(grep ^Version "$scriptloc" | awk '{print $1}' | sed -e 's/Version=//;s/"//g')"
	if [ "$su" = 1 ]; then
		remoteurl=https://raw.githubusercontent.com/ViktorJp/RTRMON/main/rtrmon.sh
		remoteVother="$(c_url "$remoteurl" | grep ^Version | awk '{print $1}' | sed -e 's/Version=//;s/"//g')"
		grepcheck=ViktorJp
	fi
	script_check
	if [ -z "$su" -a -z "$tpu" ] && [ "$rtrmonUpdate" ]; then
		localver="$lvtpu"
		upd="${E_BG}$rtrmonUpdate${NC}"
		if [ "$rtrmonMD5" != "$(md5sum "$scriptloc" | awk '{print $1}')" ]; then
			[ -f "${add}"/availUpd.txt ] && sed -i '/^rtrmon.*/d' "${add}"/availUpd.txt
			upd="${E_BG}${NC}$lvtpu"
			unset localver rtrmonUpdate rtrmonMD5
		fi
	fi
	[ -z "$updcheck" -a -z "$ss" ] && printf "${GN_BG} rt${NC} %-9s%-21s%${COR}s\\n" "open" "RTRMON      $localver" " $upd"
	case_rt(){
		trap trap_ctrl 2
		trap_ctrl(){
			sleep 2
			echo "${NC}"
			exec "$0"
		}
		/jffs/scripts/rtrmon.sh -setup
		trap - 2
		sleep 2
		show_amtm menu
	}
}
install_rtrmon(){
	p_e_l
	printf " This installs RTRMON - Monitor your Router's\\n Health on your router.\\n\\n"
	printf " Author: Viktor Jaep\\n snbforums.com/forums/asuswrt-merlin-addons.60/?prefix_id=37\\n"
	c_d
	a_i https://raw.githubusercontent.com/ViktorJp/RTRMON/main/rtrmon.sh /jffs/scripts/rtrmon.sh && chmod a+rx /jffs/scripts/rtrmon.sh && /jffs/scripts/rtrmon.sh -setup
	sleep 2
	if [ -f /jffs/scripts/rtrmon.sh ]; then
		show_amtm " RTRMON installed"
	else
		am=;show_amtm " RTRMON installation failed"
	fi
}
#eof
