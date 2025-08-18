#!/bin/bash
echo "Deploying to staging server..."
scp -r ./dist user@staging-server:/var/www/myapp
ssh user@staging-server "pm2 restart myapp"