#!/bin/sh
#bof
[ "$sgD" ] || a_i(){ c_url "$1" -o "$2" --create-dirs;}
MerlinAU_installed(){
	scriptgrep=' SCRIPT_VERSION='
	if [ "$su" = 1 ]; then
		remoteurl=https://raw.githubusercontent.com/ExtremeFiretop/MerlinAutoUpdate-Router/main/MerlinAU.sh
		localmd5Other=$(grep -v '^readonly RELEASE_ASSET_KIND=' "$scriptloc" | md5sum 2>/dev/null)
		remotemd5Other=1
		grepcheck=ExtremeFiretop
	fi
	script_check
	if [ -z "$su" -a -z "$tpu" ] && [ "$MerlinAUUpdate" ]; then
		localver="$lvtpu"
		upd="${E_BG}$MerlinAUUpdate${NC}"
		if [ "$MerlinAUMD5" != "$(md5sum "$scriptloc" | awk '{print $1}')" ]; then
			[ -f "${add}"/availUpd.txt ] && sed -i '/^MerlinAU.*/d' "${add}"/availUpd.txt
			upd="${E_BG}${NC}$lvtpu"
			unset localver MerlinAUUpdate MerlinAUMD5
		fi
	fi
	[ -z "$updcheck" -a -z "$ss" ] && printf "${GN_BG} 8 ${NC} %-9s%-21s%${COR}s\\n" "open" "MerlinAU      $localver" " $upd"
	case_8(){
		trap trap_ctrl 2
		trap_ctrl(){
			sleep 2
			exec "$0"
		}
		/jffs/scripts/MerlinAU.sh
		trap - 2
		sleep 2
		show_amtm menu
	}
}
install_MerlinAU(){
	p_e_l
	printf " This installs MerlinAU - The Ultimate\\n Firmware Auto-Updater on your router.\\n\\n"
	printf " Author: ExtremeFiretop\\n snbforums.com/forums/asuswrt-merlin-addons.60/?prefix_id=41\\n"
	printf " Major contributor: Martinski\\n"
	c_d
	clear
	a_i https://github.com/ExtremeFiretop/MerlinAutoUpdate-Router/releases/latest/download/MerlinAU-install.sh \
		/jffs/scripts/MerlinAU.sh && chmod 0755 /jffs/scripts/MerlinAU.sh && /jffs/scripts/MerlinAU.sh install
	sleep 2
	if [ -f /jffs/scripts/MerlinAU.sh ]; then
		show_amtm " MerlinAU installed"
	else
		am=;show_amtm " MerlinAU installation failed"
	fi
}
#eof
