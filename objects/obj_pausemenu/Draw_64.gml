if (!menu_open) exit;

var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

// draw_set_font(fnt_determination); // uncomment once you import a pixel font

draw_set_halign(fa_left);
draw_set_valign(fa_middle);

// ---- main menu box ----
var _bx1 = 32;
var _by1 = 32;
var _bx2 = _bx1 + 170;
var _by2 = _by1 + 30 + array_length(options) * 36;

draw_set_color(c_white);
draw_rectangle(_bx1, _by1, _bx2, _by2, false);   // white border
draw_set_color(c_black);
draw_rectangle(_bx1 + 4, _by1 + 4, _bx2 - 4, _by2 - 4, false); // black inside

for (var i = 0; i < array_length(options); i++)
{
    var _ty = _by1 + 32 + i * 36;

    // red heart cursor
    if (i == selected)
    {
        var _hx = _bx1 + 30;
        draw_set_color(c_red);
        draw_circle(_hx - 4, _ty - 3, 4, false);
        draw_circle(_hx + 4, _ty - 3, 4, false);
        draw_triangle(_hx - 8, _ty - 1, _hx + 8, _ty - 1, _hx, _ty + 8, false);
    }

    draw_set_color(c_white);
    draw_text(_bx1 + 56, _ty, options[i]);
}

// ---- dialogue-style message box ----
if (message != "")
{
    var _mx1 = 32;
    var _my1 = _gh - 120;
    var _mx2 = _gw - 32;
    var _my2 = _gh - 32;

    draw_set_color(c_white);
    draw_rectangle(_mx1, _my1, _mx2, _my2, false);
    draw_set_color(c_black);
    draw_rectangle(_mx1 + 4, _my1 + 4, _mx2 - 4, _my2 - 4, false);

    draw_set_color(c_white);
    draw_text(_mx1 + 24, (_my1 + _my2) / 2, "* " + message);
}

// reset draw settings
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);