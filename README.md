# F-26 Sala

App para técnicos de sonido: mide la reverberación de la sala, calcula cuántas cajas de line array hacen falta y muestra cuánto mejora la sala con cada cambio.

Por Pedro Maldonado, técnico de sonido.

## Qué hace

- **Medir:** barrido por el PA con micrófono de medición (dbx RTA-M + Behringer UMC202HD) o con un golpe (aplauso o globo). Saca el RT60 por banda (125 Hz a 4 kHz), el C50 (claridad de la voz) y el C80 (claridad de la música). Mide varios puntos del salón y saca el promedio.
- **Sala:** volumen, RT60 meta según el uso, distancia crítica, frecuencia de Schroeder y modos de la sala.
- **Line array:** hasta qué frecuencia controla tu array y cuántas cajas faltan, dibujado a escala con la onda.
- **Mejora:** público, cortinas, paneles y alfombra: cuánto baja la reverberación en cada banda y cuánto falta para la meta.
- **Informe:** un resumen listo para mandarle al cliente por WhatsApp.

## Cómo medir con el barrido

1. dbx RTA-M a la entrada 1 de la UMC con phantom (+48 V). Salidas de la UMC al PA. La UMC conectada al teléfono por USB-C.
2. Abre la app en Chrome y permite el micrófono.
3. Pon el micrófono donde va el público, a la altura de la oreja.
4. Empieza con el nivel del barrido en −12 dBFS y el PA bajo; sube hasta que el barrido suene claro sin saturar la UMC.
5. Mide de 3 a 5 puntos. Copia el informe.

## Instalar en el teléfono

Abre el enlace de GitHub Pages en Chrome → menú ⋮ → **Agregar a la pantalla principal**. Abre como app y funciona sin internet después de la primera vez.

## Notas

- Los cálculos de tratamiento usan Sabine con coeficientes típicos: sirven para decidir, no para certificar. Después del cambio, vuelve a medir.
- El micrófono necesita HTTPS (GitHub Pages) o `localhost` (Termux).
