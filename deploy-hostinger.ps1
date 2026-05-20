$ErrorActionPreference = "Stop"

$HostName = "82.198.229.42"
$Port = "65002"
$User = "u116474747"

$RemoteScript = @'
set -e

USER_HOME="$HOME"
DOMAIN_DIR="$USER_HOME/domains/sarksayar.com/public_html"
PLAIN_DIR="$USER_HOME/public_html"

if [ -d "$DOMAIN_DIR" ]; then
  SITE_DIR="$DOMAIN_DIR"
elif [ -d "$PLAIN_DIR" ]; then
  SITE_DIR="$PLAIN_DIR"
else
  echo "public_html bulunamadi."
  echo "Kontrol edilen yollar:"
  echo "$DOMAIN_DIR"
  echo "$PLAIN_DIR"
  exit 1
fi

ZIP_PATH=""
for candidate in \
  "$SITE_DIR/sark-sayar-hostinger.zip" \
  "$USER_HOME/sark-sayar-hostinger.zip" \
  "$USER_HOME/domains/sarksayar.com/sark-sayar-hostinger.zip"
do
  if [ -f "$candidate" ]; then
    ZIP_PATH="$candidate"
    break
  fi
done

if [ -z "$ZIP_PATH" ]; then
  ZIP_PATH="$(find "$USER_HOME" -maxdepth 5 -type f -name 'sark-sayar-hostinger.zip' 2>/dev/null | head -n 1 || true)"
fi

if [ -z "$ZIP_PATH" ] || [ ! -f "$ZIP_PATH" ]; then
  echo "sark-sayar-hostinger.zip sunucuda bulunamadi."
  echo "Zip'i public_html icine yukleyip tekrar calistirin."
  exit 1
fi

BACKUP_DIR="$SITE_DIR/_backup_before_codex_$(date +%Y%m%d_%H%M%S)"
mkdir -p "$BACKUP_DIR"

for item in index.html manifest.json sw.js assets logo.png hedef-fav.png fav-selam.png; do
  if [ -e "$SITE_DIR/$item" ]; then
    mv "$SITE_DIR/$item" "$BACKUP_DIR/"
  fi
done

unzip -o "$ZIP_PATH" -d "$SITE_DIR"

echo ""
echo "Deploy tamamlandi."
echo "Site klasoru: $SITE_DIR"
echo "Kullanilan zip: $ZIP_PATH"
echo "Yedek klasoru: $BACKUP_DIR"
echo ""
find "$SITE_DIR" -maxdepth 3 -type f \
  \( -name 'index.html' -o -name 'manifest.json' -o -name 'sw.js' -o -name 'styles.css' -o -name 'app.js' -o -name '*.png' \) \
  | sort
'@

Write-Host "Hostinger deploy basliyor..."
Write-Host "SSH sifrenizi bu pencerede yazin. Yazarken karakter gorunmemesi normaldir."
Write-Host ""

$RemoteScript | ssh -p $Port -o StrictHostKeyChecking=accept-new "$User@$HostName" "bash -s"

Write-Host ""
Write-Host "Islem bitti. Bu pencereyi kapatabilirsiniz."
Read-Host "Kapatmak icin Enter"
