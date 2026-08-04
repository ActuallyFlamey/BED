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
				new Message(lines.normal[0][1], noone, [
					new MiniMessage(lines.normal[0][2][0], spr_text_susie_annoyed)
				]),
				new ChoiceMessage([
					new Choice("Test1", tuple(1, 0), function () {
						text_display([
							new Message("* Chose Test1!")
						])
					}),
					new Choice("Test2", tuple(1, 2), function () {
						text_display([
							new Message("* Chose Test2!")
						])
					}),
					new Choice("Test3", tuple(0, 1), function () {
						text_display([
							new Message("* Chose Test3!")
						])
					})
				])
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
					new MiniMessage(lines.alt[0][2][0], spr_text_susie_annoyed, tuple(2, 1)),
					new MiniMessage(lines.alt[0][2][1])
				]),
				new Message(lines.alt[0][3]),
				new Message(lines.alt[0][4])
			]
		]
	}
}