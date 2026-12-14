var _left    = keyboard_check_pressed(vk_left);
var _right   = keyboard_check_pressed(vk_right);
var _confirm = keyboard_check_pressed(vk_enter) || keyboard_check_pressed(ord("Z"));
var _cancel  = keyboard_check_pressed(ord("X"));

// ---- GUI closed: wait for the player to touch the save point ----
if (!gui_open)
{
    if (place_meeting(x, y, obj_player))
    {
        if (!touching)
        {
            touching = true;   // must step off and back on to reopen
            gui_open = true;
            state = 0;
            sel = 0;
            global.paused = true;
            global.save_open = true;
            audio_play_sound(snd_power, 1, false);
        }
    }
    else
    {
        touching = false;
    }
    exit;
}

// ---- GUI open ----
if (state == 0)
{
    // move between SAVE and RETURN
    if (_left || _right)
    {
        sel = (sel + 1) mod 2;
        audio_play_sound(snd_guimove, 1, false);
    }

    if (_cancel) // back out
    {
        audio_play_sound(snd_select, 1, false);
        gui_open = false;
        global.paused = false;
        global.save_open = false;
    }
    else if (_confirm)
    {
        audio_play_sound(snd_select, 1, false);

        if (sel == 0) // SAVE
        {
            ini_open("blockyadventure.ini");
            ini_write_real("Save1", "room", room);
            ini_write_real("Save1", "x", obj_player.x);
            ini_write_real("Save1", "y", obj_player.y);
            ini_write_real("Save1", "facing", obj_player.facing_direction);
            ini_close();

            state = 1;
        }
        else // RETURN
        {
            gui_open = false;
            global.paused = false;
            global.save_open = false;
        }
    }
}
else if (state == 1) // "File saved." showing
{
    if (_confirm || _cancel)
    {
        audio_play_sound(snd_select, 1, false);
        gui_open = false;
        global.paused = false;
        global.save_open = false;
    }
}