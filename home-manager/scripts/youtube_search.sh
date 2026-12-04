#!/usr/bin/env bash

if [ $# -lt 1 ]; then 
	echo 'Ошибка! Введите запрос'
	exit 1
fi

query="$*"
query_escaped="${query// /+}"

firefox "https://www.youtube.com/results?search_query=${query_escaped}"
