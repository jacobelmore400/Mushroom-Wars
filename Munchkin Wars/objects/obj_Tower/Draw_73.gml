
draw_set_color(c_black);

draw_text(
    x - string_width(string(floor(people_count))) / 2,
    y - 40,
    string(floor(people_count))
);

 

level *= 2

for (var i = 0; i < level; i++) {
	draw_circle(x, y, 200+i, true)
}
