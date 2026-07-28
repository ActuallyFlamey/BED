/// @desc Get a real value of a key in an opened save file.
/// @param {String} sect Section where the key is located.
/// @param {String} key The key for the value.
/// @param {SAVE_TYPE.SAVE_TYPE} type [Optional] The type from the SAVE_TYPE enum. Defaults to REAL.
/// @returns {Any | undefined} Requested data.
function get_save(sect, key, type = SAVE_TYPE.REAL) {
    var value = type == SAVE_TYPE.REAL ? ini_read_real(sect, key, -1) : ini_read_string(sect, key, "err");
    
    return value == -1 || value == "err" ? undefined : value;
}

/// @desc Get a real value of a key in a specified save file.
/// @param {String} file Save file name/path to get the key from.
/// @param {String} sect Section where the key is located.
/// @param {String} key The key for the value.
/// @param {SAVE_TYPE.SAVE_TYPE} type [Optional] The type from the SAVE_TYPE enum. Defaults to REAL.
/// @returns {Any | undefined} Requested data.
function get_save_oc(file, sect, key, type = SAVE_TYPE.REAL) {
	if (!file_exists(file))
		return undefined;
		
	ini_open(file);
    var value = get_save(sect, key, type);
    ini_close();
    
    return value;
}

/// @desc Sets a value for a key in an opened save file.
/// @param {String} sect Section where the key is located.
/// @param {String} key The key to set.
/// @param {Any} value The value for the key.
function set_save(sect, key, value) {
    if (typeof(value) == "Real")
		ini_write_real(sect, key, value)
	else
		ini_write_string(sect, key, value);
}

/// @desc Sets a value for a key in a specified save file.
/// @param {String} file Save file name/path to set the key in.
/// @param {String} sect Section where the key is located.
/// @param {String} key The key to set.
/// @param {Any} value The value for the key.
function set_save_oc(file, sect, key, value) {
    if (!file_exists(file))
        return;
    
    ini_open(file);
    if (typeof(value) == "Real")
		ini_write_real(sect, key, value)
	else
		ini_write_string(sect, key, value);
    ini_close();
}