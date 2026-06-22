#!/bin/bash
read n
if [ $((n%2)) -eq 0 ]; then echo "chan"; else echo "le"; fi
if [ $n -gt 0 ]; then echo "duong"; elif [ $n -lt 0 ]; then echo "am"; else echo "0"; fi
