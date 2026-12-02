
timer--;
if (timer <= 0) {
    var dirs = [0, 90, 180, 270]; 
    dir = dirs[irandom(array_length(dirs) - 1)];
    timer = irandom_range(90, 150);
}

x += lengthdir_x(spd, dir);
y += lengthdir_y(spd, dir);
x = clamp(x, (sprite_width + 200) / 2, room_width - (sprite_width + 200) / 2);
y = clamp(y, top_y, top_y + bob_range);