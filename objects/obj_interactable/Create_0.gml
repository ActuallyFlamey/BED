interacted = 0;

next_alt = -1;
interacted_alts = [];

interact = function () {
	if (interact_alt(next_alt)) return;

	interacted++;
}

interact_alt = function (alt) {
	if (alt == -1) return false;
	
	global.speaker = id;
	text_display(data.interactions.alt[alt], text_args);
	
	next_alt = -1;
	return true;
}