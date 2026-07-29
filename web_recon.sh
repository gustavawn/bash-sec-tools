#!/bin/bash
trap exit SIGINT # Prevents infinite loops

if [ "$1" == "" ] # Usage example
then
	echo "WEB RECON"
	echo "USAGE: $0 WORDLIST DOMAIN"
	echo "Ex: $0 wordlist.txt example.com"
else
	for word in $(cat $1); 
	do
		resp=$(curl -s -o /dev/null -w "%{http_code}" $2/$word/)
		if [ $resp == "200" ]
		then
			echo "Directory found: http://$2/$word/"
		fi
	done
fi
