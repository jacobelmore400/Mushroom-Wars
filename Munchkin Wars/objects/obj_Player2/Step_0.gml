var ai_enabled = variable_global_exists("opponent")
    && global.opponent == "AI";

// Ask the Python model for a legal source -> target action.
if (ai_enabled)
{
    if (ai_cooldown > 0)
    {
        ai_cooldown--;
    }

    ai_x_change = 0;
    ai_y_change = 0;

    // Stage 0: build a fresh list of legal actions and ask the model.
    if (ai_stage == 0 && ai_request_id == -1 && ai_cooldown <= 0)
    {
        var ai_sources = [];
        var ai_targets = [];

        for (var type_index = 0; type_index < 2; type_index++)
        {
            var object_type = type_index == 0 ? obj_house : obj_Tower;

            for (var instance_index = 0;
                 instance_index < instance_number(object_type);
                 instance_index++)
            {
                var candidate_instance = instance_find(
                    object_type,
                    instance_index
                );

                if (!instance_exists(candidate_instance))
                {
                    continue;
                }

                // Player 2 owns image indexes 6, 7, and 8.
                if (candidate_instance.image_index >= 6 &&
                    candidate_instance.image_index <= 8 &&
                    candidate_instance.people_count > 0)
                {
                    array_push(ai_sources, candidate_instance);
                }
                else if (candidate_instance.image_index < 6)
                {
                    // Neutral houses/towers and Player 1 houses/towers.
                    array_push(ai_targets, candidate_instance);
                }
            }
        }

        ai_candidates = [];
        var request_candidates = [];

        for (var source_index = 0;
             source_index < array_length(ai_sources);
             source_index++)
        {
            var source_instance = ai_sources[source_index];

            for (var target_index = 0;
                 target_index < array_length(ai_targets);
                 target_index++)
            {
                var target_instance = ai_targets[target_index];

                var source_capacity = 250;

                if (source_instance.image_index == 0
                    || source_instance.image_index == 3
                    || source_instance.image_index == 6)
                {
                    source_capacity = 30;
                }
                else if (source_instance.image_index == 1
                    || source_instance.image_index == 4
                    || source_instance.image_index == 7)
                {
                    source_capacity = 100;
                }

                var target_capacity = 250;

                if (target_instance.image_index == 0
                    || target_instance.image_index == 3
                    || target_instance.image_index == 6)
                {
                    target_capacity = 30;
                }
                else if (target_instance.image_index == 1
                    || target_instance.image_index == 4
                    || target_instance.image_index == 7)
                {
                    target_capacity = 100;
                }

                var candidate = {
                    source: source_instance,
                    target: target_instance,
                    source_people: source_instance.people_count,
                    source_capacity: source_capacity,
                    target_people: target_instance.people_count,
                    target_capacity: target_capacity,
                    target_owner:
                        target_instance.image_index >= 3
                        && target_instance.image_index <= 5 ? 1 : 0,
                    distance: point_distance(
                        source_instance.x,
                        source_instance.y,
                        target_instance.x,
                        target_instance.y
                    )
                };

                array_push(ai_candidates, candidate);

                array_push(request_candidates, {
                    source_people: candidate.source_people,
                    source_capacity: candidate.source_capacity,
                    target_people: candidate.target_people,
                    target_capacity: candidate.target_capacity,
                    target_owner: candidate.target_owner,
                    distance: candidate.distance
                });
            }
        }

        if (array_length(request_candidates) > 0)
        {
            var game_state = {
                ai_total: total_people,
                enemy_total: obj_Player1.total_people,
                candidates: request_candidates
            };

            var headers = ds_map_create();
            headers[? "Content-Type"] = "application/json";

            ai_request_id = http_request(
                "http://127.0.0.1:5000/choose_action",
                "POST",
                headers,
                json_stringify(game_state)
            );

            ds_map_destroy(headers);

            // Stage 1 means that a response is pending.
            ai_stage = 1;
        }
        else
        {
            ai_cooldown = room_speed * 2;
        }
    }

    // Stage 2: move Player 2 to the chosen source house.
    if (ai_stage == 2)
    {
        if (!instance_exists(ai_source) ||
            ai_source.people_count <= 0)
        {
            ai_source = noone;
            ai_target = noone;
            ai_stage = 0;
            ai_cooldown = room_speed;
        }
        else if (point_distance(x, y, ai_source.x, ai_source.y) <= 8)
        {
            selected_house = ai_source;
            is_line = true;
            ai_stage = 3;
        }
        else
        {
            ai_x_change = sign(ai_source.x - x);
            ai_y_change = sign(ai_source.y - y);
        }
    }

    // Stage 3: move Player 2 to the chosen target house.
    if (ai_stage == 3)
    {
        if (!instance_exists(ai_source) ||
            !instance_exists(ai_target) ||
            ai_source.people_count <= 0)
        {
            selected_house = noone;
            ai_source = noone;
            ai_target = noone;
            is_line = false;
            ai_stage = 0;
            ai_cooldown = room_speed;
        }
        else if (point_distance(x, y, ai_target.x, ai_target.y) <= 8)
        {
            array_push(selecteds_list, ai_source);
            array_push(targets_list, ai_target);

            selected_house = noone;
            ai_source = noone;
            ai_target = noone;
            is_line = false;
            ai_stage = 0;
            ai_cooldown = room_speed * 2;
        }
        else
        {
            ai_x_change = sign(ai_target.x - x);
            ai_y_change = sign(ai_target.y - y);
        }
    }
}

// Player movement. AI uses the same acceleration and collision movement as
// the human-controlled Player 2; it never assigns x or y directly.
if ai_enabled
{
    x_change = ai_x_change;
    y_change = ai_y_change;
}
else
{
    x_change = keyboard_check(vk_right) - keyboard_check(vk_left);
    y_change = keyboard_check(vk_down) - keyboard_check(vk_up);
}

if x_change == 1 && x_move < 10
{
    x_move += 0.25;
}
else if x_change == -1 && x_move > -10
{
    x_move -= 0.25;
}
else if x_move > 1
{
    x_move -= 1;
}
else if x_move < -1
{
    x_move += 1;
}
else if x_change == 0
{
    x_move = 0;
}

if y_change == 1 && y_move < 10
{
    y_move += 0.25;
}
else if y_change == -1 && y_move > -10
{
    y_move -= 0.25;
}
else if y_move > 1
{
    y_move -= 1;
}
else if y_move < -1
{
    y_move += 1;
}
else if y_change == 0
{
    y_move = 0;
}

// Keep within bounds of the map.
if x_move < 0 && x <= x_min x_move = 0;
if x_move > 0 && x >= x_max x_move = 0;
if y_move < 0 && y <= y_min y_move = 0;
if y_move > 0 && y >= y_max y_move = 0;

if x < x_min x += 1;
if x > x_max x -= 1;
if y < y_min y += 1;
if y > y_max y -= 1;

if can_move
{
    move_and_collide(x_move, y_move, obj_Player2);
}

// Human Player 2 controls are completely disabled in AI mode.
if !ai_enabled
{
    var select_key = keyboard_check(191) || keyboard_check(ord("/"));

    if select_key
    {
        if selected_house == noone && busy == false
        {
            busy = true;

            var house = instance_place(x, y, obj_house);
            if house == noone house = instance_place(x, y, obj_Tower);

            if house != noone &&
                house.image_index >= 6 &&
                house.image_index <= 8
            {
                selected_house = house;
                is_line = true;
            }
        }
        else if busy == false
        {
            busy = true;

            var house = instance_place(x, y, obj_house);
            if house == noone house = instance_place(x, y, obj_Tower);

            if house != noone && house != selected_house
            {
                target_house = house;
                target_x = house.x;
                target_y = house.y;
                is_line = false;

                array_push(targets_list, target_house);
                array_push(selecteds_list, selected_house);

                selected_house = noone;
                target_house = noone;
            }
        }
    }

    if keyboard_check(vk_numpad1)
    {
        selected_house = noone;
        image_index = 0;
        can_move = true;
    }

    if !select_key
    {
        busy = false;
    }

    // Upgrade menu.
    if keyboard_check(vk_numpad0)
    {
        var house = instance_place(x, y, obj_house);
        if house == noone house = instance_place(x, y, obj_Tower);

        if house != noone &&
            !place_meeting(x, y, obj_Upgrade_Dust) &&
            house.image_index >= 6 &&
            house.image_index <= 8
        {
            x = house.x;
            y = house.y;
            image_index = 1;
            can_move = false;
        }
    }

    if keyboard_check(vk_up) && !can_move
    {
        var house = instance_place(x, y, obj_house);
        if house == noone house = instance_place(x, y, obj_Tower);

        if instance_exists(house) &&
            house.people_count >= house.max_people &&
            (house.image_index == 6 || house.image_index == 7)
        {
            house.people_count -= house.max_people;
            instance_create_layer(x, y, layer, obj_Upgrade_Dust);
        }

        image_index = 0;
        can_move = true;
    }

    if keyboard_check(vk_left) && !can_move &&
        instance_place(x, y, obj_house) == noone &&
        !place_meeting(x, y, obj_MakeHouse_Dust)
    {
        var tower = instance_place(x, y, obj_Tower);

        if instance_exists(tower) &&
            tower.people_count >= tower.max_people
        {
            tower.people_count -= tower.max_people;
            instance_create_layer(x, y, layer, obj_MakeHouse_Dust);
        }

        image_index = 0;
        can_move = true;
    }

    if keyboard_check(vk_right) && !can_move &&
        instance_place(x, y, obj_Tower) == noone &&
        !place_meeting(x, y, obj_MakeTower_Dust)
    {
        var house = instance_place(x, y, obj_house);

        if instance_exists(house) &&
            house.people_count >= house.max_people
        {
            house.people_count -= house.max_people;
            instance_create_layer(x, y, layer, obj_MakeTower_Dust);
        }

        image_index = 0;
        can_move = true;
    }
}

// Send troops through the existing P2 troop system.
if array_length(selecteds_list) > 0
{
    for (var i = 0; i < array_length(selecteds_list); i++)
    {
        var source = selecteds_list[i];
        var target = targets_list[i];

        var remove_order =
            !instance_exists(source) ||
            !instance_exists(target);

        if !remove_order
        {
            remove_order = source.people_count <= 0;
        }

        if remove_order
        {
            array_delete(selecteds_list, i, 1);
            array_delete(targets_list, i, 1);
            i--;
        }
        else
        {
            var troop = instance_create_layer(
                source.x,
                source.y,
                "Instances",
                obj_P2_Troops
            );

            troop.target = target;
            source.people_count--;
        }
    }
}

// Count total people and maximum people.
max_people = 0;

with (obj_house)
{
    if image_index == 6 obj_Player2.max_people += 30;
    else if image_index == 7 obj_Player2.max_people += 100;
    else if image_index == 8 obj_Player2.max_people += 250;
}

with (obj_Tower)
{
    if image_index == 6 obj_Player2.max_people += 30;
    else if image_index == 7 obj_Player2.max_people += 100;
    else if image_index == 8 obj_Player2.max_people += 250;
}

total_people = 0;

with (obj_house)
{
    if image_index >= 6 && image_index <= 8
    {
        obj_Player2.total_people += people_count;
    }
}

with (obj_P2_Troops)
{
    obj_Player2.total_people++;
}

with (obj_Tower)
{
    if image_index >= 6 && image_index <= 8
    {
        obj_Player2.total_people += people_count;
    }
}

if max_people <= 0 && total_people <= 0
{
    global.winner = "Blue";
    room_goto(rm_Win_Screen);
}
