if target != noone {

if target.x - x > 3 {
    move_x = 1
    
}
else if x - target.x > 3 {
    move_x = -1
    
}
else move_x = 0
    
if target.y - y > 3 {
    move_y = 1
    
}
else if y - target.y > 3 {
    move_y = -1
    
}
else move_y = 0
}

move_and_collide(move_x, move_y, obj_P1_Troops)

//Make it so Troops move away from each other so they aren't bunched up.
var other_troop = place_meeting(x, y, obj_P1_Troops) 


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
