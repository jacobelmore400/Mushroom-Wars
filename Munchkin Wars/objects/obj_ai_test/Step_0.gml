if (keyboard_check_pressed(ord("A")) && ai_request_id == -1)
{
    var game_state = {
    ai_people: 20,
    enemy_people: 15,
    can_upgrade: true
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
    
}
    
    
    
    