if selected_house != noone and instance_exists(selected_house) and is_line == true {
    var start_x = selected_house.x;
    var start_y = selected_house.y;

    draw_set_color(c_red);
    draw_line_width(start_x, start_y, x, y, 3);

    
}
