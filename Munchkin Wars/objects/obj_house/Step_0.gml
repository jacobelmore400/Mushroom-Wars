if image_index == 0 or image_index == 3 or image_index == 6 {
    max_people = 30;
    activate_time = 60
}    

if image_index == 1 or image_index == 4 or image_index == 7 {    
    max_people = 100;
    activate_time = 30
}   
 
if image_index == 2 or image_index == 5 or image_index == 8 {
    max_people = 250;     
    activate_time = 15 
}


if people_count < max_people {
    timer ++
}

//TODO: Check house level here

if timer >= activate_time {
    timer = 0
    var can_grow = people_count < max_people
    if image_index >= 3 and image_index <= 5 {
        can_grow = can_grow and obj_Player1.total_people < obj_Player1.max_people
    }
    if image_index >= 6 and image_index <= 8 {
        can_grow = can_grow and obj_Player2.total_people < obj_Player2.max_people
    }
    if can_grow {
        people_count ++
    }   
}







