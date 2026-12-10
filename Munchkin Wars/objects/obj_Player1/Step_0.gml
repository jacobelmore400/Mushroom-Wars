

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

move_and_collide(x_move, y_move, obj_Player1)



if keyboard_check(ord("E")) == 1 {
    //Check for if a house is already selected
    if selected_house == noone and busy == false{
    busy = true
    //Select a house (Friendly Only) if not selected
    var house = instance_place(x, y, obj_house) 
        if house != noone {
            if house.image_index == 1 {
            image_index = 1
            selected_house = house    
            is_line = true    
        }
        
    }     
     
    image_index = 0
    }
    
    
    
    //Deploy Troops if this is a second house being selected
    else if busy == false{
        busy = true
        var house = instance_place(x, y, obj_house)
        if house != noone {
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

else image_index = 0
    
if keyboard_check(ord("Q")) == 1     selected_house = noone
if keyboard_check(ord("E")) == 0     busy = false
    
if array_length(selecteds_list) > 0 {
    for (var i = 0; i < array_length(selecteds_list); i++) {
    	var source = selecteds_list[i]
        var target = targets_list[i]
        
        //Delete Target and Source if empty
        if source.people_count <= 0   {
            array_delete(selecteds_list, i, 1)
            array_delete(targets_list, i, 1)
        }
        //Send the Troops!
        else {
            var troop = instance_create_layer(selecteds_list[i].x, selecteds_list[i].y, "Instances", obj_P1_Troops)
            troop.target = targets_list[i]
            selecteds_list[i].people_count --
            
        }
        
        
            
        
    }
    
}

