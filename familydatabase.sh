#!/bin/bash
while true
do
	clear
	echo -e "what would you like to do?
	add an entry (a)
	search an entry (s)
	quit (q)
	enter your choice (a/s/q) --> \c"
	read ANSWER
	case $ANSWER in
		a|A ) echo -e "Name of the family member --> \c"
			read NAME
			echo -e "Family member's relation to you --> \c"
			read RELATION
			echo -e "Family member's phone number --> \c"
			read PHONE
			echo "$NAME\t$RELATION\t$PHONE" >> database
			;;
		s|S) echo "What word would you like to look for? --> \c"
			read WORD
			grep "$WORD" database
			sleep 4
			;;
		q|Q)    exit
			;;
		*) echo "enter either a or s"
			sleep 4
			;;
	esac
done
