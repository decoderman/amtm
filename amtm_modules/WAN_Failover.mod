#!/bin/sh
#bof
[ "$sgD" ] || a_i(){ c_url "$1" -o "$2" --create-dirs;}
WAN_Failover_installed(){
	scriptgrep='^VERSION='
	dwftext='Dual WAN Failover'

	devmode=
	branch=wan-failover.sh
	if [ -f /jffs/configs/wan-failover.conf ] && grep -q 'DEVMODE=1' /jffs/configs/wan-failover.conf; then
		devmode=D
		branch=wan-failover-beta.sh
	fi

	if [ "$su" = 1 ]; then
		remoteurl=https://raw.githubusercontent.com/Ranger802004/asusmerlin/main/$branch
		grepcheck=Ranger802004
	fi
	script_check
	if [ -z "$su" -a -z "$tpu" ] && [ "$Dual_WAN_FailoverUpdate" ]; then
		dwftext='WAN Failover'
		localver="$lvtpu"
		upd="${E_BG}$Dual_WAN_FailoverUpdate${NC}"
		if [ "$Dual_WAN_FailoverMD5" != "$(md5sum "$scriptloc" | awk '{print $1}')" ]; then
			[ -f "${add}"/availUpd.txt ] && sed -i '/^Dual_WAN_Failover.*/d' "${add}"/availUpd.txt
			upd="${E_BG}${NC}$lvtpu"
			unset localver Dual_WAN_FailoverUpdate Dual_WAN_FailoverMD5
			dwftext='Dual WAN Failover'
		fi
	fi
	[ "$suUpd" = 1 ] && dwftext='WAN Failover'
	[ -z "$updcheck" -a -z "$ss" ] && printf "${GN_BG} wf${NC} %-9s%-21s%${COR}s\\n" "open" "$dwftext $devmode $localver" " $upd"
	case_wf(){
		trap trap_ctrl 2
		trap_ctrl(){
			sleep 2
			exec "$0"
		}
		/jffs/scripts/wan-failover.sh
		trap - 2
		sleep 2
		show_amtm menu
	}
}
install_WAN_Failover(){
	p_e_l
	printf " This installs Dual WAN Failover - replace the\\n factory ASUS WAN Failover functionality\\n on your router.\\n\\n"
	printf " Author: Ranger802004\\n snbforums.com/forums/asuswrt-merlin-addons.60/?prefix_id=43\\n"
	c_d
	a_i https://raw.githubusercontent.com/Ranger802004/asusmerlin/main/wan-failover.sh "/jffs/scripts/wan-failover.sh" && chmod 755 /jffs/scripts/wan-failover.sh && sh /jffs/scripts/wan-failover.sh install
	sleep 2
	if [ -f /jffs/scripts/wan-failover.sh ]; then
		show_amtm " Dual WAN Failover installed"
	else
		am=;show_amtm " Dual WAN Failover installation failed"
	fi
}
#eof
