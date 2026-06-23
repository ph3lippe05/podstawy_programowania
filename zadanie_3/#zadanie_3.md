#Zadanie_3
Zadanie 3 wykonaliśmy na dwa różne sposoby. Pierwszy za pomocą skryptu w języku python oraz drugi poprzez polecenie w języku skryptowym AWK w konsoli.

Polecenie AWK:
awk 'BEGIN { print "x\ty\tz" } { sub(/\r$/, ""); printf "%s%s", $0, (NR%3 ? "\t" : "\n") } END { if (NR%3) print "" }' dane.txt > wynik.txt

Skrypt python:
skrypt.py