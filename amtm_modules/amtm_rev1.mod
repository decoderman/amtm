#!/bin/sh
#bof
c_url(){ [ -f /opt/bin/curl ] && curlv=/opt/bin/curl || curlv=/usr/sbin/curl;$curlv -fsNL --connect-timeout 10 --retry 3 --max-time 12 "$@";}
f_b_url(){ a_m " ! using ${R}fallback server${NC} diversion.ch";amtmURL=https://diversion.ch/amtm_fw;dfc=1;g_m "$@";}
g_m(){
	[ "$3" ] || set -- "$1" "$2" "${add}"
	if [ "$2" = new ]; then
		[ ! -f /tmp/amtm-dl ] && a_m "\\n Getting from $(echo $amtmURL | awk -F[/:] '{print $4}')"
		touch /tmp/amtm-dl
		c_url "$amtmURL/$1" -o "$3/${1}.new"
		if [ -s "$3/${1}.new" ]; then
			if grep -wq '^#bof' "$3/${1}.new" && grep -wq '^#eof' "$3/${1}.new"; then
				file=$(echo $1 | sed 's/-/_/g')
				if [ -f "${add}/a_fw/amtm.modules.hash" ]; then
					. "${add}"/a_fw/amtm.modules.hash
					[ "$(md5sum "$3/${1}.new" | awk '{print $1}')" = "$(eval "echo \${${file%.*}}")" ] && OK=" ${GN}hash-OK${NC}" || OK=" ${R}hash-Not-OK${NC}"
				else
					OK="${R} X ${NC}"
				fi
				mv -f "$3/${1}.new" "$3/$1"
				[ "$3" != "/tmp" ] && a_m " - Module ${GN}$1${NC} ${rdl}downloaded$OK"
				sfp=1;dlok=1;dfc=
			elif [ "$1" = "amtm.modules.sig" -o "$1" = "amtm.modules.hash" ]; then
				mv -f "$3/${1}.new" "$3/${1}.tmp"
				a_m " - Signature ${GN}$1${NC} ${rdl}downloaded"
				sfp=1;dlok=1;dfc=
			elif [ "$1" = amtm.mod.pub -o "$1" = amtm.mod.sig ]; then
				mv -f "$3/${1}.new" "$3/${1}.tmp"
				a_m " - Signature ${GN}$1${NC} ${rdl}downloaded"
				sfp=1;dlok=1;dfc=
			else
				rm -f "$3/${1}.new"
				a_m " ! Module ${R}$1${NC} is not an amtm file"
				dlok=0
				[ -z "$dfc" ] && f_b_url "$@"
			fi
		elif [ -f "$3/$1" ]; then
			rm -f "$3/${1}.new"
			a_m " ! Module ${R}$1${NC} ${rdl}download failed, using existing file"
			dlok=0
			[ -z "$dfc" ] && f_b_url "$@"
		else
			rm -f "$3/${1}.new"
			a_m " ! Module ${R}$1${NC} ${rdl}download failed"
			dlok=0
			[ -z "$dfc" ] && f_b_url "$@"
		fi
	fi
	if [ "$2" = include ]; then
		if [ -f "$3/$1" ]; then
			. "$3/$1"
			dlok=1
		else
			g_m "$1" new "$3"
			[ -f "$3/$1" ] && . "$3/$1" || dlok=0
		fi
	fi
}
run_amtm(){
	if [ ! -f "${add}"/a_fw/amtm.mod ] || [ -f /jffs/scripts/amtm ]; then
		init_amtm
	else
		case "$1" in
			"") 		[ "$am" ] && show_amtm "$am" || show_amtm menu;;
			tpu) 		tpu_check;;
			updcheck) 	upd_check;;
			autoupdate)	auto_script_update;;
			*)			show_amtm "$1";;
		esac
	fi
}
#eof
