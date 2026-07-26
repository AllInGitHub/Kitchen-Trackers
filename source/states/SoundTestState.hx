package states;

import flixel.FlxG;
import flixel.addons.ui.FlxUIDropDownMenu;
import flixel.addons.ui.FlxUIState;
import flixel.addons.ui.FlxUIText;
import flixel.ui.FlxButton;

class SoundTestState extends FlxUIState
{
	// Music tracks
	static var tracks:Array<String> = [
		FmodSongs.WelcomeToTheKitchen,
		FmodSongs.TodaysMusicalMenu,
		FmodSongs.TildearrowTriumph
	];
	static var trackPathNameMap:Map<String, String> = [
		FmodSongs.TodaysMusicalMenu => "Today's Musical Menu",
		FmodSongs.TildearrowTriumph => "tildearrow triumph",
		FmodSongs.WelcomeToTheKitchen => "Welcome To The Kitchen",
	];

	var currTrackID:Int = 0;
	var trackNameTXTy:Float = 0;

	var trackNameTxt:FlxUIText;
	var trackSelect:FlxUIDropDownMenu;
	var trackPlayButton:FlxButton;

	override function create()
	{
		FlxG.mouse.visible = true;
		trackNameTxt = new FlxUIText(0, 0, FlxG.width, '', 32);
		trackNameTxt.alignment = CENTER;
		trackNameTxt.screenCenter(Y);
		trackNameTxt.font = "assets/data/joystix monospace.otf";
		trackNameTXTy = trackNameTxt.y;

		trackSelect = new FlxUIDropDownMenu(-1, trackNameTxt.y + 50, FlxUIDropDownMenu.makeStrIdLabelArray(getTrackNames(), true), s ->
		{
			FmodManager.PlaySoundOneShot(FmodSFX.MenuScroll);
			currTrackID = Std.parseInt(s);
		});
		trackSelect.screenCenter(X);

		trackPlayButton = new FlxButton(-1, trackSelect.y + 25, "Play", () ->
		{
			FmodManager.PlaySoundOneShot(FmodSFX.MenuScroll);
			if (trackPlayButton.text == "Play")
			{
				trackPlayButton.text = "Stop";
				FmodManager.PlaySong(tracks[currTrackID]);
				trace(FmodManager.GetCurrentSongPath());
			}
			else if (trackPlayButton.text == "Stop")
			{
				trackPlayButton.text = "Play";
				if (FlxG.keys.pressed.SHIFT)
					FmodManager.StopSongImmediately();
				else
					FmodManager.StopSong();
			}
		});
		trackPlayButton.screenCenter(X);

		add(trackNameTxt);
		add(trackPlayButton);
		add(trackSelect);
		super.create();
	}

	override function update(elapsed:Float)
	{
		trackNameTxt.text = '${currTrackID + 1}. ${trackPathNameMap[tracks[currTrackID]]}';
		trackNameTxt.y = trackNameTXTy - (trackNameTxt.height - trackNameTxt.size);
		FmodManager.Update();
		if (FlxG.keys.justPressed.SPACE)
			trackPlayButton.onUp.fire();
		super.update(elapsed);
	}

	override function destroy()
	{
		FlxG.mouse.visible = false;
		super.destroy();
	}

	function getTrackNames():Array<String>
	{
		var result:Array<String> = [];

		for (i in tracks)
		{
			result.push(trackPathNameMap[i]);
		}
		return result;
	}
}
