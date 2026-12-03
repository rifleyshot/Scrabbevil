if (objItems.hasDeskkey) {
	for (var i = 0; i < array_length(reward); i++) {
        objInventory.addLetter(reward[i]);
    }
	audio_play_sound(drawerunlock, 1, false);
    sprite_index = sprdraweropen;
    hintText = "Scrabble tiles fell into your pocket. A book appears in your ITEMS.";
    objItems.hasDeskkey = false;
	objItems.hasBook = true;
    doneKey = true;
} else if (!doneKey)  {
    sprite_index = sprdrawer;
    hintText = "The drawer doesn't budge. You need a key.";
}

hintTimer = 180;