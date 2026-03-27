#!/bin/sh
cat <<EOF > /usr/share/nginx/html/config.js
window.QUOTA_CONFIG = {
  sheetId: "${SHEET_ID}",
  oauthClientId: "${OAUTH_CLIENT_ID}",
  apiKey: "${API_KEY}"
};
EOF
nginx -g "daemon off;"