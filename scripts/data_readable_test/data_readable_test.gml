function TestReadable() : Readable("read/test") constructor {
	typer = new Typer({
		sounds: [
			snd_text_boingus_1,
			snd_text_boingus_2,
			snd_text_boingus_3
		]
	});

	interactions = {
		normal: [
			[
				new Message(lines.normal[0][0]),
				new Message(lines.normal[0][1].main, noone, [
					new MiniMessage(lines.normal[0][1].mini[0], spr_text_susie_annoyed)
				]),
			],
			[
				new Message(lines.normal[1][0]),
				new Message(lines.normal[1][1])
			],
			[
				new Message(lines.normal[2][0]),
				new Message(lines.normal[2][1])
			],
			[
				new Message(lines.normal[3][0]),
				new ChoiceMessage([
					new Choice(lines.normal[3][1].choices[0], tuple(1, 0), function () {
						text_display([
							new Message(lines.normal[3][1].responses[0])
						])
					}),
					new Choice(lines.normal[3][1].choices[1], tuple(1, 2), function () {
						text_display([
							new Message(lines.normal[3][1].responses[1])
						])
					})
				])
			]
		],
		alt: [
			[
				new Message(lines.alt[0][0].main, noone, [
					new MiniMessage(lines.alt[0][0].mini[0], spr_text_susie_excited),
				]),
				new Message("", noone, [
					new MiniMessage(lines.alt[0][1].mini[0], spr_text_susie_annoyed, tuple(2, 1)),
					new MiniMessage(lines.alt[0][1].mini[1])
				]),
				new Message(lines.alt[0][2]),
				new Message(lines.alt[0][3])
			]
		]
	}
}