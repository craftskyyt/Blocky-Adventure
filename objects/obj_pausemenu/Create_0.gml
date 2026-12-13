display_set_gui_size(320, 240);

menu_open = false;
selected = 0;
message = "";
options = ["LOAD SAVE", "RESUME"];

// box with white border + black inside
// (to use your own sprite, replace the body with:
//  draw_sprite_stretched(spr_menubox, 0, _x1, _y1, _x2 - _x1, _y2 - _y1); )
draw_box = function(_x1, _y1, _x2, _y2)
{
    draw_set_color(c_white);
    draw_rectangle(_x1, _y1, _x2, _y2, false);
    draw_set_color(c_black);
    draw_rectangle(_x1 + 2, _y1 + 2, _x2 - 2, _y2 - 2, false);
};

// red heart
// (to use your own sprite, replace the body with: draw_sprite(spr_heart, 0, _x, _y); )
draw_heart = function(_x, _y)
{
    draw_sprite(spr_redheartgui, 0, _x, _y);
};