# gamatzem.net

Portada de gamatzem.net: una peça generativa que és l'autoretrat de la
màquina que la serveix — el Gamatzem, un Mac mini amb Ubuntu Server.

## La peça (index.html)

- Un sol fitxer HTML, canvas 2D, zero dependències.
- Determinista per dia: la llavor és la data. Cada dia, una constel·lació.
- La xarxa creix amb l'hora del dia (26 nodes a mitjanit, ~110 al vespre).
- Llegeix `estat.json` (signes vitals reals) cada 5 minuts:
  - càrrega → freqüència dels polsos
  - temperatura de CPU → ritme de la respiració de les arestes
  - les lectures apareixen a les etiquetes radials: noms i valors,
    només valors si no hi caben, o res si no hi ha dades.

## Signes vitals (estat_gamatzem.sh)

Cron cada 5 minuts a `/srv/web/estat.json` (exclòs del repo):
càrrega, temperatures (pch_cannonlake, x86_pkg_temp, nvme), mida de
les biblioteques d'àudio i vídeo, dies de servei i trànsit de xarxa.

## Infraestructura

- nginx en Docker servint `/srv/web` al port 8088.
- Exposat amb Cloudflare Tunnel (`gamatzem.net` → http://localhost:8088).
- El directori servit és aquest repositori.
