#!/bin/bash
# Katalogi, grupy i konta FTP. Uruchom: sudo bash ftp-setup.sh
# (najpierw skopiuj vsftpd.conf i vsftpd.user_list, patrz README.txt)

# katalog anonimowy
mkdir -p /srv/ftp/public
chown -R nobody:nogroup /srv/ftp
chmod -R 755 /srv/ftp

# fałszywa powłoka (konto tylko do FTP)
grep -q '/usr/sbin/noshell' /etc/shells || echo '/usr/sbin/noshell' >> /etc/shells

# grupy
addgroup nauczyciele
addgroup nauczyciele_polski
addgroup nauczyciele_info

# konta (hasła ustaw ręcznie: passwd nauczyciel001 / 002)
useradd -d /srv/ftp/nauczyciele -s /usr/sbin/noshell nauczyciel001
useradd -d /srv/ftp/nauczyciele -s /usr/sbin/noshell nauczyciel002

# foldery
mkdir -p /srv/ftp/nauczyciele/{polski,info,wspolne}
chmod 770 /srv/ftp/nauczyciele/{polski,info,wspolne}
chown :nauczyciele_polski /srv/ftp/nauczyciele/polski
chown :nauczyciele_info   /srv/ftp/nauczyciele/info
chown :nauczyciele        /srv/ftp/nauczyciele/wspolne

# członkostwo (-a = dopisz)
usermod -aG nauczyciele,nauczyciele_polski nauczyciel001
usermod -aG nauczyciele,nauczyciele_info   nauczyciel002

systemctl restart vsftpd
echo "Teraz: sudo passwd nauczyciel001 ; sudo passwd nauczyciel002"
