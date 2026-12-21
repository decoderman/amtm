#!/bin/sh
#bof
[ "$sgD" ] || a_i(){ c_url "$1" -o "$2" --create-dirs;}
skynet_installed(){
	localVother=$(grep -m1 -oE '[0-9]{1,2}([.][0-9]{1,2})([.][0-9]{1,2})' "$scriptloc")
	if [ "$su" = 1 ]; then
		remoteurl=https://raw.githubusercontent.com/Adamm00/IPSet_ASUS/master/firewall.sh
		remoteVother="$(c_url "$remoteurl" | grep -m1 -oE '[0-9]{1,2}([.][0-9]{1,2})([.][0-9]{1,2})')"
		grepcheck=Adamm
	fi
	script_check
	if [ -z "$su" -a -z "$tpu" ] && [ "$skynetUpdate" ]; then
		localver="$lvtpu"
		upd="${E_BG}$skynetUpdate${NC}"
		if [ "$skynetMD5" != "$(md5sum "$scriptloc" | awk '{print $1}')" ]; then
			[ -f "${add}"/availUpd.txt ] && sed -i '/^skynet.*/d' "${add}"/availUpd.txt
			upd="${E_BG}${NC}$lvtpu"
			unset localver skynetUpdate skynetMD5
		fi
	fi
	[ -z "$updcheck" -a -z "$ss" ] && printf "${GN_BG} 2 ${NC} %-9s%-21s%${COR}s\\n" "open" "Skynet        $localver" " $upd"
	case_2(){
		/jffs/scripts/firewall
		sleep 2
		show_amtm menu
	}
}
install_skynet(){
	p_e_l
	printf " This installs Skynet - Router Firewall & Security\\n Enhancements on your router.\\n\\n"
	printf " Author: Adamm\\n snbforums.com/forums/asuswrt-merlin-addons.60/?prefix_id=14\\n\\n"
	printf " Regular contributors: SomeWhereOverTheRainBow, dave14305\\n"
	c_d
	if ! ipset -v 2>/dev/null | grep -qE 'v6|v7'; then
		am=;show_amtm " Skynet install aborted,\\n IPSet version on router not supported:\\n$(ipset -v 2>/dev/null | sed -e 's/^/ /')"
	elif [ -f /jffs/scripts/firewall ] && grep -qm1 'underd0se' /jffs/scripts/firewall; then
		am=;show_amtm " Unsupported Skynet Zero by @underd0se\\n detected.\\n Uninstall it to install the amtm supported\\n Skynet by @Adamm."
	else
		a_i https://raw.githubusercontent.com/Adamm00/IPSet_ASUS/master/firewall.sh /jffs/scripts/firewall && chmod +x /jffs/scripts/firewall && sh /jffs/scripts/firewall install
		sleep 2
		if [ -f /jffs/scripts/firewall ]; then
			show_amtm " Skynet installed"
		else
			am=;show_amtm " Skynet installation failed"
		fi
	fi
}
#eof
