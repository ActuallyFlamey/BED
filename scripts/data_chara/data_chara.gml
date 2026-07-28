function Character(_id) constructor {
	chara_id = _id;
	chara_id_alt = string_replace_all(chara_id, "/", "_");
	
	situation = "normal";
	
	sprites = {};
	
	static populate_sprites = function () {
		var all_sprites = asset_get_ids(asset_sprite);

		var ctx = { sprites, chara_id_alt };
		with (ctx) array_foreach(all_sprites, function (sprite) {
			var name = string_trim_start(sprite_get_name(sprite), ["spr_"]);
			
			if (string_starts_with(name, chara_id_alt)) {
				var split = string_split(string_trim_start(name, [chara_id_alt + "_"]), "_");
				
				var final = array_pop(split);
				
				var path = struct_path(sprites, string_join_ext("/", split));
				path[$ final] = sprite;
			}
		})
	}
	
	populate_sprites();
}