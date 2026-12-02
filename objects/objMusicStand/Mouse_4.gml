
if (objItems.hasMusicSheet) {
	audio_play_sound(audiopaper, 1, false);
	audio_play_sound(latchmoving, 1, false);
    sprite_index = sprmusicstandDone;
    hintText = "You hear a click in the distance..";
    objItems.hasMusicSheet = false;
    doneSheet = true;
} else if (!doneSheet)  {
    sprite_index = sprmusicstandNone;
    hintText = "It feels like something is missing here...";
}

hintTimer = 180;