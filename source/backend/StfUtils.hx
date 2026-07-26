package backend;

import flixel.FlxG;

class StfUtils
{
	public static inline function chooseBetween(strArray:Array<String>):String
	{
		return FlxG.random.getObject(strArray);
	}
}
