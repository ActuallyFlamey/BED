event_inherited();

text_args.speaker = id;

interact = function () {
	if (interact_alt() == true) return;

	var index = clamp(interacted, 0, array_length(data.interactions.normal) - 1);
	text_display(data.interactions.normal[index], text_args);

	interacted++;
}

interact_alt = function () {
	return false;
}