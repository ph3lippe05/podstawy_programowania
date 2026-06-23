# Zadanie 7
do wykonania zadania 7 użyliśmy konsoli git bash oraz narzędzia ImageMagick

Do przeskalowania oraz zmiany formatu użyliśmy polecenia:

```magick mogrify -format jpg -resize x720 -density 96 -units PixelsPerInch *```

1. mogrify - tryb edycji wielu plików jednocześnie 

2. -format - zmiana plikow na .jpg

3. -resize x720 - ustawia wysokosc na 720px

4. -density 96 ustawia dpi na 96

5. -units PixelsPerInch - ustawia gęstość zapisu na 96 DPI 

6. \* - dla wszystkich plikow w folderze 

Do spakowania folderu w archiwum zip wykorzystalismy polecenie tar 

```tar -a -c -f gotowe_zdjecia.zip *.jpg```

1. -a rozpoznanie automatycznie formatu na podstawie rozszerzenia 

2. -c utowrzenie nowego archiwum 

3. -f określenie nazwy pliku