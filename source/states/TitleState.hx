package states;

import backend.ClientPrefs;
import flixel.FlxG;
import flixel.FlxState;
// import haxefmod.flixel.FmodFlxUtilities;
import objects.MenuOptions;

class TitleState extends FlxState
{
	var options:MenuOptions;

	override function create()
	{
		FmodManager.PlaySong(FmodSongs.WelcomeToTheKitchen);
		options = new MenuOptions([
			"Play",
			"Settings",
			#if debug
			"Map Editor (DEBUG)", "Save Editor (DEBUG)",
			#end
			"Sound Test",
			"Exit"
		], [
			() -> {},
			() -> {},
			#if debug
			() -> {}, () -> {},
			#end
			() ->
			{
				// FmodFlxUtilities.TransitionToStateAndStopMusic(new SoundTestState());
				FmodManager.StopSong();
				FlxG.switchState(new SoundTestState());
			},
			() ->
			{
				ClientPrefs.saveAll();
				#if sys
				Sys.exit(0);
				#end
			}
		]);
		options.font = "assets/data/joystix monospace.otf";
		options.x = 100;
		options.y = 230;
		@:privateAccess
		if (true)
		{
			options.texts[0].size = 16;
		}
		super.create();
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);
		options.update();
		FmodManager.Update();
		options.selection([W, UP], [S, DOWN], [D, RIGHT, ENTER, Z]);
	}

	override function draw()
	{
		super.draw();
		options.draw();
	}
}
