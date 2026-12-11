//TODO: Make it so people come out of the houses when the connection is built and attack other houses.
//TODO: Fix targeting and other errors with selecting targets or selected houses.
//TODO: Make it so you can have multiple starting and stopping targets
//TODO: Make P2
//TODO: Bugtest and Playtest



x_move = 0
y_move = 0
can_move = true
//From
selected_house = noone

//To
target_house = noone
target_x = undefined
target_y = undefined

x_min = 30
x_max = 1333
y_min = 33
y_max = 736

targets_list = []
selecteds_list = []

//To Prevent Misclicks
busy = false

is_line = false