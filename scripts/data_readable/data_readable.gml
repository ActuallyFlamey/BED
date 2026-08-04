function Readable(_id) constructor {
	readable_id = _id;
	
	typer = global.typers.generic;

	lines = get_line($"data/{readable_id}");
	interactions = {};
}