package;

import flixel.FlxGame;
import openfl.display.Sprite;
import states.InitState;

class Main extends Sprite
{
	public function new()
	{
		#if debug
		trace("Lorem Ipsum");
		#end
		super();
		addChild(new FlxGame(0, 0, InitState));
	}
}
