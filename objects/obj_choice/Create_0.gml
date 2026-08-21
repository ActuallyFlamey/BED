map = [];
pos = tuple(startpos.get(0), startpos.get(1));

hgap = hgap == -1 ? 256 : hgap;
soul_margin = soul_centered ? 0 : 62;

soul_anim = { x: 0, y: 0, ready: false };

global.movelock = true;

setup_box(id);

populate_map = function () {
	var rows = 0;
	var cols = 0;
	
	for (var i = 0; i < array_length(choices); i++) {
		rows = max(rows, choices[i].coords.get(0) + 1);
		cols = max(cols, choices[i].coords.get(1) + 1);
	}
	
	rows = max(rows, startpos.get(0) + 1);
	cols = max(cols, startpos.get(1) + 1);
	
	for (var r = 0; r < rows; r++) {
		map[r] = [];
		for (var c = 0; c < cols; c++)
			map[r][c] = new MappedChoice();
	}
	
	for (var i = 0; i < array_length(choices); i++) {
		var row = choices[i].coords.get(0);
		var col = choices[i].coords.get(1);
		map[row][col] = new MappedChoice(choices[i], CHOICE_POS.CHOICE);
	}
	
	map[startpos.get(0)][startpos.get(1)].value += 2;
}

update_layout = function () {
	var rmin = -1;
	var rmax = -1;
	var cmin = -1;
	var cmax = -1;
	
	for (var r = 0; r < array_length(map); r++) {
		for (var c = 0; c < array_length(map[r]); c++) {
			if (map[r][c].value % 2 == 0) continue;
			
			if (rmin == -1 || r < rmin) rmin = r;
			if (r > rmax) rmax = r;
			if (cmin == -1 || c < cmin) cmin = c;
			if (c > cmax) cmax = c;
		}
	}
	
	var rows = rmax - rmin + 1;
	var cols = cmax - cmin + 1;
	var mid = (cols - 1) / 2;
	
	var maxw = 0;
	for (var i = 0; i < array_length(choices); i++) {
		var widths = row_widths(choices[i].line);
		for (var j = 0; j < array_length(widths); j++)
			maxw = max(maxw, widths[j]);
	}
	
	var hw = maxw / 2;
	var leftoff = mid * hgap + hw + (soul_centered ? 0 : soul_margin / 2);
	var rightoff = (cols - 1 - mid) * hgap + hw;
	
	var centerx;
	if (box) centerx = startx + boxw / 2;
	else {
		switch (valign) {
			case fa_left:  centerx = x + leftoff; break;
			case fa_right: centerx = display_get_gui_width() - x - rightoff; break;
			default:       centerx = display_get_gui_width() / 2; break;
		}
	}
	
	lineheight = string_height("A");
	rowgap = 14;
	rowspace = lineheight + rowgap;
	
	var gridh = rows * lineheight + (rows - 1) * rowgap;
	var leading = (lineheight - font_get_size(global.fonts.main)) / 2;
	
	gridcx = centerx;
	gridy = box ? starty + (boxh - gridh) / 2 - leading : y;
	gridr0 = rmin;
	gridc0 = cmin;
	gridcols = cols;
}

col_center = function (c) {
	return gridcx + (c - gridc0 - (gridcols - 1) / 2) * hgap;
}

row_widths = function (line) {
	var widths = [];
	var w = 0;
	
	for (var i = 1; i <= string_length(line); i++) {
		var currchar = string_char_at(line, i);
		
		if (currchar == "\n") {
			array_push(widths, w);
			w = 0;
			continue;
		}
		
		var ctx = { advance: 0 }
		with (ctx) advance = check_command(line, i, function () { });
		
		i += ctx.advance;
		if (ctx.advance > 0) continue;
		
		w += string_width(currchar);
	}
	
	array_push(widths, w);
	return widths;
}

find_closest = function (row, col) {
	var r = row.get(0);
	var c = col.get(0);
	var rowmod = row.get(1);
	var colmod = col.get(1);
	
	var target = map[r][c];
	if (target.value % 2 == 1) return target;
	
	var pr = pos.get(0);
	var pc = pos.get(1);
	
	var closest = undefined;
	var closestdist = 0;
	
	for (var i = 0; i < array_length(map[r]); i++) {
		if (r == pr && i == pc) continue;
		var cell = map[r][i];
		if (cell.value % 2 == 0) continue;
		
		var dist = abs(i - c) - (colmod != 0 ? 0.5 : 0);
		if (closest == undefined || dist < closestdist) {
			closest = cell;
			closestdist = dist;
		}
	}
	
	for (var i = 0; i < array_length(map); i++) {
		if (i == pr && c == pc) continue;
		var cell = map[i][c];
		if (cell.value % 2 == 0) continue;
		
		var dist = abs(i - r) - (rowmod != 0 ? 0.5 : 0);
		if (closest == undefined || dist < closestdist) {
			closest = cell;
			closestdist = dist;
		}
	}
	
	return closest;
}

pos_change = function (rowmod, colmod) {
	if (rowmod == 0 && colmod == 0) return;
	
	var row = pos.get(0) + rowmod;
	var col = pos.get(1) + colmod;

	if (row < 0 || row >= array_length(map)) return;
	if (col < 0 || col >= array_length(map[row])) return;
	
	var choice = find_closest(tuple(row, rowmod), tuple(col, colmod));
	if (choice == undefined) return;
	
	pos = choice.data.coords;
}

select = function (p) {
	var sel = map[p.get(0)][p.get(1)];
	
	if (sel.value % 2 == 0) return;

	method_call(sel.data.callback);
	
	instance_destroy();
}

populate_map();