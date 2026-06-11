zdjecia="../../zadanie_7/zdjecia-obrobka"
galeria="/mnt/dane/Projekty/podstawy_programowania/zadanie_10/galeria/index.html"

for i in /mnt/dane/Projekty/podstawy_programowania/zadanie_7/zdjecia-obrobka/*.jpg; do
    plik=$(basename "$i")
    
    cat <<EOF >> "$galeria"
<div class="responsive">
    <div class="gallery">
        <a target="_blank" href="$zdjecia/$plik">
            <img src="$zdjecia/$plik">
        </a>
        <div class="desc">
        </div>
    </div>
</div>
EOF
done
