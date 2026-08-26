if (debug) {
	draw_set_color(c_lime);
	draw_rectangle(bx, by, bx + w, by + h, true);
}

var prev_scissor = scroll ? gpu_get_scissor() : undefined;

if (scroll) {
	var scale = window_get_width() / display_get_gui_width();
	gpu_set_scissor(bx * scale, by * scale, w * scale, h * scale);
}

for (var i = 0; i < array_length(items); i++) {
	var item = items[i];
	var msize = horizontal ? item.w : item.h;
	var start = item.pos - scroll_pos;

	if (start + msize <= 0 || start >= view_len) continue;

	item.inst.layout_alpha = scroll && msize > 0
		? clamp(1 - (max(0, -start) + max(0, start + msize - view_len)) / msize, 0, 1)
		: 1;

	with (item.inst) {
		draw_alpha = layout_alpha;
		image_alpha = layout_alpha;
		event_perform(ev_draw, 64);
		draw_self();
	}
}

if (prev_scissor != undefined)
	gpu_set_scissor(prev_scissor);

if (!scroll) exit;

var midx = bx + w / 2;
var midy = by + h / 2;
var frame = timediv(sprite_get_speed(spr_ui_layout_arrow)) * image_index;

if (scroll_pos > 0)
	draw_sprite_args(spr_ui_layout_arrow, frame,
		horizontal ? bx : midx,
		horizontal ? midy : by,
		{ rot: horizontal ? 270 : 180 });

if (scroll_pos < scroll_max)
	draw_sprite_args(spr_ui_layout_arrow, frame,
		horizontal ? bx + w : midx,
		horizontal ? midy : by + h,
		{ rot: horizontal ? 90 : 360 });
