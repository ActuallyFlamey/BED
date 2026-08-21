var curr = messages[page];

if (is_instanceof(curr, ChoiceMessage)) {
	choice_display(curr.choices, tuple(1, 1));
	exit;
}

var textlen = string_length(curr.line);

var cont = btncheck_pressed("confirm");
var skip = btncheck_pressed("cancel");
var bigskip = btncheck("menu");

if (skippable && bigskip) {
	run_remaining_commands();
	next();
}
else if (char < textlen) {
	if (wait_timer <= 0) {
		var oldfloor = floor(char);
		char += timediv(30) * global.speaker.data.typer.speed;
		var newfloor = floor(char);

		if (newfloor > oldfloor) {
			var currchar = string_char_at(curr.line, newfloor);
			
			var ctx = { text: id, advance: 0 }
			with (ctx) advance = check_command(curr.line, newfloor, function (cmd, args) {
				text.run_command(cmd, args, false);
			});
			
			char += ctx.advance;
			if (ctx.advance > 0) exit;

			if (!char_is_punctuation(currchar))
				text_sound(global.speaker.data.typer);
		}
	} else wait_timer--;

	if (skippable && skip) {
		run_remaining_commands();
		char = textlen;
	}
}
else if (cont) next();
else {
	if (auto_next_timer != undefined) {
		if (auto_next_timer > 0) auto_next_timer--;
		else next();
	};
}