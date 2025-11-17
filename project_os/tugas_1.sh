#!/bin/bash

#pindahkan txt ke documents
find . -maxdepth 1 -type f -name "*.txt" -exec mv {} documents/ \;

#pindahkan jpg ke images
find . -maxdepth 1 -type f -name "*.jpg" -exec mv {} images/ \;

#pindahkan zip ke archives
find . -maxdepth 1 -type f -name "*.zip" -exec mv {} archives/ \;

#pindahkan log ke logs
find . -maxdepth 1 -type f -name "*.log" -exec mv {} logs/ \;
