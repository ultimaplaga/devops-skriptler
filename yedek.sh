#!/bin/bash

echo "=============================="
echo "    YEDEKLEME SISTEMI"
echo "=============================="

read -p "Yedeklenecek fayl ve ya qovlugun yolunu daxil edin: " source_path

if [ ! -e "$source_path" ]; then
    echo "XETA: Gosterilen fayl ve ya qovluq movcud deyil."
    exit 1
fi

backup_name="yedek_$(date +%Y%m%d_%H%M%S).tar.gz"

tar -czf "/tmp/$backup_name" -C "$(dirname "$source_path")" "$(basename "$source_path")"

if [ $? -eq 0 ]; then
    echo "Yedekleme ugurla tamamlandi!"
    echo "Yedek fayli: /tmp/$backup_name"
else
    echo "Yedekleme zamani xeta bas verdi."
    exit 1
fi

echo "=============================="
