package states;

import flixel.FlxG;
import flixel.FlxState;
import haxefmod.FmodManager;

class InitState extends FlxState
{
	override function create()
	{
		trace("Inttializing FMOD sound system...");
		FmodManager.Initialize();
		FlxG.mouse.visible = false;
		super.create();
	}

	override function update(elapsed:Float)
	{
		// If initalized succesfully, done
		if (FmodManager.IsInitialized())
			FlxG.switchState(new TitleState());
		super.update(elapsed);
	}
}
