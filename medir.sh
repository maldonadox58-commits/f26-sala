#!/data/data/com.termux/files/usr/bin/bash
# F-26 Sala · medir desde Termux sin pasar por Chrome
# Uso: bash medir.sh barrido|ruido [nombre]
# Deja Termux en pantalla mientras mide: Android silencia el micrófono de las apps en segundo plano.
tipo=${1:-barrido}; nom=${2:-punto}
case "$tipo" in
  barrido) sen="f26-barrido.wav" ;;
  ruido)   sen="f26-ruido-rosa.wav" ;;
  *) echo "Usa: bash medir.sh barrido|ruido [nombre]"; exit 1 ;;
esac
dir=~/storage/downloads
src="$dir/$sen"
if [ ! -f "$src" ]; then
  echo "Bajando la señal de prueba…"
  curl -sL -o "$src" "https://maldonadox58-commits.github.io/f26-sala/senales/$sen" || { echo "No pude bajar $sen"; exit 1; }
fi
out="$dir/f26-$nom-$tipo-$(date +%H%M%S).m4a"
termux-microphone-record -f "$out" -l 15 -e aac -b 256000 -r 48000 -c 1 >/dev/null
sleep 1
echo "Midiendo ($tipo)… silencio en el salón. No cambies de app."
termux-media-player play "$src" >/dev/null
for i in $(seq 14 -1 1); do printf "\r%2d s " "$i"; sleep 1; done
termux-microphone-record -q >/dev/null 2>&1
termux-media-player stop >/dev/null 2>&1
echo
echo "Listo: $out"
echo "En F-26 Sala elige el modo «$( [ $tipo = barrido ] && echo Barrido || echo 'Ruido rosa' )» y súbelo."
