timer ++
depth --
var tower = instance_place(x, y, obj_Tower)

if timer >= 900 {     //15 seconds
    if instance_exists(tower) {
        var saved_index = tower.image_index
        var saved_people = tower.people_count
        var old_building = tower
        var house = instance_create_layer(tower.x, tower.y, tower.layer, obj_house)
        house.image_index = saved_index
        house.people_count = saved_people

        with obj_P1_Troops {
            if target == old_building target = house
        }
        with obj_P2_Troops {
            if target == old_building target = house
        }

        var i = 0
        with obj_Player1 {
            if selected_house == old_building selected_house = house
            if target_house == old_building target_house = house
            for (i = 0; i < array_length(targets_list); i++) {
                if targets_list[i] == old_building targets_list[i] = house
            }
            for (i = 0; i < array_length(selecteds_list); i++) {
                if selecteds_list[i] == old_building selecteds_list[i] = house
            }
        }
        with obj_Player2 {
            if selected_house == old_building selected_house = house
            if target_house == old_building target_house = house
            for (i = 0; i < array_length(targets_list); i++) {
                if targets_list[i] == old_building targets_list[i] = house
            }
            for (i = 0; i < array_length(selecteds_list); i++) {
                if selecteds_list[i] == old_building selecteds_list[i] = house
            }
        }

        instance_destroy(old_building)
    }
    instance_destroy()
}
