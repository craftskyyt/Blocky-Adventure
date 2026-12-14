if (!gui_open) exit;

draw_set_font(fnt_menu); // change to your font's name
draw_set_halign(fa_left);
draw_set_valign(fa_middle);

// box in the middle of the 320x240 screen
draw_box(54, 70, 266, 160);

// top line
draw_set_color(state == 1 ? c_yellow : c_white);
draw_text(70, 92, location_name);

// bottom line
if (state == 0)
{
    draw_set_color(c_white);
    draw_text(100, 138, options[0]);
    draw_text(180, 138, options[1]);

    if (sel == 0) draw_heart(86, 138);
    else          draw_heart(166, 138);
}
else
{
    draw_set_color(c_yellow);
    draw_text(70, 138, "File saved.");
}

// reset draw settings
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_font(-1);