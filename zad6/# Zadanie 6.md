## Zadanie 6

do wykonania zadania 6 użyliśmy konsoli git bash oraz języka awk

Do zduplikowania linii i dodania komentarzy użyliśmy polecenia:

`awk '{if ($0 ~ /:/ && $0 !~ /\/\//) {match($0, /^[ \t]*/); indent = substr($0, RSTART, RLENGTH); sub(/^[ \t]*/, ""); print indent "// " $0; print indent $0} else {print $0}}' en-7.2.json5 > pl-7.2.json5`

1. awk - narzędzie do przetwarzania tekstu linia po linii
2. if ($0 ~ /:/ && $0 !~ /\/\//) - sprawdza czy linia zawiera dwukropek (klucz-wartość) i czy nie jest już komentarzem
3. match($0, /^[ \t]*/) - szuka spacji lub tabulacji na początku linii, aby zachować poprawne wcięcia
4. print indent "// " $0 - wypisuje nową linię z dodanym komentarzem `//` na początku
5. print indent $0 - wypisuje oryginalną linię pod spodem
6. else {print $0} - przepisuje klamry i resztę struktury pliku bez zmian
7. \> - zapisuje cały wynik do nowego pliku pl-7.2.json5

Do wyciągnięcia tylko nowych linii (różnic między wersjami) użyliśmy polecenia:

`awk -v stary="en-7.2.json5" 'BEGIN {while ((getline < stary) > 0) {if ($0 ~ /:/) {match($0, /"[^"]+"/); stare[substr($0, RSTART, RLENGTH)] = 1}} close(stary)} {if ($0 ~ /:/) {match($0, /"[^"]+"/); k = substr($0, RSTART, RLENGTH); if (!(k in stare)) {print $0}}}' en-7.4.json5 > pl-7.4.json5`

1. -v stary="en-7.2.json5" - przekazuje ścieżkę do starszej wersji pliku jako zmienną do programu
2. BEGIN {while...} - przed uruchomieniem skryptu wczytuje stary plik i zapisuje wszystkie jego klucze do pamięci
3. match($0, /"[^"]+"/) - znajduje i wycina samą nazwę klucza (np. "form.cancel")
4. stare[...] = 1 - zapamiętuje dany klucz w tablicy, żeby móc go później porównać
5. if (!(k in stare)) - sprawdza czy klucz z nowego pliku en-7.4.json5 istniał w starej wersji
6. print $0 - jeśli klucza nie było w starym pliku, wypisuje całą nową linię do pliku wynikowego pl-7.4.json5