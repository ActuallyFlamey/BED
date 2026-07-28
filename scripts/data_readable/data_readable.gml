function Readable(_id) constructor {
	readable_id = _id;
	
	typer = global.typers.generic;

	lines = [];
	interactions = [];
}

function TestReadable() : Readable("read/test") constructor {
	typer = new Typer(snd_text_susie);
	lines = get_line($"data/{readable_id}");

	interactions = [
		[
			new Message(lines[0][0], typer, spr_text_susie_excited),
			new Message(lines[0][1], typer, spr_text_susie_unfortunate),
		],
		[
			new Message(lines[1][0], typer, spr_text_susie_annoyed),
			new Message(lines[1][1], typer, spr_text_susie_annoyed)
		],
		[
			new Message(lines[2][0], typer, spr_text_susie_mad),
			new Message(lines[2][1], typer)
		]
	]
}