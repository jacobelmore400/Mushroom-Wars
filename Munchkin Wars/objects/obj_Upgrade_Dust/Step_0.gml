timer ++
depth --
var house = instance_place(x, y, obj_house)
if house == noone     house = instance_place(x, y, obj_Tower)

if house != noone and (house.image_index == 3 or house.image_index == 6) {
    if timer >= 900 {     //15 seconds  
        house.image_index ++
        instance_destroy()
} }

if house != noone and (house.image_index == 4 or house.image_index == 7) {
    if timer >= 1800 {
        house.image_index ++
        instance_destroy()
    
} }

 





