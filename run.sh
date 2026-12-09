#!/bin/bash
# Praktikum Locus dan Tempus: jalankan di folder yang sama dengan access.log dan header.txt

echo "=== LANGKAH 1: saring log IP mencurigakan"
grep 198.51.100.23 access.log | awk '{print $4, $5, $6, $7}'

echo; echo "=== LANGKAH 2: log pelaku (WIB)"
grep 198.51.100.23 access.log | awk '{print $4}' | tr -d '[' | sed 's#/# #g; s#:# #' \
  | while read -r t; do TZ=Asia/Jakarta date -d "$t UTC" '+%F %T %Z'; done

echo; echo "=== LANGKAH 2: email, foto, forum (WIB)"
for t in 'Mon, 30 Nov 2026 16:14:58 +0200' 'Mon, 30 Nov 2026 16:15:01 +0200' \
         'Mon, 30 Nov 2026 14:15:06 +0000' 'Mon, 30 Nov 2026 21:15:09 +0700' \
         '2026-12-02 00:20:31 +0700' '2026-12-02 01:35 +0800'; do
  printf '%-36s -> ' "$t"; TZ=Asia/Jakarta date -d "$t" '+%F %T %Z'
done

echo; echo "=== LANGKAH 3: IP hop pertama email vs log"
grep -n '^Received' header.txt | tail -1
grep -c 198.51.100.23 access.log

echo; echo "=== LANGKAH 4: GPS desimal"
python3 -c "print(round(-(7+47/60+49.2/3600),4), round(110+22/60+8.4/3600,4))"

echo; echo "=== LANGKAH 5: selisih waktu"
python3 -c "
from datetime import datetime as D
p=D.fromisoformat
print('email->login :', p('2026-12-02T00:05:48+07:00')-p('2026-11-30T21:15:01+07:00'))
print('ekspor->foto :', p('2026-12-02T00:20:31+07:00')-p('2026-12-02T00:12:40+07:00'))
print('foto->forum  :', p('2026-12-02T00:35:00+07:00')-p('2026-12-02T00:20:31+07:00'))"

echo; echo "=== BONUS: koreksi jam server -3 menit"
grep 198.51.100.23 access.log | awk '{print $4}' | tr -d '[' | sed 's#/# #g; s#:# #' \
  | while read -r t; do TZ=Asia/Jakarta date -d "$t UTC - 3 minutes" '+%F %T %Z'; done
