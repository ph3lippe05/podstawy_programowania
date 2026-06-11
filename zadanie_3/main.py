import os, sys

if os.path.exists("dane.txt"):
    print("Plik z danymi istnieje")
else:
    print("Plik z danymi nie istnieje")
    sys.exit("Błąd")

i = 0

with open("dane.txt","r") as plik, open("wyjscie.txt", "w") as wyjscie:
    print("x\ty\tz", file=wyjscie)
    for line in plik:
        i += 1
        if i % 3 == 0:
            print(line.rstrip("\n"), "\n", end="", file=wyjscie)
        else:
            print(line.rstrip("\n"), "\t", end="", file=wyjscie)

    print("Pomyslnie zapisano dane do pliku wyjscie.txt")