var partycharas = tag_get_asset_ids(["character", "party"], asset_object);

var ctx = { members };
with (ctx) array_foreach(partycharas, function (chara) {
	var instance = instance_find(chara, 0);
	
	if (instance != noone)
		array_insert(members, min(instance.party_priority, array_length(members)), instance);
})

struct_foreach(controllers, function (mode, cont) {
	cont.init();
})