#!/bin/bash
for i in {1..10}; do
#	sleep 1
	curl localhost:83 
done > result.txt

grep "Hello 1" result.txt | wc -l
grep "Hello 2" result.txt | wc -l
