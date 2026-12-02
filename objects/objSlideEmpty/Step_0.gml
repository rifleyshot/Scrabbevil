switch (shuffle_state) {

    case SHUFFLE_STATE.SET_SHUFFLE:
        pic_slide_done = false;

        neighbor = random_neighbor(objSlideFull, prev_x, prev_y);

        prev_x = x;
        prev_y = y;

        neighbor.new_x = x;
        neighbor.new_y = y;

        new_x = neighbor.x;
        new_y = neighbor.y;

        shuffle_state = SHUFFLE_STATE.SLIDING;
        break;

    case SHUFFLE_STATE.SLIDING:
        if (neighbor.x < neighbor.new_x) neighbor.x += global.shuffleSpeed;
        else if (neighbor.x > neighbor.new_x) neighbor.x -= global.shuffleSpeed;
        else if (neighbor.y < neighbor.new_y) neighbor.y += global.shuffleSpeed;
        else if (neighbor.y > neighbor.new_y) neighbor.y -= global.shuffleSpeed;
        else pic_slide_done = true;

        if (x < new_x) x += global.shuffleSpeed;
        else if (x > new_x) x -= global.shuffleSpeed;
        else if (y < new_y) y += global.shuffleSpeed;
        else if (y > new_y) y -= global.shuffleSpeed;
        else {
            if (pic_slide_done) {
                if (global.shuffleCounter > 0) {
                    global.shuffleCounter--;
                    shuffle_state = SHUFFLE_STATE.SET_SHUFFLE;
                } else {
                    shuffle_state = SHUFFLE_STATE.DONE;
                }
            }
        }
        break;
}

if (global.slideComplete && shuffle_state != SHUFFLE_STATE.SLIDING) {
    if (image_alpha < 1) image_alpha += 0.01;
}