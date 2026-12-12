color = noone
if image_index >= 3 and image_index <= 5     color = "Blue"
if image_index >= 6 and image_index <= 8     color = "Red"
 
//Set Activation Time
if image_index == 0 or image_index == 3 or image_index == 6  {   
    activation_time = 30; 
    level = 1; 
    max_people = 30
}
if image_index == 1 or image_index == 4 or image_index == 7  {
    activation_time = 15; 
level = 2; 
max_people = 100
}

if image_index == 2 or image_index == 5 or image_index == 8  {  
    activation_time = 7.5; 
level = 3; 
max_people = 250
}

if (instance_exists(obj_P1_Troops) &&
    distance_to_object(obj_P1_Troops) <= 200) {
    if color != "Blue"{
        var target = instance_nearest(x, y, obj_P1_Troops)
        if timer >= activation_time {
            launched_bullet = true
            var bullet = instance_create_layer(x, y, self.layer, obj_Bullet)
            bullet.image_index = level - 1
            bullet.target_color = "Blue"
            
} } }

if (instance_exists(obj_P2_Troops) &&
    distance_to_object(obj_P2_Troops) <= 200) {
    if color != "Red"{
        var target = instance_nearest(x, y, obj_P2_Troops)
        if timer >= activation_time {
            launched_bullet = true
            var bullet = instance_create_layer(x, y, self.layer, obj_Bullet)
            bullet.image_index = level - 1
            bullet.target_color = "Red"
            
} } }

if launched_bullet == true {    
    timer = 0
    launched_bullet = false
}
        timer ++



