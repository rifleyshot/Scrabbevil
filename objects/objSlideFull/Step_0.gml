var touching_vertical = collision_rectangle(bbox_left - 1, bbox_top, bbox_right + 1, bbox_bottom, objSlideEmpty, false, false);
var touching_horizontal = collision_rectangle(bbox_left, bbox_top - 1, bbox_right, bbox_bottom + 1, objSlideEmpty, false, false);

var mt = objSlideEmpty;

switch (slide_state) {

    case SLIDE_STATE.SHUFFLING:
        if (global.shuffleCounter <= 0) slide_state = SLIDE_STATE.READY;
        break;

    case SLIDE_STATE.SLIDING:
        if (mt.x < mt.new_x) mt.x += global.moveSpeed;
        else if (mt.x > mt.new_x) mt.x -= global.moveSpeed;
        else if (mt.y < mt.new_y) mt.y += global.moveSpeed;
        else if (mt.y > mt.new_y) mt.y -= global.moveSpeed;
        else empty_slide_done = true;

        if (x < new_x) x += global.moveSpeed;
        else if (x > new_x) x -= global.moveSpeed;
        else if (y < new_y) y += global.moveSpeed;
        else if (y > new_y) y -= global.moveSpeed;
        else {
            if (empty_slide_done) slide_state = SLIDE_STATE.READY;
        }
        break;

    case SLIDE_STATE.READY:
        if (global.correctTiles > 14) {     
            slide_state = SLIDE_STATE.FINISHED;
        } else {
            global.correctTiles = 0;
        }

        empty_slide_done = false;

        if (mouse_check_button_released(mb_left) && point_in_rectangle(mouse_x, mouse_y, x, y, x + sprite_width, y + sprite_height)) {
            if (touching_horizontal || touching_vertical) {
                new_x = objSlideEmpty.x;
                new_y = objSlideEmpty.y;

                objSlideEmpty.new_x = x;
                objSlideEmpty.new_y = y;

                with (objSlideFull) {
                    if (new_x == initial_x && new_y == initial_y) global.correctTiles++;
                }

                slide_state = SLIDE_STATE.SLIDING;
            }
        }
        break;

    case SLIDE_STATE.FINISHED:
        global.slideComplete = true;
        break;
}

if (instance_exists(objSlideEmpty)) {
    if (objSlideEmpty.shuffle_state == SHUFFLE_STATE.DONE) {
        if (image_alpha < 1) image_alpha += 0.1;
    }
}