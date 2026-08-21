draw_box(id);

if (array_length(map) == 0) exit;

var font = global.fonts.main;
draw_set_font(font);

update_layout();

var textmid = string_height("A") / 2;

for (var r = 0; r < array_length(map); r++) {
	for (var c = 0; c < array_length(map[r]); c++) {
		var cell = map[r][c];
		if (cell.value % 2 == 0) continue;
		
		var selected = r == pos.get(0) && c == pos.get(1);
		var use_c = !selected;
		var line = cell.data.line;
		var roww = row_widths(line);
		var midrow = (array_length(roww) - 1) div 2;
		
		var draw = {
			x: col_center(c) - roww[0] / 2,
			y: gridy + (r - gridr0) * rowspace - midrow * lineheight,
			col: selected ? c_yellow : c_white
		};
		
		var row = 0;
		for (var i = 1; i <= string_length(line); i++) {
			var currchar = string_char_at(line, i);
			
			if (currchar == "\n") {
				row++;
				draw.x = col_center(c) - roww[row] / 2;
				draw.y += lineheight;
				continue;
			}
			
			var ctx = { draw: draw, use_c: use_c, advance: 0 }
			with (ctx) advance = check_command(line, i, function (cmd, args) {
				if (cmd == "c" && use_c) draw.col = parse_color(args[0]);
			});
			
			i += ctx.advance;
			if (ctx.advance > 0) continue;
			
			draw_text_args(draw.x, draw.y, currchar, {
				ctl: draw.col, ctr: draw.col,
				cbl: draw.col, cbr: draw.col
			});
			
			draw.x += string_width(currchar);
		}
	}
}

var selcell = map[pos.get(0)][pos.get(1)];
var selw = 0;

if (selcell.data != undefined) {
	var selw_rows = row_widths(selcell.data.line);
	selw = selw_rows[(array_length(selw_rows) - 1) div 2];
}

var cellcx = col_center(pos.get(1));

var soulx = soul_centered || selcell.data == undefined
	? cellcx
	: cellcx - selw / 2 - soul_margin / 2;
var souly = gridy + (pos.get(0) - gridr0) * rowspace + textmid;

if (!soul_anim.ready) {
	soul_anim.x = soulx;
	soul_anim.y = souly;
	soul_anim.ready = true;
} else {
	var ease = min(1, soul_speed * timediv(1));
	soul_anim.x += (soulx - soul_anim.x) * ease;
	soul_anim.y += (souly - soul_anim.y) * ease;
	
	if (abs(soulx - soul_anim.x) < 0.5) soul_anim.x = soulx;
	if (abs(souly - soul_anim.y) < 0.5) soul_anim.y = souly;
}

draw_sprite_args(soul_sprite, 0, soul_anim.x, soul_anim.y);
