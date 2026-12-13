// open / close with Esc
if (keyboard_check_pressed(vk_escape))
{
    menu_open = !menu_open;
    message = "";
    selected = 0;

    if (menu_open) instance_deactivate_all(true); // freezes the game, keeps this menu running
    else instance_activate_all();
}

if (!menu_open) exit;

// keyboard navigation
var _count = array_length(options);
if (keyboard_check_pressed(vk_up))   selected = (selected - 1 + _count) mod _count;
if (keyboard_check_pressed(vk_down)) selected = (selected + 1) mod _count;

var _confirm = keyboard_check_pressed(vk_enter) || keyboard_check_pressed(ord("Z"));

// X closes the menu (Undertale's cancel button)
if (keyboard_check_pressed(ord("X")))
{
    menu_open = false;
    instance_activate_all();
    exit;
}

// run the chosen button
if (_confirm)
{
    if (selected == 0) // Load Save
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
            instance_activate_all();
            room_goto(_room);
        }
        else
        {
            ini_close();
            message = "No save found!";
        }
    }
    else if (selected == 1) // Resume
    {
        menu_open = false;
        instance_activate_all();
    }
}