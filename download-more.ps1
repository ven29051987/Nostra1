$base = 'https://errormakesclever.github.io/Nostra-Ecommerce-Js'
$pages = @('collections.html','contactus.html')
foreach ($p in $pages) {
    Invoke-WebRequest -Uri "$base/$p" -OutFile $p -UseBasicParsing
}

# Download missing icon referenced by JS
Invoke-WebRequest -Uri "$base/img/icons/redheart.png" -OutFile "img/icons/redheart.png" -UseBasicParsing
