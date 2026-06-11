# Zadanie 9
Do wykonania zadania wykorzystaliśmy git basha. Celem zadania bylo uporządokowanie arichiwów do poszczególnych folderów. Do wykonania zadania uzyliśmy polecenia:

```for plik in 20*.*; do [ -f "$plik" ] && rok="${plik:0:4}" && miesiac="${plik:5:2}" && mkdir -p "$rok/$miesiac" && mv "$plik" "$rok/$miesiac/"; done ```

1. for pliki in 20*.*; - pętla ktra przechodi przez wszystkie pliki w folderze.

2. [ -f "$plik" ] - sprawdza czy wybrany obiekt to plik a nie folder.

3. rok="${plik:0:4} - wycina 4 pierwsze znaki z nazwy pliku i zapisuje je do zmiennej rok.

4. miesiac="${plik:5:2} - ignoruje 5 pierwszych znakow i zapisuje 2 nastepne do zmienne miesiac.

5. mkdir -p "$rok/$miesiac - tworzy odpowiednie foldery rok a w nim podfolder miesiac. -p sprawia ze tworzy sie wszystko na raz i nie zglasza bledu jesli taki katalog juz istanieje.

6. mv "$plik" "$rok/$miesiac/" - przenosi aktualnie przetwarzany plik do wlaściwego folderu z rokiem i miesiacem.