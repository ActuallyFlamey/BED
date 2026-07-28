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
		text_sound(curr.typer);

	if (skippable && skip)
		char = textlen;
}
else if (cont)
	next();