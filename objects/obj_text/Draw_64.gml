var curr = messages[page];

if (is_instanceof(curr, ChoiceMessage)) exit;

draw_box(id);

var realtextx = textx;

if (curr.portrait) {
	draw_sprite_args(
		curr.portrait,
		timediv(global.speaker.data.typer.speed) * image_index,
		textx + 12, texty,
		{ xscale: 3, yscale: 3 }
	);

	realtextx += (3 * sprite_get_width(curr.portrait)) + 36;
}

draw_set_font(global.speaker.data.typer.font);

var raw = string_copy(curr.line, 1, floor(char));
var display = text_clean(raw);

var draw = {
	x: realtextx,
	y: texty,
	col: global.speaker.data.typer.color
};

var lineh = 54;

var clean_i = 1;
for (var i = 1; i <= string_length(raw); i++) {
    var currchar = string_char_at(raw, i);
	
	var ctx = { draw, advance: 0 }
	with (ctx) advance = check_command(raw, i, function (cmd, args) {
		switch (cmd) {
			case "c":
				draw.col = parse_color(args[0]);
				if (draw.col == c_white) draw.col = global.speaker.data.typer.color;
				break;
			case "e":
				var spr = asset_get_index(args[0]);
				
				if (spr != -1) {
					draw_sprite_args(
						spr, 0,
						draw.x, draw.y,
						{ col: draw.col }
					);
					
					draw.x += sprite_get_width(spr);
				}
				
				break;
		}
	});
	
	i += ctx.advance;
	if (ctx.advance > 0) continue;
	
	var font = global.speaker.data.typer.font;
	var grid = global.speaker.data.typer.grid;

	var charw = get_char_width(currchar, font, grid);

	if (currchar == "\n") {
		draw.x = realtextx + (string_char_at(display, clean_i + 1) == "*"
			? 0
			: get_char_width("*", font, grid) + get_char_width(" ", font, grid));
		draw.y += lineh;

		clean_i++;
		continue;
	}
	
	var upcol = global.dark ? c_white : draw.col;
	
	if (global.dark) {
		var backupcol = draw.col == c_white ? c_dkgrey : upcol;
		var backdowncol = draw.col == c_white ? c_navy : draw.col;
		var backalpha = draw.col == c_white ? 1 : 0.3;

		draw_text_args(draw.x + 1, draw.y + 1, currchar, {
			ctl: backupcol, ctr: backupcol,
			cbl: backdowncol, cbr: backdowncol,
			alpha: backalpha
		});
	}

	draw_text_args(draw.x, draw.y, currchar, {
		ctl: upcol, ctr: upcol,
		cbl: draw.col, cbr: draw.col
	})
    
    draw.x += charw;
	clean_i++;
}

if (char >= string_length(curr.line) && array_length(curr.minimsgs) != 0) {
    mini_anim += timediv(5);

    draw_set_font(global.fonts.main_small);

    var grid = []; 
    var vacantw = boxw / 5;

    for (var i = 0; i < array_length(curr.minimsgs); i++) {
        var msg = curr.minimsgs[i];

        while (array_length(grid) <= msg.coords.get(1)) array_push(grid, []);
        var row = grid[msg.coords.get(1)];
        var gx = msg.coords.get(0);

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

            var minidraw = {
				x: currx - cell.elemw,
				col: c_white
			}

            if (cell.portw > 0) {
                draw_sprite_args(
					cell.msg.portrait, 0,
					minidraw.x + slide_offset, curry - cell.porth + 8,
					{ alpha: locanim }
				);
                minidraw.x += cell.portw + 16;
            }

            var chary = curry - string_height("A") - 4;
            var miniraw = cell.msg.line;

            for (var j = 1; j <= string_length(miniraw); j++) {
                var currchar = string_char_at(miniraw, j);
                
                var ctx = { draw: minidraw, advance: 0 }
				with (ctx) advance = check_command(miniraw, j, function (cmd, args) {
					if (cmd == "c") {
						draw.col = parse_color(args[0]);
						if (draw.col == c_white) draw.col = global.speaker.data.typer.color;
					}
				});
				
				j += ctx.advance;
				if (ctx.advance > 0) continue;

                var upcol = global.dark ? c_white : minidraw.col;
				draw_text_args(minidraw.x + slide_offset, chary, currchar, {
					ctl: upcol, ctr: upcol,
					cbl: minidraw.col, cbr: minidraw.col,
					alpha: locanim
				})

                minidraw.x += string_width(currchar);
            }

            currx -= (cell.elemw + 32);
        }
    }
}