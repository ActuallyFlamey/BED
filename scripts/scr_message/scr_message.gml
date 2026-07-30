/// @desc Text data.
/// @param {String} _line The message line to write.
/// @param {Asset.GMSprite} _portrait [Optional] The portrait to display. Default is `noone`.
/// @param {Struct.MiniMessage} _minimsgs [Optional] Mini-messages to append.
function Message(_line, _portrait = noone, _minimsgs = []) constructor {
	line = _line;
	portrait = _portrait;
	minimsgs = _minimsgs;
}

/// @desc Tiny message data.
/// @param {String} _line The message line to write.
/// @param {Asset.GMSprite} _portrait [Optional] The portrait to display. Default is `noone`.
/// @param {Array} _coords [Optional] The coordinates in the MiniMessage grid. Default is `[0, 0]`.
function MiniMessage(_line, _portrait = noone, _coords = [0, 0],) constructor {
	line = _line;
	portrait = _portrait;
	coords = _coords;
}

/// @desc Creates a textbox and displays a series of messages.
/// @param {Array} messages An array of Message instances.
/// @param {Struct} args [Optional] Additional arguments for the textbox.
function text_display(messages, args = {}) {
	text_display_at(messages, -1, -1, args);
}

/// @desc Creates a text writer and displays a series of messages.
/// @param {Array} messages An array of Message instances.
/// @param {Real} x The X position to draw the text at.
/// @param {Real} y The Y position to draw the text at.
/// @param {Struct} args [Optional] Additional arguments for the textbox.
function text_display_at(messages, x, y, args = {}) {
	if (instance_exists(obj_text))
		instance_destroy(obj_text);
		
	args.messages = messages;
	
	instance_create_depth(x, y, -1000, obj_text, args);
}