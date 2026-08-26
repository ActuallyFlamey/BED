items = [];
content_len = 0;
view_len = 0;
scroll_pos = 0;
scroll_max = 0;
scroll_targets = [];
scroll_index = 0;
bx = x;
by = y;

spawn_item = function (item) {
	var inst = instance_create_depth(0, 0, depth, item.object, {
		visible: false,
		layout_alpha: 1
	});

	array_push(items, {
		inst: inst,
		w: sprite_get_width(inst.sprite_index),
		h: sprite_get_height(inst.sprite_index),
		pos: 0
	});
}

relayout = function () {
	var n = array_length(items);

	if (n == 0) {
		w = 0;
		h = 0;
		content_len = 0;
		view_len = 0;
		scroll_max = 0;
		exit;
	}

	var gap = margin_between;
	content_len = -gap;

	for (var i = 0; i < n; i++)
		content_len += (horizontal ? items[i].w : items[i].h) + gap;

	var cross_len = 0;
	for (var i = 0; i < n; i++)
		cross_len = max(cross_len, horizontal ? items[i].h : items[i].w);

	view_len = horizontal ? vieww : viewh;
	if (view_len < 0) view_len = content_len;

	var cross_ext = horizontal ? viewh : vieww;
	if (cross_ext < 0) cross_ext = cross_len;

	w = horizontal ? view_len : cross_ext;
	h = horizontal ? cross_ext : view_len;

	bx = x - w * (halign == fa_center ? 0.5 : halign == fa_right);
	by = y - h * (valign == fa_middle ? 0.5 : valign == fa_bottom);

	scroll_max = max(0, content_len - view_len);
	scroll_pos = clamp(scroll_pos, 0, scroll_max);

	var ih = item_halign == -1 ? halign : item_halign;
	var iv = item_valign == -1 ? valign : item_valign;

	var moff = 0;
	if (!scroll || content_len <= view_len) {
		switch (horizontal ? ih : iv) {
			case fa_right:
			case fa_bottom:
				moff = view_len - content_len;
				break;
			case fa_center:
			case fa_middle:
				moff = (view_len - content_len) / 2;
				break;
		}
	}

	var cursor = 0;
	for (var i = 0; i < n; i++) {
		var item = items[i];
		var msize = horizontal ? item.w : item.h;
		var csize = horizontal ? item.h : item.w;

		var coff = 0;
		switch (horizontal ? iv : ih) {
			case fa_right:
			case fa_bottom:
				coff = cross_ext - csize;
				break;
			case fa_center:
			case fa_middle:
				coff = (cross_ext - csize) / 2;
				break;
		}

		item.pos = moff + cursor;
		item.inst.x = bx + (horizontal ? item.pos - scroll_pos : coff);
		item.inst.y = by + (horizontal ? coff : item.pos - scroll_pos);

		cursor += msize + gap;
	}

	scroll_targets = [0];
	for (var i = 1; i < n; i++) {
		var t = clamp(items[i].pos + (horizontal ? items[i].w : items[i].h) / 4, 0, scroll_max);
		if (t > scroll_targets[array_length(scroll_targets) - 1])
			array_push(scroll_targets, t);
	}

	if (scroll_max > 0 && scroll_targets[array_length(scroll_targets) - 1] < scroll_max)
		array_push(scroll_targets, scroll_max);

	scroll_index = clamp(scroll_index, 0, array_length(scroll_targets) - 1);
}

for (var i = 0; i < array_length(children); i++)
	spawn_item(children[i]);

relayout();
