event_inherited();

interact_alt = function (alt) {
	switch (alt) {
		case -1: return false;
		case 0:
			text_display(data.interactions.alt[alt], text_args);
			break;
	}
	
	next_alt = -1;
	return true;
}

global.events.once("obj_interact_goup:wentup", function () { next_alt = 0; })