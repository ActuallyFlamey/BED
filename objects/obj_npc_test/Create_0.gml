event_inherited();

alts = 1;

interact_alt = function () {
	var res = false;

	for (var i = 0; i < alts; i++) {
		switch (i) {
			case 0:
				if (array_contains(interacted_alts, i)) break;
				else if (struct_path(global.ephemerals, "wentup") == true) {
					array_push(interacted_alts, i);
					text_display(data.interactions.alt[i], text_args);
					res = true;
				}
				break;
		}
	}

	return res;
}