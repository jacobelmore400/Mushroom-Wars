total_people = 0
max_people = 0

x_move = 0
y_move = 0
can_move = true

// From
selected_house = noone
upgrade_timer = 0

// To
target_house = noone
target_x = undefined
target_y = undefined

x_min = 30
x_max = 1333
y_min = 33
y_max = 736

targets_list = []
selecteds_list = []

// To Prevent Misclicks
busy = false
is_line = false

// AI state
ai_request_id = -1
ai_candidates = []
ai_source = noone
ai_target = noone
ai_stage = 0
ai_cooldown = 0
ai_x_change = 0
ai_y_change = 0
