function GameplayController() constructor {
	inputx = 0;
	inputy = 0;
	is_moving = false;
	
	movx = 0;
	movy = 0;
	
	static check_collisions = function (this, object, callback) {
		var args = { movx, movy };

		with (this) {
			var collx = instance_place(x + args.movx, y, object);
			if (collx != noone) 
				callback(collx, args);
			
			var colly = instance_place(x, y + args.movy, object);
			if (colly != noone)
				callback(colly, args);
		}
		
		movx = args.movx;
		movy = args.movy;
	}
}