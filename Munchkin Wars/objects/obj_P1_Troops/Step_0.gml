if (instance_exists(target))
{
    var distance = point_distance(x, y, target.x, target.y);

    if (distance > 0)
    {
        var move_speed = min(1, distance);
        var move_direction = point_direction(x, y, target.x, target.y);
        direction = move_direction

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


x += move_x
y += move_y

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


if instance_place(x, y, obj_house) == target or instance_place(x, y, obj_Tower) == target {
    //Check for Ally House
    //TODO: Fix this to match for all houses
    if target.image_index >= 3 and target.image_index <= 5 {
        target.people_count ++
        
    }
    //If Enemy House
    else {
        //Capture
        if target.people_count < 1 {
            //Convert to Blue, but downgrade once if red
            //Red Conversions
            if target.image_index == 8     target.image_index = 4
            if target.image_index == 7 or target.image_index == 6     target.image_index = 3
            
            //Colorless Conversions
            if target.image_index == 2     target.image_index = 5
            if target.image_index == 1     target.image_index = 4
            if target.image_index == 0     target.image_index = 3        
        
            target.timer = 0
        }
        //Deplete People
        else {
            target.people_count --
        }
    }
    
    
    instance_destroy()
}