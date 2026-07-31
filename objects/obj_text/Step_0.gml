var curr = messages[page];
var textlen = string_length(curr.line);

var cont = btncheck_pressed("confirm");
var skip = btncheck_pressed("cancel");
var bigskip = btncheck("menu");

if (skippable && bigskip) next();
else if (char < textlen) {
	if (wait_timer <= 0) {
		var oldfloor = floor(char);
		char += 30 * speaker.data.typer.speed / global.main.speed;
		var newfloor = floor(char);

		if (newfloor > oldfloor) {
			var currchar = string_char_at(curr.line, newfloor);
			
			var ctx = { text: id, advance: 0 }
			with (ctx) advance = check_command(curr.line, newfloor, function (cmd, args) {
				switch (cmd) {
					case "w":
						text.wait_timer = real(args[0]) * global.main.speed / 5;
						break;
					case "s":
						var spr = asset_get_index(args[0]);
						
						if (spr != -1) {
							var tgt = text.speaker;
							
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
			});
			
			char += ctx.advance;
			if (ctx.advance > 0) exit;

			if (!char_is_punctuation(currchar))
				text_sound(speaker.data.typer);
		}
	} else wait_timer--;

	if (skippable && skip)
		char = textlen;
}
else if (cont) next();
else {
	if (auto_next_timer != undefined) {
		if (auto_next_timer > 0) auto_next_timer--;
		else next();
	};
}