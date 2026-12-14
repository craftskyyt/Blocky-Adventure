touching = false;
gui_open = false;
state = 0;   // 0 = choosing, 1 = file saved
sel = 0;
options = ["SAVE", "RETURN"];

// text shown at the top of the box (change this to whatever you like)
location_name = room_get_name(room);

if (!variable_global_exists("save_open")) global.save_open = false;
if (!variable_global_exists("paused")) global.paused = false;

draw_box = function(_x1, _y1, _x2, _y2)
{
    draw_set_color(c_white);
    draw_rectangle(_x1, _y1, _x2, _y2, false);
    draw_set_color(c_black);
    draw_rectangle(_x1 + 2, _y1 + 2, _x2 - 2, _y2 - 2, false);
};

draw_heart = function(_x, _y)
{
    draw_sprite(spr_redheartgui, 0, _x, _y);
};