#!/bin/bash
while true
do
	clear
	echo -e "What would you like to do?
	add an entry (a)
	search an entry (s)
	quit (q)
	Enter your choice (a/s/q)-->\c"
	read ANSWER
	case $ANSWER in
		a|A ) echo -e "Name of the family member --> \c"
			read NAME
			echo "$NAME" >> database
			;;
		s|S ) echo "What word would you like to look for? --> \c"
			read WORD
			grep "$WORD" database
			sleep 4
			;;
		q|Q) exit
			;;
		*) echo "You must enter either the letter a or s or q."
			sleep 4
			;;
		esac
done

