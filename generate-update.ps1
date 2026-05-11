

    $artists = @(
    "Hindia"
    "Bruno Mars"
    "SZA"
)
    echo $artists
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

foreach($artist in $artists) {
    ni -type directory $artist
}

foreach($eachSong in $songs) {
    foreach($song in $eachSong) {
        ni -type file "$song.MP3"
    }
}

$currentArray = 0
foreach($eachSong in $songs) { 
    foreach($song in $eachSong) {
        $moveFile = "$song.MP3"
        $newFile = "$($artists[$currentArray])"
        mv $moveFile -Destination $newFile
    }
    $currentArray += 1
}
