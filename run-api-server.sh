#!/bin/bash

IPAPI="0.0.0.0"
PORTAPI="9191"

#cd php/
#php -S ${IPAPI}:${PORTAPI} 

#codigo nuevo para que se vean las imagenes:
echo "Arrancando servidor en http://${IPAPI}:${PORTAPI}"
php -S ${IPAPI}:${PORTAPI} -t .

exit 0
