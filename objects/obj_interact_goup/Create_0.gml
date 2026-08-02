event_inherited();

interact = function () {
	sprite_index = spr_chara_dw_noelle_rpg_normal_u;
	image_speed = 3;
	
	global.events.emit($"{object_get_name(object_index)}:wentup");

	interacted++;
}