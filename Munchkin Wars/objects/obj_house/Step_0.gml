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
    activate_time = 10 
}


if people_count < max_people {
    timer ++
}

//TODO: Check house level here

if timer >= activate_time {
    timer = 0
    if people_count < max_people and obj_Player1.total_people < obj_Player1.max_people{
        people_count ++
    }   
}







