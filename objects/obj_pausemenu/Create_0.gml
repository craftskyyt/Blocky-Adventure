display_set_gui_size(320, 240);

menu_open = false;
selected = 0;
message = "";
options = ["LOAD SAVE", "RESUME", "EXIT"];
global.paused = false;
facing_direction = 2;

// If you made a Font asset, nothing else is needed (the name is used in Draw GUI).
// If you load the font from code instead, uncomment this and delete the Font asset:
// fnt_menu = font_add("monsterfriendback.otf", 12, false, false, 32, 127);

// box with white border + black inside
draw_box = function(_x1, _y1, _x2, _y2)
{
    draw_set_color(c_white);
    draw_rectangle(_x1, _y1, _x2, _y2, false);
    draw_set_color(c_black);
    draw_rectangle(_x1 + 2, _y1 + 2, _x2 - 2, _y2 - 2, false);
};

// heart sprite (set its origin to Middle Center)
draw_heart = function(_x, _y)
{
    draw_sprite(spr_redheartgui, 0, _x, _y);
};