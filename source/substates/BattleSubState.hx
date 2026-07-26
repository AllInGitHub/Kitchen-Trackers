package substates;

#if CHARS
import backend.RPGCharacterData.RPGEnemy;
import flixel.FlxG;
import flixel.addons.ui.FlxUISubState;
import flixel.util.FlxColor;

class BattleSubState extends FlxUISubState
{
	public static var system:BattleSystem;

	override function create()
	{
		super.create();
	}

	public function new(troop:Array<RPGEnemy>)
	{
		super();
		RPGEnemy.troop = troop;
		bgColor = switch (system)
		{
			case UNDERTALE, MOTHER1, GAMINGERA: FlxColor.BLACK;
			case _: FlxColor.TRANSPARENT;
		}
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);
	}

	override function destroy()
	{
		@:privateAccess
		for (enemy in RPGEnemy.troop)
		{
			if (enemy.isWeak)
			{
				enemy = null;
			}
		}
		super.destroy();
	}
}

enum BattleSystem
{
	UNDERTALE;
	DELTARUNE;
	MOTHER1;
	EARTHBOUND;
	MOTHER3;
	GAMINGERA;
	RPGMAKERMV;
}
#end
