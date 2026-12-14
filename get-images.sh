#!/bin/bash
# Copies your original NYCDSA blog screenshots into this site and renames them.
# Run from inside the leximelvi.github.io folder:  bash get-images.sh
cd "$(dirname "$0")"
found=0; missing=0
grab() {  # grab <dest> <date> <time>
  f=$(find "$HOME/Desktop" "$HOME/Downloads" "$HOME/Documents" "$HOME/Pictures" -name "Screenshot $2 at $3*" -print -quit 2>/dev/null)
  if [ -n "$f" ]; then cp "$f" "$1" && echo "✓ $1" && found=$((found+1));
  else echo "✗ $1  (look for: Screenshot $2 at $3)"; missing=$((missing+1)); fi
}
mkdir -p images/social-media-campaign
grab images/social-media-campaign/01.png "2025-08-18" "2.21.17"
grab images/social-media-campaign/02.png "2025-08-18" "2.23.28"
grab images/social-media-campaign/03.png "2025-08-18" "2.30.40"
grab images/social-media-campaign/04.png "2025-08-18" "2.32.14"
grab images/social-media-campaign/05.png "2025-08-18" "2.35.31"
grab images/social-media-campaign/06.png "2025-08-18" "2.36.55"
grab images/social-media-campaign/07.png "2025-08-18" "2.40.02"
grab images/social-media-campaign/08.png "2025-08-18" "2.44.28"
mkdir -p images/ames-housing-ml
grab images/ames-housing-ml/01.png "2025-07-03" "1.05.23"
grab images/ames-housing-ml/02.png "2025-07-03" "1.04.17"
grab images/ames-housing-ml/03.png "2025-07-03" "1.04.04"
grab images/ames-housing-ml/04.png "2025-07-03" "1.11.09"
grab images/ames-housing-ml/05.png "2025-07-03" "2.09.57"
grab images/ames-housing-ml/06.png "2025-07-03" "2.16.08"
grab images/ames-housing-ml/07.png "2025-07-03" "2.16.17"
grab images/ames-housing-ml/08.png "2025-07-03" "2.30.42"
grab images/ames-housing-ml/09.png "2025-07-03" "2.31.13"
grab images/ames-housing-ml/10.png "2025-07-03" "2.31.57"
mkdir -p images/car-sales-shiny-app
grab images/car-sales-shiny-app/01.png "2025-04-18" "12.08.44"
grab images/car-sales-shiny-app/02.png "2025-04-18" "12.10.20"
grab images/car-sales-shiny-app/03.png "2025-04-18" "12.59.12"
grab images/car-sales-shiny-app/04.png "2025-04-18" "12.14.32"
grab images/car-sales-shiny-app/05.png "2025-04-18" "1.45.41"
grab images/car-sales-shiny-app/06.png "2025-04-18" "1.44.12"
grab images/car-sales-shiny-app/07.png "2025-04-18" "2.03.05"
grab images/car-sales-shiny-app/08.png "2025-04-18" "2.14.52"
grab images/car-sales-shiny-app/09.png "2025-04-18" "12.12.41"
grab images/car-sales-shiny-app/10.png "2025-04-18" "12.13.01"
mkdir -p images/soccer-injury-analysis
grab images/soccer-injury-analysis/01.png "2025-03-12" "7.46.37"
grab images/soccer-injury-analysis/02.png "2025-03-12" "7.48.12"
grab images/soccer-injury-analysis/03.png "2025-03-19" "6.21.32"
grab images/soccer-injury-analysis/04.png "2025-03-12" "7.49.07"
grab images/soccer-injury-analysis/05.png "2025-03-12" "7.50.57"
grab images/soccer-injury-analysis/06.png "2025-03-12" "7.49.38"
grab images/soccer-injury-analysis/07.png "2025-03-12" "8.34.29"
grab images/soccer-injury-analysis/08.png "2025-03-12" "8.34.52"

# Cover photos, downloaded from your original NYCDSA posts
curl -sfL -o images/social-media-campaign/cover.png "https://nycdatascience.com/blog/wp-content/uploads/2025/08/alexandra-melville/screenshot-2025-08-18-at-24912-pm-129690-sBNmpoWw.png" && echo '✓ cover social-media-campaign' || echo '✗ cover social-media-campaign'
# Shutterstock photo licensed through NYCDSA. Remove the # below only if you're cleared to reuse it:
# curl -sfL -o images/ames-housing-ml/cover.jpg "https://nycdatascience.com/blog/wp-content/uploads/2025/06/alexandra-melville/shutterstock-503698819-746735-taMjVlEV-scaled.jpg" || curl -sfL -o images/ames-housing-ml/cover.jpg "https://nycdatascience.com/blog/wp-content/uploads/2025/07/alexandra-melville/shutterstock-503698819-746735-taMjVlEV-scaled.jpg" && echo '✓ cover ames-housing-ml'
curl -sfL -o images/car-sales-shiny-app/cover.png "https://nycdatascience.com/blog/wp-content/uploads/2025/04/alexandra-melville/32070896-unknown-171960-Hqk3G8o3.png" && echo '✓ cover car-sales-shiny-app' || echo '✗ cover car-sales-shiny-app'
# Shutterstock photo licensed through NYCDSA. Remove the # below only if you're cleared to reuse it:
# curl -sfL -o images/soccer-injury-analysis/cover.jpg "https://nycdatascience.com/blog/wp-content/uploads/2025/03/alexandra-melville/shutterstock-2470279311-395332-okljKdXS-scaled.jpg" && echo '✓ cover soccer-injury-analysis'
echo; echo "Charts found: $found, missing: $missing."
