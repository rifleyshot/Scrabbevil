// This code is basically the same  from hastybrews tutorial but made for my purposes. ok
// main changes r change it from 3 by 3 to 4 by 4 and no text to show the name of the puzzle.


depth = 5;

image_speed = 0;
image_alpha = 1;

initial_x = x;
initial_y = y;

prev_x = x;
prev_y = y;

new_x = x;
new_y = y;

enum SLIDE_STATE {
    SHUFFLING,
    SLIDING,
    READY,
    FINISHED
}

slide_state = SLIDE_STATE.SHUFFLING;
empty_slide_done = false;