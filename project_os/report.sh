#!/bin/bash

(
echo "=== Laporan File System ==="
echo ""
echo "Jumlah file per folder:"
ls documents/ | wc -l | xargs echo "documents:" 
ls images/    | wc -l | xargs echo "images:" 
ls archives/  | wc -l | xargs echo "archives:"
ls logs/      | wc -l | xargs echo "logs:"
echo ""
echo "Ukuran folder:"
du -sh documents images archives logs
) > report.txt
