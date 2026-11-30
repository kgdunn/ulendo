#!/bin/bash
# Deploys to the Hetzner server that hosts learnche.org. The name learnche.org
# cannot be used as the SSH host: Cloudflare proxies it and does not pass SSH.
DEST=deploy@178.104.167.195:/home/deploy/learnche/site/ulendo/

rsync -avvz  _build/html/*    	"$DEST"
rsync -avvz  Ulendo.pdf	        "$DEST"
