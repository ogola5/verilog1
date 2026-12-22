#!/usr/bin/env bash
set -e
cd "$(dirname "$0")/$1"
iverilog -g2012 -Wall -o sim *.v
vvp sim
