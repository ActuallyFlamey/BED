function OverworldController(_party, _mode) : GameplayController() constructor {
	party = _party;
	mode = _mode;
	
	gap = global.main.speed;
	history = [];
	
	static init = function () {
		if (array_length(party.members) == 0) return;
		
		var leader = party.members[0];
	
		for (var i = 0; i <= get_max_history(); i++)
			write_history(leader);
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
	
	static get_max_history = function () { return gap * (array_length(party.members) - 1); }
	
	static write_history = function (leader, state = self, overrides = undefined) {
		array_insert(history, 0, {
			x: overrides ? overrides.x : leader.x,
			y: overrides ? overrides.y : leader.y,
			inputx: state.inputx,
			inputy: state.inputy,
			is_moving: state.is_moving,
			run: state.run,
			is_fast: state.is_fast
		});
	}
	
	static clean_history = function () {
		if (array_length(history) > get_max_history() + 1) {
			array_pop(history);
		}
	}
}