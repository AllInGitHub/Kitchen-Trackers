package backend;

#if CHARS
import backend.RPGCharacterData.RPGCharacterSavedData;
#end
import flixel.FlxG;

class SaveFile
{
	#if CHARS
	public var party:Array<RPGCharacterSavedData>;
	#end

	public function new() {}
}

class ClientPrefs
{
	public static var saveFiles:Array<SaveFile> = [new SaveFile(), new SaveFile(), new SaveFile()];

	public static function setup()
	{
		// .DS_Store
	}

	public static function saveAll()
	{
		for (i in 0...saveFiles.length)
		{
			Reflect.setField(FlxG.save.data, 'save$i', saveFiles[i]);
		}
	}

	public static function loadAll()
	{
		for (i in 0...saveFiles.length)
		{
			saveFiles[i] = (Reflect.field(FlxG.save.data, 'save$i') : SaveFile);
		}
	}

	public static function saveOne(save:Int)
	{
		Reflect.setField(FlxG.save.data, 'save$save', saveFiles[save]);
	}

	public static function loadOne(save:Int)
	{
		saveFiles[save] = (Reflect.field(FlxG.save.data, 'save$save') : SaveFile);
	}

	public static function wipeAll():Bool
	{
		for (i in 0...saveFiles.length)
		{
			saveFiles[i] = new SaveFile();
		}
		return FlxG.save.erase();
	}

	public static function wipeOne(save:Int):Bool
	{
		saveFiles[save] = new SaveFile();
		return true;
	}
}
