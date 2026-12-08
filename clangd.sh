#!/bin/bash

## This installs the clangd.

### Download clangd.zip from github releases:
wget https://github.com/clangd/clangd/releases/download/22.1.6/clangd-linux-22.1.6.zip


### Unzip the zip file into your home directory (creates ~/clangd_22.1.6):
unzip -o clangd-linux-22.1.6.zip -d "$HOME"
