enum LANGUAGE_TYPE {
	LATIN = 1,
	CJK = 2,
	CYRILLIC = 3,
	UNKNOWN = 0
}

/// @desc Get the type of a language.
/// @param {String} lang Language string.
/// @returns {LANGUAGE_TYPE.LANGUAGE_TYPE} The language type.
function get_lang_type(lang) {
	var type = LANGUAGE_TYPE.UNKNOWN;
	
	var langs = [
		[],
		["en", "it"],
		["ja"],
		["ru"]
	]

	for (var i = 0; i < array_length(langs); i++) {
		if (array_contains(langs[i], lang))
			type = i;
	}
	
	return type;
}

/// @desc Gets the correct font for a language type.
/// @param {String} name Font subname (ex.: "main").
/// @param {LANGUAGE_TYPE.LANGUAGE_TYPE} lang_type Language type.
/// @returns {Struct} The correct font asset and its spacing.
function get_lang_font(name, lang_type) {
	var font = -1;
	
	switch (lang_type) {
		case LANGUAGE_TYPE.LATIN:
			font = asset_get_index("fnt_latin_" + name);
			break;
		case LANGUAGE_TYPE.CJK:
		case LANGUAGE_TYPE.CYRILLIC:
			font = asset_get_index("fnt_cjkc_" + name)
			break;
	}
	
	return font;
}