if (debug) {
	draw_set_color(c_lime);
	draw_rectangle(x, y, x + w, y + h, true);
}

var prev_scissor = scroll ? gpu_get_scissor() : undefined;

if (scroll) {
	var scale = window_get_width() / display_get_gui_width();
	gpu_set_scissor(x * scale, y * scale, w * scale, h * scale);
}

for (var i = 0; i < array_length(items); i++) {
	var item = items[i];
	var msize = horizontal ? item.w : item.h;
	var start = item.content - scroll_pos;

	if (start + msize <= 0 || start >= view_len) continue;

	item.inst.layout_alpha = scroll
		? clamp(1 - (max(0, -start) + max(0, start + msize - view_len)) / LAYOUT_FADE_SIZE, 0, 1)
		: 1;

	with (item.inst) {
		draw_alpha = layout_alpha;
		event_perform(ev_draw, 64);
		draw_self();
	}
}

if (prev_scissor != undefined)
	gpu_set_scissor(prev_scissor);

if (!scroll) exit;

var midx = x + w / 2;
var midy = y + h / 2;
var spr_start = horizontal ? LAYOUT_ARROW_LEFT : LAYOUT_ARROW_UP;
var spr_end = horizontal ? LAYOUT_ARROW_RIGHT : LAYOUT_ARROW_DOWN;

if (scroll_pos > 0 && spr_start > -1)
	draw_sprite_args(spr_start, 0, horizontal ? x + LAYOUT_ARROW_MARGIN : midx, horizontal ? midy : y + LAYOUT_ARROW_MARGIN);

if (scroll_pos < scroll_max && spr_end > -1)
	draw_sprite_args(spr_end, 0, horizontal ? x + w - LAYOUT_ARROW_MARGIN : midx, horizontal ? midy : y + h - LAYOUT_ARROW_MARGIN);
