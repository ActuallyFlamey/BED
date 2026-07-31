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
	draw_sprite_args(
		curr.portrait,
		speaker.data.typer.speed * image_index / global.main.speed,
		textx + 12, texty,
		{ xscale: 3, yscale: 3 }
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
	else if (currchar == "@") {
		var close_bracket = string_pos_ext("]", raw, i + 1);
		
		if (close_bracket > 0) {
			var cmd = string_char_at(raw, i + 1);
			
			switch (cmd) {
				case "e":
					var name = string_copy(raw, i + 3, close_bracket - i - 3);
					var spr = asset_get_index(name);
				
					if (spr != -1) {
						draw_sprite_args(
							spr, image_index / global.main.speed,
							drawx, drawy,
							{ col: draw_col }
						);
					
						drawx += sprite_get_width(spr);
					}
					break;
			}

			i = close_bracket;
			continue;
		}
	}
	
	var charw = get_char_width(currchar, speaker.data.typer.font) * scale;
	
	if (currchar == "\n") {
		drawx = realtextx + (string_char_at(display, clean_i + 1) == "*" ? 0 : charw * 2);
		drawy += lineh;

		clean_i++;
		continue;
	}
	
	var upcol = global.dark ? c_white : draw_col;
	draw_text_args(drawx, drawy, currchar, {
		xscale: scale, yscale: scale,
		ctl: upcol, ctr: upcol,
		cbl: draw_col, cbr: draw_col
	})
    
    drawx += charw;
	clean_i++;
}

if (char >= string_length(curr.line) && array_length(curr.minimsgs) != 0) {
    mini_anim += 5 / global.main.speed;

    draw_set_font(global.fonts.main_small);

    var grid = []; 
    var vacantw = boxw / 5;

    for (var i = 0; i < array_length(curr.minimsgs); i++) {
        var msg = curr.minimsgs[i];

        while (array_length(grid) <= msg.coords[1]) array_push(grid, []);
        var row = grid[msg.coords[1]];
        var gx = msg.coords[0];

        while (gx < array_length(row) && row[gx] != undefined) {
            gx++;
        }
        
        var msg_clean = text_clean(msg.line);
        var portw = (msg.portrait != noone) ? sprite_get_width(msg.portrait) : 0;
        var porth = (msg.portrait != noone) ? sprite_get_height(msg.portrait) : 0;
        
        while (array_length(row) <= gx) array_push(row, undefined);
        
        row[gx] = {
            msg: msg,
            portw: portw,
            porth: porth,
            elemw: string_width(msg_clean) + (portw > 0 ? portw + 16 : 0),
            anim_index: i
        };
    }

    var basex = startx + boxw - (margin * 1.5);
    var basey = starty + boxh - (margin * 1.5);

    for (var gy = 0; gy < array_length(grid); gy++) {
        var row = grid[gy];
        var currx = basex;
        var curry = basey - (54 * gy);
        
        for (var gx = 0; gx < array_length(row); gx++) {
            var cell = row[gx];
            
            if (cell == undefined) {
                currx -= vacantw;
                continue;
            }

            var locanim = clamp(mini_anim - (cell.anim_index * 0.75), 0, 1);
            if (locanim <= 0) {
                currx -= (cell.elemw + 32);
                continue;
            }

            var ease_out = 1 - power(1 - locanim, 3);
            var slide_offset = (1 - ease_out) * 48;

            var minidrawx = currx - cell.elemw;

            if (cell.portw > 0) {
                draw_sprite_args(
					cell.msg.portrait, 0,
					minidrawx + slide_offset, curry - cell.porth + 8,
					{ alpha: locanim }
				);
                minidrawx += cell.portw + 16;
            }

            var minidraw_col = c_white;
            var chary = curry - string_height("A") - 4;
            var miniraw = cell.msg.line;

            for (var j = 1; j <= string_length(miniraw); j++) {
                var currchar = string_char_at(miniraw, j);
                
                if (currchar == "\\") {
                    if (string_char_at(miniraw, j + 1) == "c") {
                        minidraw_col = char_to_color(string_char_at(miniraw, j + 2));
                        if (minidraw_col == c_white) minidraw_col = speaker.data.typer.color;
                    }
                    j += 2;
                    continue;
                }

                var upcol = global.dark ? c_white : minidraw_col;
				draw_text_args(minidrawx + slide_offset, chary, currchar, {
					ctl: upcol, ctr: upcol,
					cbl: minidraw_col, cbr: minidraw_col,
					alpha: locanim
				})

                minidrawx += string_width(currchar);
            }

            currx -= (cell.elemw + 32);
        }
    }
}