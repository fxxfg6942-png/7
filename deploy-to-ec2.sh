#!/bin/bash
# Uploads the app to EC2 from a Mac. Run from the project root:
#   bash docs/deploy/deploy-to-ec2.sh ~/.ssh/query-suggestion-key.pem 13.250.10.20
set -e
KEY=$1
SERVER=ubuntu@$2

dotnet publish QuerySuggestion.Api -c Release -o publish
ssh -i "$KEY" $SERVER 'rm -rf ~/qs-publish'
scp -i "$KEY" -r publish $SERVER:~/qs-publish
ssh -i "$KEY" $SERVER 'sudo systemctl stop query-suggestion; sudo rm -rf /var/www/query-suggestion/* && sudo cp -r ~/qs-publish/. /var/www/query-suggestion/ && sudo chown -R www-data:www-data /var/www/query-suggestion && sudo systemctl start query-suggestion'
echo "Done. Open http://$2"
