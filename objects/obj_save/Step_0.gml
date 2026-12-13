if (place_meeting(x, y, obj_player) && keyboard_check_pressed(ord("Z")))
{
    if (!touching)
    {
        touching = true;

        ini_open("blockyadventure.ini");
        ini_write_real("Save1", "room", room);
        ini_write_real("Save1", "x", obj_player.x);
        ini_write_real("Save1", "y", obj_player.y);
        ini_write_real("Save1", "facing", obj_player.facing_direction);
        ini_close();

        // optional feedback so you know it saved
        show_debug_message("Game saved!");
    }
}
else
{
    touching = false;
}