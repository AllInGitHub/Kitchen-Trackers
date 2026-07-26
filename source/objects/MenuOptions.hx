package objects;

import flixel.FlxG;
import flixel.input.keyboard.FlxKey;
import flixel.text.FlxText;

class MenuOptions
{
	var texts:Array<FlxText> = [];

	public var items(default, null):Array<String> = [];
	public var itemBehaviors(default, null):Array<Void->Void> = [];
	public var selected(default, null):Int = 0;

	public var seperatorUnit(default, null):SepUnit;
	public var seperatorValue(default, null):Float;
	public var selectionType(default, null):SelType;
	public var selectBack(default, null):String;
	public var selectFront(default, null):String;

	public var x:Float = 0;
	public var y:Float = 0;
	public var font:String;

	/**
	 * Prepares a list of texts to be displayed on screen as options
	 * @param Items What options to use
	 * @param behavoirs How the options
	 * @param selBack What character is used for the primay selector
	 * @param selFront Diddo, but for the secondary selector
	 * @param sepVal How much to seperate options
	 * @param sepUnit 
	 * @param selType 
	 */
	public function new(Items:Array<String>, behavoirs:Array<Void->Void>, selBack:String = ">", selFront:String = "<", sepVal:Float = 1, sepUnit:SepUnit = LF,
			selType:SelType = PREFIX)
	{
		items = Items;
		itemBehaviors = behavoirs;

		seperatorUnit = sepUnit;
		seperatorValue = sepVal;
		selectBack = selBack;
		selectFront = selFront;
		selectionType = selType;

		if (sepUnit == LF)
		{
			var temp = '\n';
			for (_ in 1...Std.int(sepVal))
				temp += '\n';
			texts = [new FlxText(0, 0, 0, items.join(temp))];
		}

		for (i in 0...items.length)
		{
			if (sepUnit != PX)
				break;
			texts.push(new FlxText(0, 0, 0, items[i]));
		}
	}

	public function update()
	{
		switch (selectionType)
		{
			case PREFIX, SUFFIX, PREFIX_SUFFIX:
				var prefix:String = selectBack;
				var suffix:String = selectFront;

				if (selectionType.match(SUFFIX))
					prefix = "";
				else if (selectionType.match(PREFIX))
					suffix = "";

				texts[0].text = "";
				if (seperatorUnit == LF)
				{
					for (i => item in items)
					{
						texts[0].setPosition(this.x, this.y);
						if (i == selected)
							texts[0].text += prefix + item + suffix;
						else
							texts[0].text += item;
						for (_ in 0...Std.int(seperatorValue))
							texts[0].text += '\n';
					}
				}
				else
				{
					for (i => text in texts)
					{
						text.setPosition(this.x, this.y + seperatorValue * i);
						if (i == selected)
							texts[i].text += prefix + items[i] + suffix;
						else
							texts[i].text += items[i];
					}
				}
			case TEXTBEHIND, TEXTFRONT, TEXTBEHIND_FRONT:
		}
		for (i => text in texts)
		{
			text.font = this.font;
		}
		for (text in texts)
			text.update(FlxG.elapsed);
	}

	public function select(id:Int)
	{
		return selected = id;
	}

	public function draw()
	{
		for (text in texts)
			text.draw();
	}

	public function selection(upKeys:Array<FlxKey>, downKeys:Array<FlxKey>, okKeys:Array<FlxKey>)
	{
		if (FlxG.keys.anyJustPressed(upKeys))
		{
			FmodManager.PlaySoundOneShot(FmodSFX.MenuScroll);
			if (selected == 0)
				select(items.length - 1);
			else
				selected--;
		}
		else if (FlxG.keys.anyJustPressed(downKeys))
		{
			FmodManager.PlaySoundOneShot(FmodSFX.MenuScroll);
			if (selected == items.length - 1)
				select(0);
			else
				selected++;
		}
		else if (FlxG.keys.anyJustPressed(okKeys))
		{
			FmodManager.PlaySoundOneShot(FmodSFX.MenuConfirm);
			this.itemBehaviors[selected]();
		}
	}
}

enum SepUnit
{
	LF;
	PX;
}

enum SelType
{
	PREFIX;
	SUFFIX;
	PREFIX_SUFFIX;
	TEXTBEHIND;
	TEXTFRONT;
	TEXTBEHIND_FRONT;
}
