/// @desc Text data.
/// @param {String} _line The message line to write.
/// @param {Struct.Typer} _typer [Optional] The typer to use. Default is `global.typers.generic`.
/// @param {Asset.GMSprite} _portrait [Optional] The portrait to display. Default is `noone`.
function Message(_line, _typer = global.typers.generic, _portrait = noone) constructor {
	line = _line;
	typer = _typer;
	portrait = _portrait;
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