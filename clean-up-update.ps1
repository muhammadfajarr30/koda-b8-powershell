$artists = @(
    "Hindia"
    "Bruno Mars"
    "SZA"
)
$songs = @(@(),@(),@())

$songs[0] = @(    
    $artists[0]+" - everythin u are"
    $artists[0]+" - evakuasi"
    $artists[0]+" - rumah ke rumah"
    $artists[0]+" - kita ke sana"
    $artists[0]+" - cincin"
)

$songs[1] = @(
    $artists[1]+" - Risk It All"
    $artists[1]+" - Treasure"
    $artists[1]+" - Count On Me"
    $artists[1]+" - Grenade"
    $artists[1]+" - Talking To The Moon"
    $artists[1]+" - The Lazy Song"
)

$songs[2] = @(
    $artists[2]+" - Kill Bill"
    $artists[2]+" - Snooze"
    $artists[2]+" - Nobody Gets Me"
    $artists[2]+" - All The Stars"
    $artists[2]+" - Saturn"
)

for($i = 0; $i -lt $artists.Length; $i++) {
for($j = 0; $j -lt $songs[$i].Length; $j++  ) {
    $hapusFile = $artists[$i]+"\"+$songs[$i][$j] + ".mp3"
    rm $hapusFile
} 
    rm $artists[$i]
    } 