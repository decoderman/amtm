#!/bin/sh
#bof 
[ "$sgD" ] || a_i(){ c_url "$1" -o "$2" --create-dirs;}
Diversion_installed(){
	[ -f "${add}"/diversion.mod ] && rm -rf "${add}"/diversion.mod
	localVother="$(grep ^VERSION "$scriptloc" | cut -d'=' -f2)"
	if [ "$su" = 1 ]; then
		case "$amtmBranch" in
			LOCAL) 	remoteurl="http://diversion.arpa/diversion_adblocking/diversion";;
			*) 		remoteurl="https://diversion.ch/diversion_adblocking/diversion";;
		esac
		remoteVother="$(c_url "$remoteurl" | grep ^VERSION | cut -d'=' -f2)"
		grepcheck=thelonelycoder
	fi
	script_check

	if [ -z "$su" -a -z "$tpu" ] && [ "$DiversionUpdate" ]; then
		localver="$lvtpu"
		upd="${E_BG}$DiversionUpdate${NC}"
		if [ "$DiversionMD5" != "$(md5sum "$scriptloc" | awk '{print $1}')" ]; then
			[ -f "${add}"/availUpd.txt ] && sed -i '/^Diversion.*/d' "${add}"/availUpd.txt
			upd="${E_BG}${NC}$lvtpu"
			unset localver DiversionUpdate DiversionMD5
		fi
	fi

	[ -z "$updcheck" -a -z "$ss" ] && printf "${GN_BG} 1 ${NC} %-9s%-21s%${COR}s\\n" "open" "Diversion     $localver" " $upd"
	case_1(){
		trap trap_ctrl 2
		trap_ctrl(){
			sleep 2
			exec "$0"
		}
		/opt/bin/diversion
		trap - 2
		sleep 2
		show_amtm menu
	}
}
install_Diversion(){
	p_e_l
	printf " This installs Diversion - the Router Adblocker\\n on your router.\\n\\n"
	printf " Author: thelonelycoder\\n snbforums.com/forums/asuswrt-merlin-addons.60/?prefix_id=10\\n"
	c_d
	case "$amtmBranch" in
		LOCAL) 	remoteurl="http://diversion.arpa/install";;
		*) 		remoteurl="https://diversion.ch/install";;
	esac
	a_i "$remoteurl" install && sh install
	sleep 2
	if [ -f /opt/bin/diversion ]; then
		show_amtm " Diversion installed"
	else
		am=;show_amtm " Diversion installation failed"
	fi
}
#eof
