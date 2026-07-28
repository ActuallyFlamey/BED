var curr = messages[page];
var textlen = string_length(curr.line);

var cont = btncheck("confirm");
var skip = btncheck("cancel");
var bigskip = btncheck("menu");

if (skippable && bigskip)
	next();
else if (char < textlen) {
	char += curr.typer.speed;

	if (!char_is_punctuation(currchar))
		audio_play_sound(curr.typer.sound, 10, false, global.main.volume.sfx / 100, 0, curr.typer.pitch);

	if (skippable && skip)
		char = textlen;
}
else if (cont)
	next();