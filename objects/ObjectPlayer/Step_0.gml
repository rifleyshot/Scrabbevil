target = noone;
var tile = instance_nearest(x, y, objScrabble);
var _hor = (keyboard_check(vk_right) or keyboard_check(ord("D"))) - (keyboard_check(vk_left) or keyboard_check(ord("A")));
var _ver = (keyboard_check(vk_down)  or keyboard_check(ord("S"))) - (keyboard_check(vk_up)   or keyboard_check(ord("W")));

// if you cant move, stop playing sound of footsteps. this is to make sure people cant hear it accidentally when looking at a wall
if (!canMove) {
	audio_stop_sound(footsteps);
	exit; 
}

if (_hor != 0 || _ver != 0) {
    var _dir = point_direction(0, 0, _hor, _ver);
    var _xspd = lengthdir_x(player_speed, _dir);
    var _yspd = lengthdir_y(player_speed, _dir);
	dir = _dir;
	
    move_and_collide(_xspd, _yspd, [Obj_Wall, objTable]);

    dir = _dir;
// footsteps loop and have a random pitch range to add some variation in sound
    if (!audio_is_playing(footsteps)) {
        audio_play_sound(footsteps, 1, false, 1, 0, random_range(0.9, 1.2));
    }
} else {
    audio_stop_sound(footsteps);
}

// visual targetting
if (tile != noone && point_distance(x, y, tile.x +16, tile.y +16) < 48) {
    target = tile;
}

// pick up tile and place it in your inventory
if (target != noone && keyboard_check_pressed(ord("E"))) {
    if (target.playerSet && objInventory.addLetter(target.letter)) {
		audio_play_sound(tilePick, 1, false);
		objBoard.removePiece(target);
        instance_destroy(target);
        target = noone;
		show_debug_message(objInventory.item_array);
    }
}

//placing from inv
if (room == roomScrabble) && (keyboard_check_pressed(ord("Q"))) {
    var _letter = objInventory.getLetter();

    if (_letter != "") {
		 var _facing = round(dir / 90) mod 4;  
		 var _col = objBoard.xToCell(x) + [1, 0, -1, 0][_facing];
		 var _row = objBoard.yToCell(y) + [0, -1, 0, 1][_facing];
		 
        if (objBoard.placePiece(_col, _row, _letter, true) != noone) {
            objInventory.removeLetter();
			audio_play_sound(tilePlace, 1, false, 1, 0, random_range(0.8, 1.1));
		}}}
