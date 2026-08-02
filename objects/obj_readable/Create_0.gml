event_inherited();

text_args.speaker = id;

interact = function () {
	if (interact_alt(next_alt)) return;

	var index = clamp(interacted, 0, array_length(data.interactions.normal) - 1);
	text_display(data.interactions.normal[index], text_args);

	interacted++;
}