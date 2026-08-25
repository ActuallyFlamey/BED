items = [];
content_len = 0;
view_len = 0;
scroll_pos = 0;
scroll_max = 0;

spawn_item = function (item) {
	var inst = instance_create_depth(0, 0, depth, item.object, {
		visible: false,
		layout_alpha: 1
	});

	array_push(items, {
		inst: inst,
		w: sprite_get_width(inst.sprite_index),
		h: sprite_get_height(inst.sprite_index),
		content: 0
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

	scroll_max = max(0, content_len - view_len);
	scroll_pos = clamp(scroll_pos, 0, scroll_max);

	var moff = 0;
	switch (horizontal ? halign : valign) {
		case fa_right:
		case fa_bottom:
			moff = view_len - content_len;
			break;
		case fa_center:
		case fa_middle:
			moff = (view_len - content_len) / 2;
			break;
	}

	var cursor = 0;
	for (var i = 0; i < n; i++) {
		var item = items[i];
		var msize = horizontal ? item.w : item.h;
		var csize = horizontal ? item.h : item.w;

		var coff = 0;
		switch (horizontal ? valign : halign) {
			case fa_right:
			case fa_bottom:
				coff = cross_ext - csize;
				break;
			case fa_center:
			case fa_middle:
				coff = (cross_ext - csize) / 2;
				break;
		}

		item.content = cursor;
		item.inst.x = x + (horizontal ? moff + cursor - scroll_pos : coff);
		item.inst.y = y + (horizontal ? coff : moff + cursor - scroll_pos);

		cursor += msize + gap;
	}
}

for (var i = 0; i < array_length(children); i++)
	spawn_item(children[i]);

relayout();
