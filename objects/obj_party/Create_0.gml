controllers = {
	rpg: new RPGController(id)
}

controller = set_controller();

function set_controller() {
	switch (global.gpmode) {
		case GAMEPLAY_MODE.RPG:
			return controllers.rpg;
	}
}
