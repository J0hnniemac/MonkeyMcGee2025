#!/bin/bash
rm ./MonkeyMcGee.sna
clear
wine sjasmplus.exe Main.asm
./NexC  mmNex.txt MonkeyMcGee.nex
mono ../../CSpect/CSpect.exe -w4 -brk -zxnext MonkeyMcGee.nex
