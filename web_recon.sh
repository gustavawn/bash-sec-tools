#!/bin/bash
trap exit SIGINT # Prevents infinite loops

if [ "$1" == "" ] # Usage example
then
	echo "WEB RECON"
	echo "USAGE: $0 WORDLIST DOMAIN"
	echo "Ex: $0 wordlist.txt example.com"
else
	for word in $(cat "$1");
	do
		resp=$(curl -s -H "User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36" -o /dev/null -w "%{http_code}" "http://$2/$word/")
		if [ "$resp" == "200" ]
		then
			echo "Directory found: http://$2/$word/"
		fi
	done
fi
