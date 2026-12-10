if (instance_exists(target))
{
    var distance = point_distance(x, y, target.x, target.y);

    if (distance > 0)
    {
        var move_speed = min(1, distance);
        var move_direction = point_direction(x, y, target.x, target.y);

        move_x = lengthdir_x(move_speed, move_direction);
        move_y = lengthdir_y(move_speed, move_direction);
    }
    else
    {
        move_x = 0;
        move_y = 0;
    }
}
else
{
    move_x = 0;
    move_y = 0;
}

move_and_collide(move_x, move_y, obj_house);

// Make it so troops move away from each other so they aren't bunched up.
var other_troop = instance_place(x, y, obj_P1_Troops);

if (other_troop != noone && other_troop != id)
{
    var separation = 1;
    var side_direction;

    if (id > other_troop.id)
    {
        // Higher ID moves to one side
        side_direction = direction + 90;
    }
    else
    {
        // Lower ID moves to the opposite side
        side_direction = direction - 90;
    }

    x += lengthdir_x(separation, side_direction);
    y += lengthdir_y(separation, side_direction);
}
