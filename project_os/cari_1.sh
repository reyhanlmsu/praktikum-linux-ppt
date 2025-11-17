#!/bin/bash

echo "=== PENCARIAN FILE DI LINUX ==="
echo "1. Cari berdasarkan NAMA"
echo "2. Cari berdasarkan UKURAN"
echo "3. Cari berdasarkan KONTEN"
read -p "Pilih (1/2/3): " opt

# Default direktori pencarian (seluruh sistem atau home)
dir="${1:-/home/rey/reyhan/project_os}"
case $opt in
  1)
    read -p "Masukkan nama file : " name
    echo "Hasil pencarian:"
    find "$dir" -type f -iname "*$name*"
    ;;
  2)
    read -p "Masukkan ukuran file (contoh: +10M, -500k, +1G): " size
    echo "Hasil pencarian:"
    find "$dir" -type f -size "$size"
    ;;
  3)
    read -p "Masukkan kata yang dicari dalam isi file: " keyword
    echo "Hasil pencarian:"
    grep -RIl "$keyword" "$dir"
    ;;
  *)
    echo "Pilihan tidak valid."
    ;;
esac
