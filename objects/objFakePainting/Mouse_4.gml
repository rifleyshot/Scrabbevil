 
if (broken) {
    brokenReady = true;
    global.paintingReady = true;
    exit;
}

if (objItems.hasCrowbar) {
    hintText = "The painting breaks away...";
    broken = true;
	global.paintingBroken = true;
	audio_play_sound(halflifeCrowbar,1,false);
} else {
    hintText = "The crack in the painting seems suspicious...";
}
hintTimer = 180;