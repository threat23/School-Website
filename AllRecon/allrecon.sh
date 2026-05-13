#!/bin/bash

# ─── GLORIOUS BANNER ────────────────────────────────────────
clear

# Dependency checks
for cmd in toilet lolcat; do
    command -v $cmd &>/dev/null || {
        echo "❌ $cmd is not installed. Install it first."
        [[ $cmd == "lolcat" ]] && echo "    sudo gem install lolcat"
        [[ $cmd == "toilet" ]] && echo "    sudo apt install toilet"
        exit 1
    }
done

# Decorative bar
bar="━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Tagline pool
taglines=(
  "Humphrey Chile | THREAT | VON | & JOSH "
  "Elite Recon Suite | Code Red Ops | Threat Intelligence Division"
  "Scan Deep. Strike Hard. Vanish Clean."
  "Surveillance Is Tactical. Silence Is Survival."
  "Built for Hackers, Hardened for Warzones."
  "Your Perimeter Just Became My Playground."
  "Recon. Exploit. Report. Repeat."
)

# Select random tagline
tagline=${taglines[$RANDOM % ${#taglines[@]}]}

# Show banner
echo "$bar" | lolcat
toilet -f big "VON.THREAT" --metal | lolcat
echo -e "\n$(toilet -f big -F border --gay 'AllRecon')" | lolcat
echo "$bar" | lolcat
echo -e "\e[1;37m$tagline\e[0m" | lolcat
echo ""

# ─── LOADING FX ──────────────────────────────────────────────
echo -ne "$(tput bold)🚀 Initializing VON.THREAT Scan Engine... $(tput sgr0)"
spinner=("|" "/" "-" "\\")
for i in {1..20}; do
  printf "\b${spinner[i % 4]}"
  sleep 0.1
done
printf "\b\n"

progress=""
max=30

echo -ne "$(tput bold)🔋 Charging payload modules: ["
for ((i=1; i<=max; i++)); do
    progress+="█"
    percent=$((i * 100 / max))
    echo -ne "\r$(tput bold)🔋 Charging payload modules: [${progress}$(tput sgr0)$(tput bold)$(printf '%*s' $((max - i)) '')] $percent%%$(tput sgr0)"
    sleep 0.05
done

echo -e "\n"

echo -ne "$(tput bold)👁️  Acquiring live targets"
for dot in {1..10}; do
    echo -ne "$(tput setaf $((30 + dot % 7))).$(tput sgr0)"; sleep 0.1
done
echo -e "\n$(tput bold)[+] Target lock confirmed.$(tput sgr0)"
echo ""

# ─── IP DETECTION ──────────────────────────────────────────────
internal_ip=$(hostname -I | awk '{print $1}')
external_ip=$(curl -s ifconfig.me)
if [[ -z "$external_ip" ]]; then
    external_ip=$(dig +short myip.opendns.com @resolver1.opendns.com)
fi

echo ""
echo -e "$(tput bold)$(tput setaf 4)📡 Internal IP  : $(tput sgr0)${internal_ip}$(tput sgr0)"
echo -e "$(tput bold)$(tput setaf 2)🌐 External IP  : $(tput sgr0)${external_ip}$(tput sgr0)"
echo ""

# ─── MAIN MENU ─────────────────────────────────────────────
echo "Select Scan Type:"
echo "1. Local Network Scan (Ping Sweep + Port Scan)"
echo "2. Scan Specific Host (Website IP or Domain)"
echo "3. Exit / Cancel"
read -p "Enter choice [1/2/3]: " choice
echo ""

# ─── HANDLE USER CHOICE ─────────────────────────────────────
if [[ "$choice" == "1" ]]; then
    subnet=$(ip -4 addr show | grep -oP '(?<=inet\s)(?!127)\d+\.\d+\.\d+')
    echo "[*] Scanning subnet: $subnet.0/24"
    tmpfile=$(mktemp)

    for i in {1..254}; do
        ip="$subnet.$i"
        (ping -c 1 -W 1 $ip &> /dev/null && echo "$ip" >> "$tmpfile") &
    done
    wait

    if [[ -s $tmpfile ]]; then
        echo "[+] Hosts up:"
        cat "$tmpfile"
        echo ""
        echo -e "$(tput setaf 3)⚠️  Press CTRL+C at any time to cancel the scan.$(tput sgr0)"
        echo "[*] Starting full nmap scans..."
        while read ip; do
            echo "🔎 Scanning $ip ..."
            nmap -sS -O --osscan-guess --osscan-limit --max-os-tries 1 -T4 -Pn -p- $ip | tee "scan_$ip.txt"
            echo ""
        done < "$tmpfile"
    else
        echo "[*] No Host was up. Contact [+] VON or THREAT [+]"
    fi
    rm -f "$tmpfile"

elif [[ "$choice" == "2" ]]; then
    read -p "Enter the target IP or domain: " target
    echo -e "$(tput setaf 3)⚠️  Press CTRL+C at any time to cancel the scan.$(tput sgr0)"
    echo "🔎 Scanning $target ..."
    nmap -sS -O --osscan-guess --osscan-limit --max-os-tries 1 -T4 -Pn -p- $target | tee "scan_${target//[^a-zA-Z0-9]/_}.txt"

elif [[ "$choice" == "3" ]]; then
    echo -e "$(tput bold)[*] Exiting VON.THREAT Recon Engine. Stay unseen. 🛡️$(tput sgr0)"
    exit 0

else
    echo -e "$(tput bold)[!] Invalid choice. Exiting.$(tput sgr0)"
    exit 1
fi

echo "[*] Scan complete."
