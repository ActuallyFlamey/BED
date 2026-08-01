enum ITEM_TYPE {
	CONSUMABLE,
	EQUIPPABLE,
	KEY
}

enum ITEM_USE_TARGET {
	PARTY_SINGLE,
	PARTY_ALL,
	ENEMY_SINGLE,
	ENEMY_ALL
}

enum ITEM_USE_CONTEXT {
	BATTLE,
	MENU
}

enum WEAPON_TYPE {
	SWORD,
	AXE,
	SCARF,
	RING,
	OTHER
}

enum WEAPON_CATEGORY {
	NORMAL,
	URA
}

enum ARMOR_CATEGORY {
	NORMAL,
	URA,
	RIBBON,
	BAND,
	MANTLE
}

enum ELEMENT {
	NORMAL,
	DARK,
	STAR,
	ELEC,
	HOLY,
	PUPPET,
	CAT,
	DEATH,
	SCYTHE,
	WATER,
	MOUSE
}

enum SPELL_TYPE {
	HEAL,
	BUSTER,
	SLEEP,
	ICE,
	FIRE
}

enum GAMEPLAY_MODE {
	RPG,
	PLAT,
	CLIMB
}

enum SOUL_MODE {
	RED,
	YELLOW,
	GREEN,
	PURPLE,
	ORANGE,
	BLUE,
	AQUA
}

enum SAVE_TYPE {
	REAL,
	STRING
}

global.CHAPTER = 5;
global.LATEST_CHAPTER = 5;

save_init();

ini_open("deltarune.ini");

var lang = get_save("General", "Language", SAVE_TYPE.STRING);
var lang_type = get_lang_type(lang);

var fpslimit = get_save("General", "FPSLimit");
game_set_speed(fpslimit == 0 ? display_get_frequency() : fpslimit, gamespeed_fps);

global.main = {
	lang,
	lang_type,
	lines: load_lines(lang),
	
	speed: game_get_speed(gamespeed_fps),

	volume: {
		music: get_save("General", "MusicVolume"),
		sfx: get_save("General", "SFXVolume")
	},
	autorun: get_save("General", "AutoRun")
};

global.fonts = {
	main: get_lang_font("main", lang_type),
	main_small: get_lang_font("main_small", lang_type),
	
	opp: get_lang_font("main", lang_type == LANGUAGE_TYPE.LATIN ? LANGUAGE_TYPE.CJK : LANGUAGE_TYPE.LATIN),
	opp_small: get_lang_font("main_small", lang_type == LANGUAGE_TYPE.LATIN ? LANGUAGE_TYPE.CJK : LANGUAGE_TYPE.LATIN),
};

ini_close();

ini_open("devoptions.ini");

var displayw = get_save("Display", "Width");
var displayh = get_save("Display", "Height");
window_set_size(displayw, displayh);

global.main.resolution = { w: displayw, h: displayh };

ini_close();

ini_open("controls.ini");

global.controls = {
	keyboard: {
        confirm: get_save("Keyboard", "Confirm"),
        cancel: get_save("Keyboard", "Cancel"),
        menu: get_save("Keyboard", "Menu"),
        up: get_save("Keyboard", "Up"),
        left: get_save("Keyboard", "Left"),
        right: get_save("Keyboard", "Right"),
        down: get_save("Keyboard", "Down")
    },
    controller: {
        confirm: get_save("Controller", "Confirm"),
        cancel: get_save("Controller", "Cancel"),
        menu: get_save("Controller", "Menu"),
        up: get_save("Controller", "Up"),
        left: get_save("Controller", "Left"),
        right: get_save("Controller", "Right"),
        down: get_save("Controller", "Down")
    }
}

ini_close();

global.save = {};
global.ephemerals = {};

global.typers = {};

global.dark = true;
global.gpmode = GAMEPLAY_MODE.RPG;

global.speed_mul = {
	rpg: 1.5
};
global.movelock = false;