var curr = messages[page];

if (box) {
	var size = sprite_get_width(spr_utility_dw_textbox); // same for either
 	var angspeed = 4 * image_index / global.main.speed;
	
	draw_sprite_ext(
		global.dark ? spr_utility_dw_textbox : spr_utility_lw_textbox,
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
		speaker.data.typer.speed * image_index / global.main.speed,
		textx + 12, texty,
		3, 3,
		0, c_white, 1
	);

	realtextx += (3 * sprite_get_width(curr.portrait)) + 36;
}

draw_set_font(speaker.data.typer.font);

var scale = 32 / font_get_size(speaker.data.typer.font);

var raw = string_copy(curr.line, 1, floor(char));
var display = text_clean(raw);

var drawx = realtextx;
var drawy = texty;
var draw_col = speaker.data.typer.color;

var lineh = 54;

var clean_i = 1;
for (var i = 1; i <= string_length(raw); i++) {
    var currchar = string_char_at(raw, i);
	
	if      (currchar == "^")  { i++; continue; }
	else if (currchar == "\\") {
		var cmd = string_char_at(raw, i + 1);
					
		switch (cmd) {
			case "c":
				draw_col = char_to_color(string_char_at(raw, i + 2));
				if (draw_col == c_white) draw_col = speaker.data.typer.color;
				break;
		}
			
		i += 2;
		continue;
	}
	
	var charw = get_char_width(currchar, speaker.data.typer.font) * scale;
	
	if (currchar == "\n") {
		drawx = realtextx + (string_char_at(display, clean_i + 1) == "*" ? 0 : charw * 2);
		drawy += lineh;

		clean_i++;
		continue;
	}
    
    draw_text_transformed_color(
		drawx, drawy,
		currchar,
		scale, scale, 0,
		global.dark ? c_white : draw_col, global.dark ? c_white : draw_col,
		draw_col, draw_col,
		1
	);
    
    drawx += charw;
	clean_i++;
}

if (char >= string_length(curr.line) && array_length(curr.minimsgs) != 0) {
	mini_anim += 5 / global.main.speed;
	
	draw_set_font(global.fonts.main_small);

	var minimsgx = startx + boxw - (margin * 1.5);
	var minimsgy = starty + boxh - (margin * 1.5);
	
	for (var i = array_length(curr.minimsgs) - 1; i >= 0; i--) {
        var msg = curr.minimsgs[i];
        var msg_clean = text_clean(msg.line);
		
		var locanim = clamp(mini_anim - (i * 0.75), 0, 1);
		
		var minimsga = locanim;
		var ease_out = 1 - power(1 - locanim, 3);
		var slide_offset = (1 - ease_out) * 48;
        
        var textw = string_width(msg_clean);
        var portw = 0;
        var porth = 0;
        
        if (msg.portrait != noone) {
            portw = sprite_get_width(msg.portrait);
            porth = sprite_get_height(msg.portrait);
        }
        
        minimsgx -= textw;
        var drawmsgx = minimsgx;
        
        if (msg.portrait) {
            minimsgx -= (portw + 16);
        }
        var drawportx = minimsgx;
  
        if (msg.portrait) {
            draw_sprite_ext(
                msg.portrait, 0, 
                drawportx + slide_offset, minimsgy - porth + 8, 
                1, 1, 0, c_white, minimsga
            );
        }
        
        var miniraw = msg.line;
        var minidraw_col = c_white;
        var char_drawx = drawmsgx;
        var char_drawy = minimsgy - string_height("A") - 4;
        
        for (var j = 1; j <= string_length(miniraw); j++) {
            var currchar = string_char_at(miniraw, j);
            
            if (currchar == "\\") {
                var mcmd = string_char_at(miniraw, j + 1);

                switch (mcmd) {
					case "c":
						minidraw_col = char_to_color(string_char_at(miniraw, j + 2));
						if (minidraw_col == c_white) minidraw_col = speaker.data.typer.color;
						break;
				}

                j += 2;
                continue;
            }
            
            draw_text_color(
                char_drawx + slide_offset, char_drawy, currchar,
				global.dark ? c_white : minidraw_col, global.dark ? c_white : minidraw_col, 
                minidraw_col, minidraw_col,
                minimsga
            );
            
            char_drawx += string_width(currchar);
        }
        
        minimsgx -= 64;
    }
}