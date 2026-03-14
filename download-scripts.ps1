$base = 'https://errormakesclever.github.io/Nostra-Ecommerce-Js'
$files = @('collections.js','contact.js')

foreach ($f in $files) {
    Invoke-WebRequest -Uri "$base/$f" -OutFile $f -UseBasicParsing
}
