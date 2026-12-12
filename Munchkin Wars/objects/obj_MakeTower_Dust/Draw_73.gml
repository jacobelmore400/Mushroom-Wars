
draw_set_color(c_fuchsia);
var text = string_format(15 - (timer / 60), 0, 1)
draw_text(
    
    x - string_width(text) / 2,
    y - 50,
    text
);
