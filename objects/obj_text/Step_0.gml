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
			
			switch (currchar) {
				case "^":
					var mul = real(string_char_at(curr.line, newfloor + 1));
				
					wait_timer = mul * global.main.speed / 5;
					char++;
					exit;
				case "\\":
					char += 2;
					exit;
				case "@":
					var close_bracket = string_pos_ext("]", curr.line, newfloor + 1);
					
					if (close_bracket > 0) {
						var cmd = string_char_at(curr.line, newfloor + 1);
						var name = string_copy(curr.line, newfloor + 3, close_bracket - newfloor - 3);
						var asset = asset_get_index(name);
						
						if (asset != -1) {
							switch (cmd) {
								case "s":
									speaker.sprite_index = asset;
									break;
								case "a":
									audio_play_sound(asset, 20, false, global.main.volume.sfx / 100);
									break;
							}
						}

						char += close_bracket - newfloor;
					} else char++;
					
					exit;
			}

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