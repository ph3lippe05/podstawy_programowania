# Zadanie 5

Do wykonania zadania 5 użyliśmy git-a oraz komend takich jak:
Zad 1:
```
 sed '1d' steps-2sql.csv | awk -F';' '{print "INSERT INTO stepsData (time, intensity, steps) VALUES (" $1 ", " $2 ", " $3 ");"}' > csv-to-sql.sql
 ```


1.  sed '1d' - usuwa pierwszy wiersz

2.  awk -F ';' - rozdzielmy dane średnikami

3.  print - tworzymy treści zapytania sql

4.  '>' - zapisujemy pliki do nowego pliku

Zad 2:
```
echo "dateTime;steps;synced" > sql-to-csv.csv && sed -n 's/.*VALUES (\(.*\));/\1/p' steps-2csv.sql | awk -F', ' '{print substr($1, 1, length($1)-3) ";" $2 ";" $3}' >> sql-to-csv.csv
```
1. echo "dateTime;steps;synced" > sql-to-csv.csv - tworzymy plik i dodajemy nagłówek 
2.  sed -n 's/.*VALUES (\(.*\));/\1/p' - wybieramy tylko to co znajduje się w nawiasach
3.  awk -F ', ' - rozpoznaje przecinek i spację jako separator 
4.  substr($1, 1, length($1)-3) - odcinamy 3 ostatnie 0 i zamieniamy wartości z milisekund na sekundy 
5.  '>>'sql-to-cvs.csv - zapisujemy dane w pliku 


