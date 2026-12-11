rooms = asset_get_ids(asset_room);
array_delete(rooms, 0, 2)

global.winner = noone


var pick = array_get(rooms, random_range(0, array_length(rooms)-1))

room_goto(pick)