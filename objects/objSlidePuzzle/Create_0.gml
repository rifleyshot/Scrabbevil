randomize();

global.moveSpeed = 20;
global.shuffleSpeed = 40;   

global.shuffleCounter = floor(random_range(20, 50));
global.correctTiles = 0;
global.slideComplete = false;

slide_arr = [noone];
square_size = 160;
rewardGiven = false;


offset_x = (room_width - square_size * 4) / 2;
offset_y = (room_height - square_size * 4) / 2;

mt = noone;
message = "";

for (var i = 0; i < 16; i++) {
    var _xx = offset_x + square_size * (i mod 4);
    var _yy = offset_y + square_size * (i div 4);

    if (i == 0) {
        mt = instance_create_layer(_xx, _yy, "Instances", objSlideEmpty);
    } else {
        slide_arr[i] = instance_create_layer(_xx, _yy, "Instances", objSlideFull);
        slide_arr[i].image_index = i;
    }
}

giveReward = function() {
    objItems.hasMusicSheet = true;
    objItems.hasDeskkey = true;
	
    global.flags.slide_solved = true;

    message = "A music sheet and strange key appear in your hands..";   
};