function Readable(_id) constructor {
	readable_id = _id;
	
	typer = global.typers.generic;

	lines = [];
	interactions = {};
}

function TestReadable() : Readable("read/test") constructor {
	typer = new Typer({
		sounds: [
			snd_text_boingus_1,
			snd_text_boingus_2,
			snd_text_boingus_3
		]
	});
	lines = get_line($"data/{readable_id}");

	interactions = {
		normal: [
			[
				new Message(lines.normal[0][0]),
				new Message(lines.normal[0][1], noone, [
					new MiniMessage(lines.normal[0][2][0], spr_text_susie_annoyed)
				]),
			],
			[
				new Message(lines.normal[1][0]),
				new Message(lines.normal[1][1])
			],
			[
				new Message(lines.normal[2][0]),
				new Message(lines.normal[2][1])
			]
		],
		alt: [
			[
				new Message(lines.alt[0][0], noone, [
					new MiniMessage(lines.alt[0][1][0], spr_text_susie_excited),
				]),
				new Message("", noone, [
					new MiniMessage(lines.alt[0][2][0], spr_text_susie_annoyed, [2, 1]),
					new MiniMessage(lines.alt[0][2][1])
				]),
				new Message(lines.alt[0][3]),
				new Message(lines.alt[0][4])
			]
		]
	}
}