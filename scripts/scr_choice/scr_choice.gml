enum CHOICE_POS {
	EMPTY = 0,
	CHOICE = 1,
	START = 2,
	STARTCHOICE = 3
}

/// @desc Choice data.
/// @param {String} _line The choice line to write.
/// @param {Struct.Tuple} _coords The coordinates of this choice in the map.
/// @param {Function} _callback The choice callback.
function Choice(_line, _coords, _callback) constructor {
	line = _line;
	coords = _coords;
	callback = _callback;
}

/// @desc Details a mapped Choice.
/// @param {Struct.Choice} _data Choice data.
/// @param {CHOICE_POS.CHOICE_POS} _value The value of the position.
function MappedChoice(_data = undefined, _value = CHOICE_POS.EMPTY) constructor {
	data = _data;
	value = _value;
}

/// @desc Creates a choicer box with your given choices.
/// @param {Array} choices An array of Choice instances.
/// @param {Struct.Tuple} startpos [Optional] The SOUL start position. Default is `(1, 1)`.
/// @param {Struct} args [Optional] Additional arguments for the choicer.
function choice_display(choices, startpos = tuple(1, 1), args = {}) {
	choice_display_at(choices, -1, -1, startpos, args);
}

/// @desc Creates a choicer with your given choices.
/// @param {Array} choices An array of Choice instances.
/// @param {Real} x The X position to draw the choicer at.
/// @param {Real} y The Y position to draw the choicer at.
/// @param {Struct.Tuple} startpos [Optional] The SOUL start position. Default is `(1, 1)`.
/// @param {Struct} args [Optional] Additional arguments for the choicer.
function choice_display_at(choices, x, y, startpos = tuple(1, 1), args = {}) {
	instance_destroy_if_exists(obj_choice, obj_text);
	
	args.choices = choices;
	args.startpos = startpos;
	
	instance_create_depth(x, y, -1000, obj_choice, args);
}