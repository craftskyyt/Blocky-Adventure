if (!menu_open) exit;

draw_set_font(fnt_menu); // change to your font's name
draw_set_halign(fa_left);
draw_set_valign(fa_middle);

// ---- ITEM / STAT / CELL box ----
draw_box(16, 16, 90, 90);

for (var i = 0; i < array_length(options); i++)
{
    var _ty = 33 + i * 20;

    draw_set_color(c_white);
    draw_text(46, _ty, options[i]);

    // heart only while choosing
    if (!dialog_open && i == selected) draw_heart(32, _ty);
}

// ---- dialog box at the bottom ----
if (dialog_open)
{
    draw_box(16, 168, 304, 224);

    draw_set_color(c_white);
    draw_set_valign(fa_top);
    draw_text_ext(30, 182, string_copy(full_text, 1, char_count), 14, 260);
}

// reset draw settings
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_font(-1);