draw_set_color(c_fuchsia);
var time = 0
var house = instance_place(x, y, obj_house)
if house == noone     house = instance_place(x, y, obj_Tower)

if house != noone and (house.image_index == 3 or house.image_index == 6) {
    time = 15
} 

if house != noone and (house.image_index == 4 or house.image_index == 7) {
    time = 30
    
} 

var text = string_format(time - (timer / 60), 0, 1)
draw_text(
    
    x - string_width(text) / 2,
    y - 50,
    text
);
