function Readable(_id) constructor {
	readable_id = _id;
	
	typer = global.typers.generic;

	lines = [];
	interactions = [];
}

function TestReadable() : Readable("read/test") constructor {
	typer = global.typers.generic;
	lines = get_line($"data/{readable_id}");

	interactions = [
		[
			new Message(lines[0][0]),
			new Message(lines[0][1], noone, [
				new Message(lines[0][2][0], spr_text_susie_excited)
			]),
		],
		[
			new Message(lines[1][0]),
			new Message(lines[1][1])
		],
		[
			new Message(lines[2][0]),
			new Message(lines[2][1])
		]
	]
}