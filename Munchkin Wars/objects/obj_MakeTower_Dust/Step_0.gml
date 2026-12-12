timer ++
depth --
var house = instance_place(x, y, obj_house)

if timer >= 900 {     //15 seconds
    if instance_exists(house) {
        var saved_index = house.image_index
        var saved_people = house.people_count
        var old_building = house
        var tower = instance_create_layer(house.x, house.y, house.layer, obj_Tower)
        tower.image_index = saved_index
        tower.people_count = saved_people

        with obj_P1_Troops {
            if target == old_building target = tower
        }
        with obj_P2_Troops {
            if target == old_building target = tower
        }

        var i = 0
        with obj_Player1 {
            if selected_house == old_building selected_house = tower
            if target_house == old_building target_house = tower
            for (i = 0; i < array_length(targets_list); i++) {
                if targets_list[i] == old_building targets_list[i] = tower
            }
            for (i = 0; i < array_length(selecteds_list); i++) {
                if selecteds_list[i] == old_building selecteds_list[i] = tower
            }
        }
        with obj_Player2 {
            if selected_house == old_building selected_house = tower
            if target_house == old_building target_house = tower
            for (i = 0; i < array_length(targets_list); i++) {
                if targets_list[i] == old_building targets_list[i] = tower
            }
            for (i = 0; i < array_length(selecteds_list); i++) {
                if selecteds_list[i] == old_building selecteds_list[i] = tower
            }
        }

        instance_destroy(old_building)
    }
    instance_destroy()
}
