#!/bin/sh
#bof
[ "$sgD" ] || a_i(){ c_url "$1" -o "$2" --create-dirs;}
scribe_installed(){
	scriptgrep='^scribe_ver=\| scribe_ver='
	if [ "$su" = 1 ]; then
		remoteurl=https://raw.githubusercontent.com/AMTM-OSR/scribe/master/scribe.sh
		grepcheck=cmkelley
	fi
	script_check
	if [ -z "$su" -a -z "$tpu" ] && [ "$scribeUpdate" ]; then
		localver="$lvtpu"
		upd="${E_BG}$scribeUpdate${NC}"
		if [ "$scribeMD5" != "$(md5sum "$scriptloc" | awk '{print $1}')" ]; then
			[ -f "${add}"/availUpd.txt ] && sed -i '/^scribe.*/d' "${add}"/availUpd.txt
			upd="${E_BG}${NC}$lvtpu"
			unset localver scribeUpdate scribeMD5
		fi
	fi
	[ -z "$updcheck" -a -z "$ss" ] && printf "${GN_BG} 5 ${NC} %-9s%-21s%${COR}s\\n" "open" "scribe        $localver" " $upd"
	case_5(){
		/jffs/scripts/scribe
		sleep 2
		show_amtm menu
	}
}
install_scribe(){
	p_e_l
	printf " This installs scribe - syslog-ng and logrotate\\n installer on your router.\\n\\n"
	printf " Original Author: cmkelley\\n snbforums.com/forums/asuswrt-merlin-addons.60/?prefix_id=7\\n\\n"
	printf " This script is now maintained by the AMTM-OSR team,\\n the AMTM Orphaned Script Revival repository.\\n"
	printf " Visit and learn more about their mission here:\\n https://github.com/AMTM-OSR\\n"
	c_d
	a_i https://raw.githubusercontent.com/AMTM-OSR/scribe/master/scribe.sh /jffs/scripts/scribe && chmod 0755 /jffs/scripts/scribe && /jffs/scripts/scribe install
	sleep 2
	if [ -f /jffs/scripts/scribe ]; then
		show_amtm " scribe installed"
	else
		am=;show_amtm " scribe installation failed"
	fi
}
#eof
