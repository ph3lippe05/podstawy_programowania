Aby sprawdzić różnice między plikami należy użyć polecenia diff:
diff -u lista.txt lista-pop.txt > poprawka.patch

Zaktualizowanie pierwszego pliku za pomocą pliku poprawka.patch mozna wykonać za pomocą polecenia:
patch lista.txt < poprawka.patch

Sprawdzenie sum kontrolnych można wykonać za pomocą polecenia md5sum:
md5sum lista.txt lista-pop.txt


Zapis z terminala:
filip@filip-ThinkPad-X13-Gen-1:~/dane/Projekty/podstawy_programowania/zadanie_4$ diff -u lista.txt lista-pop.txt > poprawka.patch
filip@filip-ThinkPad-X13-Gen-1:~/dane/Projekty/podstawy_programowania/zadanie_4$ md5sum lista.txt lista-pop.txt
06a64041ba3ca68164a105cf0ccecea5  lista.txt
58d760bc5db9f4898308ee76619fa0fe  lista-pop.txt
filip@filip-ThinkPad-X13-Gen-1:~/dane/Projekty/podstawy_programowania/zadanie_4$ patch lista.txt < poprawka.patch
patching file lista.txt
filip@filip-ThinkPad-X13-Gen-1:~/dane/Projekty/podstawy_programowania/zadanie_4$ md5sum lista.txt lista-pop.txt
58d760bc5db9f4898308ee76619fa0fe  lista.txt
58d760bc5db9f4898308ee76619fa0fe  lista-pop.txt
filip@filip-ThinkPad-X13-Gen-1:~/dane/Projekty/podstawy_programowania/zadanie_4$ 
