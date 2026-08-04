event_inherited();

interact = function () {
	if (interact_alt(next_alt)) return;
	
	global.speaker = id;

	var index = clamp(interacted, 0, array_length(data.interactions.normal) - 1);
	text_display(data.interactions.normal[index], text_args);

	interacted++;
}