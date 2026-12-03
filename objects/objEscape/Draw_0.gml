
if (leaveTimer > 0) {
    draw_set_font(tileFont);
    draw_set_halign(fa_center);
    draw_set_color(c_white);
    draw_text(room_width / 2, 100, leaveText);
    draw_set_halign(fa_left);
}