function RPGController(_party) : OverworldController(_party, GAMEPLAY_MODE.RPG) constructor {
	run = false;
	is_fast = false;
	runtime = 0;
	
	static movement_formula = function (mov) { return mov * (60 / global.main.speed) * global.speed_mul.rpg * speed_mul(); }
	static speed_mul = function () { return 1 + (run ? 2 : 0) + (is_fast ? 0.5 : 0); }
	
	static set_sprites = function (chara, state = self) {
		if (is_moving) {
			chara.image_speed = 1 + run + is_fast;
		
			if      (state.inputx > 0) chara.sprite_index = chara.data.sprites.rpg[$ chara.data.situation].r;
			else if (state.inputx < 0) chara.sprite_index = chara.data.sprites.rpg[$ chara.data.situation].l;
			else if (state.inputy > 0) chara.sprite_index = chara.data.sprites.rpg[$ chara.data.situation].d;
			else if (state.inputy < 0) chara.sprite_index = chara.data.sprites.rpg[$ chara.data.situation].u;
		} else {
			chara.image_speed = 0;
			chara.image_index = 0;
		}
		
		chara.depth = -chara.y;
	}
	
	static get_facing_direction = function () {
		var side = array_last(string_split(sprite_get_name(party.members[0].sprite_index), "_"));
		
		switch (side) {
			case "u":
				return 90;
			case "l":
				return 180;
			case "r":
				return 0;
			case "d":
				return 270;
		}
	}
	
	static check_interaction = function (chara) {
		if (btncheck_pressed("confirm")) {
			var dir = get_facing_direction();
			var dist = 64;
			
			var checkx = chara.x - 12 + lengthdir_x(dist, dir);
			var checky = chara.y - 12 + lengthdir_y(dist, dir);
			var checkpad = 20;
			
			var readable = collision_rectangle(
				checkx - checkpad, checky - checkpad,
				checkx + checkpad, checky + checkpad,
				obj_readable,
				false, true
			);
			
			if (readable != noone) {
				var index = clamp(readable.interacted, 0, array_length(readable.data.interactions) - 1);
				text_display(readable.data.interactions[index], { speaker: readable });
				readable.interacted++;
			}
		}
	}
	
	static step = function () {
		inputx = btncheck("right") - btncheck("left");
		inputy = btncheck("down") - btncheck("up");
		is_moving = inputx != 0 || inputy != 0;
		
		if (global.movelock) {
			is_moving = false; 
		}
		
		since_input = is_moving ? since_input + 1 : 0;
		
		run = btncheck("cancel") ^ global.main.autorun;
		runtime = run && is_moving ? runtime + 1 : 0;
		is_fast = runtime > global.main.speed;
		
		var leader = party.members[0];

		if (!global.movelock) {
			check_interaction(leader);
			
			if (is_moving) {
				var startpos = { x: leader.x, y: leader.y };

				movx = movement_formula(inputx);
				movy = movement_formula(inputy);
			
				set_sprites(leader);
			
				for (var i = 0; i < array_length(party.collisions); i++)
					check_collisions(leader, party.collisions[i].object, party.collisions[i].callback);
			
				leader.x += movx;
				leader.y += movy;
			
				var substeps = speed_mul();
				for (var i = 1; i <= substeps; i++) {
					var interpolx = lerp(startpos.x, leader.x, i / substeps);
					var interpoly = lerp(startpos.y, leader.y, i / substeps);
				
					write_history(leader, self, { x: interpolx, y: interpoly });
				}
			
				clean_history();
			} else set_sprites(leader);
		} else set_sprites(leader);
		
		for (var i = 1; i < array_length(party.members); i++) {
			var member = party.members[i];
			var frame = gap * i;
			
			if (frame < array_length(history)) {
				var frame_state = history[frame];
				
				member.x = frame_state.x;
				member.y = frame_state.y;
				
				set_sprites(member, frame_state);
			} else if (!is_moving) {
				set_sprites(member);
			}
		}
	}
}