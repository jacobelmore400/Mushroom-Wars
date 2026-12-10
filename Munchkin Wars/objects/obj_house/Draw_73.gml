
draw_set_color(c_black);

draw_text(
    x - string_width(string(floor(people_count)) + " / " + string(max_people)) / 2,
    y - 40,
    string(floor(people_count)) + " / " + string(max_people)
);

