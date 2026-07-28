var curr = messages[page];

if (box) {
	var size = sprite_get_width(spr_utility_dw_textbox); // same for either
 	var angspeed = 4 * image_index / global.main.speed;
	
	draw_sprite_ext(
		dark ? spr_utility_dw_textbox : spr_utility_lw_textbox,
		angspeed,
		startx, starty,
		boxw / size, boxh / size,
		0, c_white, 1
	);
}

var realtextx = textx;

if (curr.portrait) {
	draw_sprite_ext(
		curr.portrait,
		curr.typer.speed * image_index / global.main.speed,
		textx + 12, texty,
		3, 3,
		0, c_white, 1
	);

	realtextx += (3 * sprite_get_width(curr.portrait)) + 36;
}

draw_set_font(curr.typer.font);

var display = string_copy(curr.line, 1, floor(char));

var drawx = realtextx;
var drawy = texty;

var lineh = 54;

for (var i = 1; i <= string_length(display); i++) {
    currchar = string_char_at(display, i);
	
	var charw = get_char_width(currchar, curr.typer.font);
    
    if (currchar == "\n") {
        drawx = realtextx + (string_char_at(display, i + 1) == "*" ? 0 : charw * 2);
        drawy += lineh;
        continue;
    }
    
    draw_text(drawx, drawy, currchar);
    
    drawx += charw;
}