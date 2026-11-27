#!/bin/bash

echo "=============================="
echo "      SERVIS YOXLAMA"
echo "=============================="

read -p "Yoxlanilacaq servisin adini daxil edin: " servis

if systemctl is-active --quiet "$servis"; then
    echo "$servis servisi aktivdir."
else
    echo "$servis servisi aktiv deyil."
fi

echo "=============================="
echo "Yoxlama tamamlandi."
