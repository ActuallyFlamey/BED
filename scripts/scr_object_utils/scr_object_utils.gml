/// @desc Destroys instances if they exist.
/// @param {Id.Instance | Asset.GMObject} instances Variadic amount of instances.
function instance_destroy_if_exists() {
	for (var i = 0; i < argument_count; i++) 
		if (instance_exists(argument[i]))
			instance_destroy(argument[i]);
}

function setup_box(obj) {
	with (obj) {
		margin = 28;

		boxw = boxw == -1 ? 1024 - (margin * 2) : boxw;
		boxh = boxh == -1 ? 768 / (10 / 3) : boxh;

		var unset = x == -1 && y == -1;
		var ycalc = display_get_gui_height() - boxh - global.speaker.y;
		startx = unset ? (display_get_gui_width() - boxw) / 2 : x;
		starty = unset ? (box && ycalc >= 0 ? display_get_gui_height() - boxh - (margin / 2) : margin / 2) : y;
	}
}

function draw_box(obj) {
	with (obj) {
		if (box) {
			var size = sprite_get_width(spr_utility_dw_textbox); // same for either
 			var angspeed = timediv(4) * image_index;
	
			draw_sprite_args(
				global.dark ? spr_utility_dw_textbox : spr_utility_lw_textbox,
				angspeed,
				startx, starty,
				{ 
					xscale: boxw / size,
					yscale: boxh / size
				}
			);
		}
	}
}