var maps = [rm_Map_1, rm_Map_2, rm_Map_3]

global.winner = noone

randomize()
room_goto(maps[irandom(array_length(maps) - 1)])
