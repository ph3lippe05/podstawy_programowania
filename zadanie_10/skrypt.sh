
img_path="../../zadanie_7/zdjecia-obrobka"

output_file="/mnt/dane/Projekty/podstawy_programowania/zadanie_10/galeria/index.html"

for i in /mnt/dane/Projekty/podstawy_programowania/zadanie_7/zdjecia-obrobka/*.jpg; do
    filename=$(basename "$i")
    
    cat <<EOF >> "$output_file"
<div class="responsive">
    <div class="gallery">
        <a target="_blank" href="$img_path/$filename">
            <img src="$img_path/$filename">
        </a>
        <div class="desc">
        </div>
    </div>
</div>
EOF
done
