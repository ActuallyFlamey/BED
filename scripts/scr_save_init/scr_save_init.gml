/// @desc This function does anything only on the game's first run.
function save_init() {
    ini_open("deltarune.ini");
        
    ini_write_if_not_exists("GENERAL", "LANG", "en");
    ini_write_if_not_exists("GENERAL", "Fullscreen", 0);
	ini_write_if_not_exists("GENERAL", "Volume", 100);
	ini_write_if_not_exists("GENERAL", "AutoRun", 0);
    
    for (var i = 1; i <= global.LATEST_CHAPTER; i++) {
        for (var j = 0; j <= 2; j++) {
            ini_write_if_not_exists("GENERAL", $"Ch{i}", 0);
            ini_write_if_not_exists($"CH{i}", $"Status{j}", 0);
            ini_write_if_not_exists($"CH{i}", $"Ura{j}", 0);
        }
    }
    
    ini_close();
    
    ini_open("controls.ini");
    
    ini_write_if_not_exists("Keyboard", "Confirm", ord("Z"));
    ini_write_if_not_exists("Keyboard", "Cancel", ord("X"));
    ini_write_if_not_exists("Keyboard", "Menu", ord("C"));
    ini_write_if_not_exists("Keyboard", "Up", vk_up);
    ini_write_if_not_exists("Keyboard", "Left", vk_left);
    ini_write_if_not_exists("Keyboard", "Right", vk_right);
    ini_write_if_not_exists("Keyboard", "Down", vk_down);
    
    ini_write_if_not_exists("Controller", "Confirm", gp_face1);
    ini_write_if_not_exists("Controller", "Cancel", gp_face2);
    ini_write_if_not_exists("Controller", "Menu", gp_face4);
    ini_write_if_not_exists("Controller", "Up", gp_padu);
    ini_write_if_not_exists("Controller", "Left", gp_padl);
    ini_write_if_not_exists("Controller", "Right", gp_padr);
    ini_write_if_not_exists("Controller", "Down", gp_padd);
        
    ini_close();
}

/// @desc Writes to an open ini file if data is not found.
/// @param {String} sect Section where the key is located.
/// @param {String} key The key to set.
/// @param {Any} value The value for the key.
function ini_write_if_not_exists(sect, key, value) {
	if (typeof(value) == "Real") {
		var no_data = ini_read_real(sect, key, "err") == "err";
		if (no_data)
			ini_write_real(sect, key, value);
	} else {
		var no_data = ini_read_string(sect, key, "err") == "err";
		if (no_data)
			ini_write_string(sect, key, value);
	}
}