/// @desc Plays a text blip.
/// @param {Struct.Typer} typer The Typer instance to play the sound for.
function text_sound(typer) {
	var i = irandom_range(0, array_length(typer.sounds) - 1);
	audio_play_sound(typer.sounds[i], 10, false, global.main.volume.sfx / 100, 0, typer.pitch);
}