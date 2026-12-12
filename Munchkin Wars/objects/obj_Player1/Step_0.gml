

x_change = keyboard_check(ord("D")) - keyboard_check(ord("A"))

y_change = keyboard_check(ord("S")) - keyboard_check(ord("W"))

if x_change == 1 and x_move < 10 {
    x_move += 0.25
    
} else if x_change == -1 and x_move > -10{
    x_move += -0.25
    
    //Reset to 0
} 
else if x_move > 1       x_move += -1
else if x_move < -1      x_move += 1
else if x_change == 0     x_move = 0    


if y_change == 1 and y_move < 10 {
    y_move += 0.25
    
} else if y_change == -1 and y_move > -10 {
    y_move += -0.25
    
    //Reset to 0
} 
else if y_move > 1     y_move += -1
else if y_move < -1     y_move += 1
else if y_change == 0     y_move = 0  

//Keep within bounds of the map
if x_move < 0 and x <= x_min     x_move = 0
if x_move > 0 and x >= x_max     x_move = 0    
if y_move < 0 and y <= y_min     y_move = 0
if y_move > 0 and y >= y_max     y_move = 0  
    
//Move back in the box
if x < x_min     x += 1
if x > x_max     x -= 1
if y < y_min     y += 1
if y > y_max     y -= 1            

if can_move == true {
move_and_collide(x_move, y_move, obj_Player1)
}


if keyboard_check(ord("E")) == 1 {
    //Check for if a house is already selected
    if selected_house == noone and busy == false{
    busy = true
    //Select a house (Friendly Only) if not selected
    var house = instance_place(x, y, obj_house) 
    if house == noone     house = instance_place(x, y, obj_Tower)    
        
        if house != noone {
            //TODO: Fix Image_Index to work for upgraded houses
            if house.image_index >= 3 and house.image_index <= 5 {
            selected_house = house    
            is_line = true    
        }}}

    
    
    
    //Deploy Troops if this is a second house being selected
    else if busy == false{
        busy = true
        var house = instance_place(x, y, obj_house)
        if house == noone     house = instance_place(x, y, obj_Tower)
        if house != noone and house != selected_house{
            target_house = house
            target_x = house.x
            target_y = house.y
            is_line = false
            array_push(targets_list, target_house)
            array_push(selecteds_list, selected_house)
            selected_house = noone
            target_house = noone
        }
        
    }
}


    
if keyboard_check(ord("Q")) == 1  {   
    selected_house = noone
    image_index = 0
    can_move = true
}
if keyboard_check(ord("E")) == 0     busy = false
    
if array_length(selecteds_list) > 0 {
    for (var i = 0; i < array_length(selecteds_list); i++) {
    	var source = selecteds_list[i]
        var target = targets_list[i]
        
        //Delete Target and Source if empty
        var remove_order = !instance_exists(source) or !instance_exists(target)
        if !remove_order     remove_order = source.people_count <= 0
        if remove_order {
            array_delete(selecteds_list, i, 1)
            array_delete(targets_list, i, 1)
            i -= 1
        }
        //Send the Troops!
        else {
            var troop = instance_create_layer(selecteds_list[i].x, selecteds_list[i].y, "Instances", obj_P1_Troops)
            troop.target = targets_list[i]
            selecteds_list[i].people_count --
            
        }
        
        
            
        
    }
    
}

//Upgrade Menu
if keyboard_check(ord("Z")) == 1 {
    var house = instance_place(x, y, obj_house)
    if house == noone     house = instance_place(x, y, obj_Tower)
    if house != noone  and place_meeting(x, y, obj_Upgrade_Dust) == false{
    if house.image_index >= 3 and house.image_index <= 5 {
        x = house.x
        y = house.y
        image_index = 1
        can_move = false
    }}
}
 
if keyboard_check(ord("W")) == 1 and can_move = false {
    var house = instance_place(x, y, obj_house)
    if house == noone     house = instance_place(x, y, obj_Tower)
    if instance_exists(house) == true   {
    if house.people_count >= house.max_people {
    if house.image_index == 3 or house.image_index == 4 {
        house.people_count -= house.max_people
        instance_create_layer(x, y, self.layer, obj_Upgrade_Dust)
    }}}
    image_index = 0
    can_move = true
}

//Convert to House
if keyboard_check(ord("A")) == 1 and can_move = false and instance_place(x, y, obj_house) == noone and place_meeting(x, y, obj_MakeHouse_Dust) == false {
    var tower = instance_place(x, y, obj_Tower)
    if instance_exists(tower) == true    {
    if tower.people_count >= tower.max_people {
        tower.people_count -= tower.max_people
        instance_create_layer(x, y, self.layer, obj_MakeHouse_Dust)
    } }
    image_index = 0
    can_move = true
}

//Convert to Tower
if keyboard_check(ord("D")) == 1 and can_move = false and instance_place(x, y, obj_Tower) == noone and place_meeting(x, y, obj_MakeTower_Dust) == false {
    var house = instance_place(x, y, obj_house)
    if instance_exists(house) == true    {
    if house.people_count >= house.max_people {
        house.people_count -= house.max_people
        instance_create_layer(x, y, self.layer, obj_MakeTower_Dust)
    } }
    image_index = 0
    can_move = true
}



//Count total People and max People
max_people = 0
with obj_house {
    if image_index == 3          obj_Player1.max_people += 30
    else if image_index == 4     obj_Player1.max_people += 100
    else if image_index == 5     obj_Player1.max_people += 250    
}
with obj_Tower {
    if image_index == 3          obj_Player1.max_people += 30
    else if image_index == 4     obj_Player1.max_people += 100
    else if image_index == 5     obj_Player1.max_people += 250
}

total_people = 0
with obj_house {
    if image_index >= 3 and image_index <= 5  {
        obj_Player1.total_people += people_count
    }
}
with obj_P1_Troops {
    obj_Player1.total_people ++
}
with obj_Tower {
    if image_index >= 3 and image_index <= 5  {
        obj_Player1.total_people += people_count
    }
}






if max_people <= 0 and total_people <= 0 {
    global.winner = "Red"
    room_goto(rm_Win_Screen)
}





if (keyboard_check_pressed(vk_f11))
{
    window_set_fullscreen(!window_get_fullscreen());
}