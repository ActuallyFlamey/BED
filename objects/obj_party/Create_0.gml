global.party = id;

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

collisions = [
	{
		object: obj_solid,
		callback: collision_wall_cb
	}
]

function collision_wall_cb(inst, args) {
	if (place_meeting(x + args.movx, y, inst.object_index)) {
		var sx = sign(args.movx);
		var dist = 0;
		
		while (!place_meeting(x + dist + sx, y, inst.object_index)) {
			dist += sx;
		}

		args.movx = dist;
	}
	
	if (place_meeting(x, y + args.movy, inst.object_index)) {
		var sy = sign(args.movy);
		var dist = 0;
		
		while (!place_meeting(x, y + dist + sy, inst.object_index)) {
			dist += sy;
		}

		args.movy = dist;
	}
}