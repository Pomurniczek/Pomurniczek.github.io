GOTOWE CONFIGI - Ubuntu Server 24.04
Sieć: serwer 192.168.10.10 (LAN), domena egzamin.local, klient .100

KOLEJNOŚĆ: netplan -> dhcp -> nat -> dns -> ftp

0. NETPLAN (serwer)
   sudo cp netplan/00-server.yaml /etc/netplan/ && sudo chmod 600 /etc/netplan/00-server.yaml
   (usuń/wyłącz domyślny /etc/netplan/50-cloud-init.yaml, wpisz swoje MAC-i)
   sudo netplan apply
   Klient: netplan/01-klient-dhcp.yaml LUB 01-klient-static.yaml

1. DHCP   sudo apt install isc-dhcp-server
   sudo cp dhcp/isc-dhcp-server /etc/default/isc-dhcp-server
   sudo cp /etc/dhcp/dhcpd.conf /etc/dhcp/dhcpd.conf.old
   sudo cp dhcp/dhcpd.conf /etc/dhcp/dhcpd.conf
   sudo systemctl restart isc-dhcp-server

2. NAT    sudo bash nat/nat.sh   (ustaw WAN= w skrypcie)

3. DNS    sudo apt install bind9 bind9-utils bind9-dnsutils
   cat dns/hosts.fragment | sudo tee -a /etc/hosts
   sudo cp dns/named.conf.options dns/named.conf.local /etc/bind/
   sudo cp dns/forward.egzamin.local.db dns/reverse.egzamin.local.db /etc/bind/
   sudo named-checkconf
   sudo named-checkzone egzamin.local /etc/bind/forward.egzamin.local.db
   sudo named-checkzone 10.168.192.in-addr.arpa /etc/bind/reverse.egzamin.local.db
   sudo systemctl restart named
   (opcjonalnie resolv.conf: sudo rm /etc/resolv.conf; sudo cp dns/resolv.conf /etc/resolv.conf; sudo chattr +i /etc/resolv.conf)

4. FTP    sudo apt install vsftpd
   sudo cp /etc/vsftpd.conf ~/vsftpd.conf-kopia
   sudo cp ftp/vsftpd.conf /etc/vsftpd.conf
   sudo cp ftp/vsftpd.user_list /etc/vsftpd.user_list
   sudo bash ftp/ftp-setup.sh
   sudo passwd nauczyciel001 ; sudo passwd nauczyciel002

DO ZMIANY u siebie: MAC-i (netplan, dhcpd.conf), nazwa karty klienta,
zakres/adresy jeśli inna sieć. Serial w plikach .db zwiększaj po edycji.
