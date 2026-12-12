people_count = 0
level = 1

if image_index == 0 or image_index == 3 or image_index == 6     people_count = 25
if image_index == 1 or image_index == 4 or image_index == 7 {
    people_count = 50
    level = 2
}
if image_index == 2 or image_index == 5 or image_index == 8 {
    people_count = 100
    level = 3
}
    
timer = 0
activation_time = 30
launched_bullet = false