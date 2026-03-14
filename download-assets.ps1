$base = 'https://errormakesclever.github.io/Nostra-Ecommerce-Js'
$files = @(
  'style.css',
  'script.js',
  'img/others/slider-one.jpg',
  'img/others/offer.jpg',
  'img/icons/behance.png',
  'img/icons/adidas.png',
  'img/icons/simple.png',
  'img/icons/leaves.png',
  'img/icons/twitch.png',
  'img/icons/blackheart.png',
  'img/products/f1.jpg',
  'img/products/f7.jpg',
  'img/products/n1.jpg',
  'img/products/n7.jpg',
  'img/products/n8.jpg',
  'img/products/n3.jpg',
  'img/products/n4.jpg'
)

foreach ($f in $files) {
    $out = Split-Path $f -Parent
    if ($out -ne '') { New-Item -ItemType Directory -Path $out -Force | Out-Null }
    Invoke-WebRequest -Uri "$base/$f" -OutFile $f -UseBasicParsing
}
