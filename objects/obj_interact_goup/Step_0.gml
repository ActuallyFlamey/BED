event_inherited();

if (interacted >= 1) {
	sprite_index = spr_chara_dw_noelle_rpg_normal_u;
	image_speed = 1;
	global.ephemerals.wentup = true;
	y -= 120 / global.main.speed;
}