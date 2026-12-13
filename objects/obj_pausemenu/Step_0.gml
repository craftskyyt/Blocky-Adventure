var _up      = keyboard_check_pressed(vk_up);
var _down    = keyboard_check_pressed(vk_down);
var _confirm = keyboard_check_pressed(vk_enter) || keyboard_check_pressed(ord("Z"));
var _cancel  = keyboard_check_pressed(ord("X"));

// open / close with Esc
if (keyboard_check_pressed(vk_escape))
{
    menu_open = !menu_open;
    selected = 0;
    message = "";

    if (menu_open)
    {
        global.paused = true;
        instance_deactivate_all(true);
        instance_activate_object(obj_player); // keep the player visible
    }
    else
    {
        global.paused = false;
        instance_activate_all();
    }
    exit;
}

if (!menu_open) exit;

// dismiss message
if (message != "")
{
    if (_confirm || _cancel) message = "";
    exit;
}

// navigation
var _n = array_length(options);
if (_up)   selected = (selected - 1 + _n) mod _n;
if (_down) selected = (selected + 1) mod _n;

if (_cancel)
{
    menu_open = false;
    global.paused = false;
    instance_activate_all();
}
else if (_confirm)
{
    if (selected == 0) // LOAD SAVE
    {
        ini_open("blockyadventure.ini");
        if (ini_section_exists("Save1"))
        {
            global.load_x = ini_read_real("Save1", "x", 0);
            global.load_y = ini_read_real("Save1", "y", 0);
            global.load_facing = ini_read_real("Save1", "facing", 0);
            global.load_pending = true;
            var _room = ini_read_real("Save1", "room", room);
            ini_close();

            menu_open = false;
            global.paused = false;
            instance_activate_all();
            room_goto(_room);
        }
        else
        {
            ini_close();
            message = "No save found!";
        }
    }
    else if (selected == 1) // RESUME
    {
        menu_open = false;
        global.paused = false;
        instance_activate_all();
    }
    else if (selected == 2) // EXIT
    {
        game_end();
    }
}