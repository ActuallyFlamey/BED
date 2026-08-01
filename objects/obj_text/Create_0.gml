page = 0;
char = 0;
mini_anim = 0;

wait_timer = 0;
auto_next_timer = auto_next_secs != -1 ? auto_next_secs * global.main.speed : undefined;

margin = 28;

boxw = boxw == -1 ? 1024 - (margin * 2) : boxw;
boxh = boxh == -1 ? 768 / (10 / 3) : boxh;

var unset = x == -1 && y == -1;
var ycalc = display_get_gui_height() - boxh - speaker.y;
startx = unset ? (display_get_gui_width() - boxw) / 2 : x;
starty = unset ? (box && ycalc >= 0 ? display_get_gui_height() - boxh - (margin / 2) : margin / 2) : y;

textx = startx + (box * 40);
texty = starty + (box * 36);

if (lock_movement)
	global.movelock = true;
	
next = function () {
	page++;
	char = 0;
	mini_anim = 0;
	
	if (auto_next_timer != undefined)
		auto_next_timer = auto_next_mul * global.main.speed;
	
	textx = startx + (box * 40);
	
	if (page >= array_length(messages))
		instance_destroy();
}

run_command = function (cmd, args, instant) {
	switch (cmd) {
		case "w":
			if (!instant)
				wait_timer = real(args[0]) * global.main.speed / 5;
			break;
		case "s":
			var spr = asset_get_index(args[0]);
			
			if (spr != -1) {
				var tgt = speaker;
				
				if (array_length(args) > 1) {
					var finder = instance_find(asset_get_index(args[1]), 0);
					if (finder != noone) tgt = finder;
				}
				
				tgt.sprite_index = spr;
			}
			
			break;
		case "a":
			var aud = asset_get_index(args[0]);
			
			if (aud != -1) {
				var offset = array_get_index(args, 1);
				var pitch = array_get_index(args, 2);
				
				audio_play_sound(
					aud, 20, false,
					global.main.volume.sfx / 100,
					offset == -1 ? 0 : offset,
					pitch == -1 ? 1 : pitch
				);
			}
			
			break;
	}
}

run_remaining_commands = function () {
	var line = messages[page].line;
	if (char >= string_length(line)) return;
	
	var i = max(1, floor(char));
	while (i <= string_length(line)) {
		var ctx = { text: id, advance: 0 };
		with (ctx) advance = check_command(line, i, function (cmd, args) {
			text.run_command(cmd, args, true);
		});
		
		i += ctx.advance > 0 ? ctx.advance : 1;
	}
}