#!/bin/bash

read -p "Port Checker: " port

if [ "$port" -eq 22 ]; then
    echo "SSH"

elif [ "$port" -eq 80 ]; then
    echo "HTTP"

elif [ "$port" -eq 443 ]; then
    echo "HTTPS"

else
    echo "Unknown Port"
fi    
