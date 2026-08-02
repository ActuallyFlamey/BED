interacted = 0;

next_alt = -1;
interacted_alts = [];

interact = function () {
	if (interact_alt(next_alt)) return;

	interacted++;
}

interact_alt = function (alt) { return false; }