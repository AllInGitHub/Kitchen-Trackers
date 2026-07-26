package backend;

#if CHARS
// Character Stuff

/**
 * The character's "data"
 */
typedef RPGCharacterData =
{
	var name:String;
	var skills:Array<RPGSkill>;
	var rpgclass:RPGClass;
	var ?bio:String;
}

/**
 * The character's stats
 */
typedef RPGStats =
{
	var max_hp:Int;
	var max_pp:Int;
	var atk:Int;
	var def:Int;
}

/**
 * The target stat
 */
enum RPGStat
{
	MAX_HP;
	MAX_PP;
	ATK;
	DEF;
}

typedef RPGStatCurve = Map<RPGStat, (lvl:Int) -> Int>;

typedef RPGLostPoints =
{
	var hp:Int;
	var pp:Int;
}

@:noCompletion typedef RPGPoints =
{
	var hp:Int;
	var pp:Int;
}

/**
 * The skill
 */
typedef RPGSkill =
{
	/**
	 * The name of the skill
	 */
	var name:String;

	/**
	 * The skill's element
	 */
	var element:Element;

	/**
	 * The skill's logic
	 * @param user The character who used the skill
	 * @param allyID The chosen ally's ID in `user.getAllies()`
	 * @param enemyID The chosen enemy's ID
	 * @param castByParty `true` if it was cast by a party member
	 */
	var logic:(user:RPGCharacter, allyID:Int, enemyID:Int, castByParty:Bool) -> Void;

	/**
	 * How much PP the skill costs
	 */
	var ?costPP:Int;

	/**
	 * The level the skill is at
	 */
	var ?level:Int;
}

/**
 * The skill's element
 */
enum Element
{
	REGULAR;

	// I just added these to be funny
	WATER;
	ICE;
	SALT;
	AYE;

	REALCHIP;
	FANTASYCHIP;
	REALBEEPER;
	FANTASYBEEPER;
}

enum RPGState
{
	NONE;
	KNOCKOUT;
	GUARD;
	POISON;
	BLIND;
	SILENCE;
	RAGE;
	RAGEPLUS;
	CONFUSION;
	FASCINATION;
}

enum RPGStateRestriction
{
	NONE;
	CANNOTMOVE;
	AUTOATACKENEMY;
	AUTOATACKALLY;
	AUTOATACKANY;
}

typedef RPGStateData =
{
	/**
	 * The name of the state
	 */
	var name:String;

	/**
	 * The restriction it gives
	 */
	var restriction:RPGStateRestriction;

	/**
	 * The state's priority value (any integer, negatives included.
	 * Identical to the Geometry Dash Advanced Random trigger's
	 * *CHANCE* value)
	 *
	 * When you set a character's `state`, thee are 3 cases:
	 *
	 * - Case A: The state's priority is **higher** than the
	 * character's existing `state`: The state change wll
	 * happen as normal
	 * - Case B: The state's priority is **lower** than the
	 * character's existing `state`: The state will be
	 * `push`ed into a `pendingStates` array. Where it will
	 * be removed from it and the change will happen as normal
	 * after the old state is removed
	 * - Case C: The state's priority is **equal** to the
	 * character's existing `state`: The change wil overshadow
	 * the old state instead of overwriting it: the old state
	 * will be inserted into index 0 of the `pendingStates`
	 * array, where the character's state will change **back**
	 * when **this** state is removed
	 */
	var priority:Int;

	/**
	 * [OPTIONAL] The set restriction that will remove it
	 */
	var ?removeByRestriction:RPGStateRestriction;

	var ?removeInTurnsMin:Int;
	var ?removeInTurnsMax:Int;

	/**
	 * A path to the icon
	 */
	var iconPath:String;

	// Flavor Text

	/**
	 * Text that appears if an ally is inflicted with the state (`NONE`'s will be ignored)
	 *
	 * Formatting:
	 * - `%0` - The character or enemy who gave it to them, defaults to "Nature" or "MOTHER Nature"
	 * - `%1` - The character that got it
	 */
	var allyOnStateInfo:String;

	/**
	 * Text that appears if an enemy is inflicted with the state (`NONE`'s will be ignored)
	 *
	 * Formatting:
	 * - `%0` - The character or enemy who gave it to them, defaults to "Nature" or "MOTHER Nature"
	 * - `%1` - The enemy that got it
	 */
	var enemyOnStateInfo:String;

	/**
	 * Text that appears if an ally or enemy still has the state (`NONE`'s will be ignored)
	 *
	 * Formatting:
	 * - `%1` - The enemy that has it
	 */
	var statePersistInfo:String;

	/**
	 * Text that appears if an ally or enemy doesn't have the state anymore (`NONE`'s will be ignored)
	 *
	 * Formatting:
	 * - `%0` - The character or enemy who gave it to them, defaults to "Nature" or "MOTHER Nature"
	 * - `%1` - The character/enemy that had it
	 */
	var stateLossInfo:String;

	/**
	 * Text that appears if an ally is inflicted with the state (`NONE`'s will be ignored)
	 *
	 * Formatting:
	 * - `%0` - The character or enemy who gave it to them, defaults to "Nature" or "MOTHER Nature"
	 * - `%1` - The character that got it
	 */
	var ?getAllyOnStateInfo:Void->String;

	/**
	 * Text that appears if an enemy is inflicted with the state (`NONE`'s will be ignored)
	 *
	 * Formatting:
	 * - `%0` - The character or enemy who gave it to them, defaults to "Nature" or "MOTHER Nature"
	 * - `%1` - The enemy that got it
	 */
	var ?getEnemyOnStateInfo:Void->String;

	/**
	 * Text that appears if an ally or enemy still has the state (`NONE`'s will be ignored)
	 *
	 * Formatting:
	 * - `%1` - The enemy that has it
	 */
	var ?getStatePersistInfo:Void->String;

	/**
	 * Text that appears if an ally or enemy doesn't have the state anymore (`NONE`'s will be ignored)
	 *
	 * Formatting:
	 * - `%0` - The character or enemy who gave it to them, defaults to "Nature" or "MOTHER Nature"
	 * - `%1` - The character/enemy that had it
	 */
	var ?getStateLossInfo:Void->String;
}

typedef RPGStatesData = Map<RPGState, RPGStateData>;

final states:RPGStatesData = [
	NONE => {
		name: "Normal",
		restriction: NONE,
		priority: 0,
		iconPath: "",
		allyOnStateInfo: "nil",
		enemyOnStateInfo: "nil",
		statePersistInfo: "Always",
		stateLossInfo: "Never"
	},
	KNOCKOUT => {
		name: "Dead",
		restriction: CANNOTMOVE,
		priority: 100,
		iconPath: "",
		allyOnStateInfo: "%1 has fallen!",
		enemyOnStateInfo: "%1 is slain!",
		statePersistInfo: "%1 is dead!",
		stateLossInfo: '',
		getStateLossInfo: StfUtils.chooseBetween.bind(["%0 revives %1", "%1 revived"])
	},
	GUARD => {
		name: "Guard",
		restriction: NONE,
		priority: 0,
		iconPath: "",
		allyOnStateInfo: "%1 is guarding",
		enemyOnStateInfo: "Shit. %1 is guarding",
		statePersistInfo: "If you see this in-game, you hacked this",
		removeInTurnsMin: 1,
		removeInTurnsMax: 1,
		stateLossInfo: ""
	}
];

/**
 * Chara-cter
 */
class RPGCharacter
{
	/**
	 * The character's data
	 */
	public var data:RPGCharacterData = {name: "Foobar", skills: [], rpgclass: CHIPDEV};

	/**
	 * Where the character is in the party: -1 or less means not in the party
	 */
	public var partyID:Int = -1;

	// Stats

	/**
	 * The Character's stats
	 */
	public var stats(get, never):RPGStats;

	/**
	 * HP or PP lost
	 */
	public var loss:RPGLostPoints = {hp: 0, pp: 0};

	/**
	 * HP or PP
	 */
	public var points(get, set):RPGPoints;

	/**
	 * The curve of the character's stats
	 */
	public var statCurves:RPGStatCurve = [
		MAX_HP => lvl ->
		{
			var l:Int = 0;
			for (i in 0...lvl)
			{
				l += i;
			}
			return 30 + l;
		},
		MAX_PP => lvl ->
		{
			var l:Float = 0.0;
			for (i in 0...lvl)
			{
				l += Math.log(i);
			}
			return 30 + Std.int(l);
		},
		ATK => lvl -> return 1 + Std.int(32 - 32 * Math.cos((Math.PI / 10) * lvl)),
		DEF => lvl -> return Std.int(16 - 16 * Math.cos((Math.PI / 8) * lvl))
	];

	/**
	 * Player's level
	 */
	public var level:Int = 0;

	/**
	 * Players Experience Points ((E)XP)
	 */
	public var xp:Int = 0;

	/**
	 * Character's state
	 */
	public var state(get, set):RPGState;

	private var _state:RPGState = NONE;

	private var pendingStates:Array<RPGState> = [];

	/**
	 * Damages the character by `amt` HP
	 * @param amt The amount of damage to deal
	 * @return The character's new HP loss
	 */
	public function damage(amt:Int):Int
	{
		loss.hp += amt;
		return loss.hp;
	}

	/**
	 * Heals the character by `amt` HP. HP loss is clamped to 0
	 * @param amt The amount of HP to gain back
	 * @return The character's new HP loss, clamped at 0
	 */
	public function heal(amt:Int):Int
	{
		loss.hp -= amt;
		if (loss.hp < 0)
			loss.hp = 0;
		return loss.hp;
	}

	/**
	 * Levels up the character by `xp / 256` levels
	 */
	public function upLevel()
	{
		level += Std.int(xp / 256);
		xp = xp % 256;
	}

	/**
	 * Returns `true` if the character's (E)XP is at least 256
	 * @return return xp >= 256
	 */
	public inline function upLevelCheck()
		return xp >= 256;

	/**
	 * Levels up the whole party if necessary
	 */
	public static function upPartyLevel()
	{
		for (ally in party)
		{
			if (ally.upLevelCheck())
			{
				ally.upLevel();
			}
		}
	}

	// Main stuff

	/**
	 * Internal. For subclass `RPGEnemy`
	 */
	@:noCompletion var isEnemy:Bool = false;

	/**
	 * Chara-cter
	 * @param name The name of the character
	 * @param id_class The character's class
	 * @param stat_curves The curve data of the che character's stats
	 * @param extraSkils The character's additional skills
	 * @throws ArgumentExeption If `stat_curves` is provided but incomplete
	 */
	public function new(name:String, id_class:RPGClass, ?bio:String, ?stat_curves:RPGStatCurve, ?extraSkils:Array<RPGSkill>)
	{
		if (isEnemy)
			return;
		if (stat_curves != null)
			statCurves = stat_curves;
		else if (statCurves != null)
			stat_curves = statCurves;
		if (!stat_curves.exists(MAX_HP) || !stat_curves.exists(MAX_PP) || !stat_curves.exists(ATK) || !stat_curves.exists(DEF))
		{
			throw new haxe.exceptions.ArgumentException('stat_curves', "Stat curves are incomplete");
		}
		if (extraSkils == null)
			extraSkils = [];
		data = {
			name: name,
			skills: (classes[id_class] != null ? classes[id_class].skils.concat(extraSkils) : extraSkils).concat([predefinedSkills.lameAttack]),
			rpgclass: id_class,
			bio: bio
		};
	}

	/**
	 * Returns the save data
	 * @return the save data
	 */
	public function convertToSave():RPGCharacterSavedData
	{
		return {
			data: this.data,
			partyID: this.partyID,
			stats: this.stats,
			level: this.level
			// loss: this.loss
		};
	}

	/**
	 * Updates the whole party
	 */
	public static function updateParty()
	{
		for (char in party)
		{
			char.update();
		}
	}

	/**
	 * The character's update function: Only gets called by `RPGCharacter.updateParty`
	 */
	public function update()
	{
		if (_state == NONE && pendingStates.length > 0)
		{
			_state = pendingStates[0];
			pendingStates.remove(pendingStates[0]);
		}
	}

	// Party
	// All party operations return a Bool value. They return
	// true if the operation completed succesfully

	/**
	 * Gets the allies
	 */
	public function getAllies():Array<RPGCharacter>
	{
		var result:Array<RPGCharacter> = [];
		for (i in party)
		{
			if (i.partyID == this.partyID)
				continue;
			result.push(i);
		}
		if (result.length == party.length)
			return [];
		return result;
	}

	/**
	 * Gets an ally
	 * @param allyID The ally's ID
	 */
	public inline function getAlly(allyID:Int)
	{
		return getAllies()[allyID];
	}

	/**
	 * Inserts a character into the `party`
	 * @param char The character
	 * @param pos Where to insert it
	 */
	public static function insertIntoParty(char:RPGCharacter, pos:Int)
	{
		if (party.length < maxPartySize)
		{
			char.partyID = pos;
			party.insert(pos, char);
			if (pos + 1 != party.length)
			{
				for (i in pos...party.length)
				{
					party[i].partyID++;
				}
			}
			return true;
		}
		return false;
	}

	/**
	 * Pushes a character into the `party` (= Adds a character to the end of the `party`)
	 * @param char The character
	 */
	public static function addToParty(char:RPGCharacter)
	{
		if (party.length < maxPartySize)
		{
			char.partyID = party.length;
			party.push(char);
			return true;
		}
		return false;
	}

	/**
	 * Removes a character from the `party`
	 * @param char The character
	 */
	public static function removeFromParty(char:RPGCharacter)
	{
		if (party.contains(char))
		{
			char.partyID = -1;
			party.remove(char);
			for (i in party.indexOf(char)...party.length)
			{
				party[i].partyID--;
			}
			return true;
		}
		return false;
	}

	/**
	 * Removes the last character from the `party` (aka. `pop`s the party)
	 */
	public static function popParty()
	{
		if (party.length == 0)
			return false;
		party.pop().partyID = -1;
		return true;
	}

	/**
	 * The game's party
	 */
	public static var party:Array<RPGCharacter> = [];

	/**
	 * The maximum amount of party members in your party
	 */
	public static var maxPartySize:Int = 3;

	@:noCompletion function get_stats():RPGStats
	{
		return {
			max_hp: statCurves[MAX_HP](level),
			max_pp: statCurves[MAX_PP](level),
			atk: statCurves[ATK](level),
			def: statCurves[DEF](level)
		}
	}

	@:noCompletion function set_points(value:RPGPoints):RPGPoints
	{
		loss = {
			hp: stats.max_hp - value.hp,
			pp: stats.max_pp - value.pp
		};
		return value;
	}

	@:noCompletion function get_points():RPGPoints
	{
		return {
			hp: stats.max_hp - loss.hp,
			pp: stats.max_pp - loss.pp
		};
	}

	@:noCompletion function set_state(value:RPGState):RPGState
	{
		if (states[_state].priority < states[value].priority) {}
		else if (states[_state].priority > states[value].priority)
		{
			pendingStates.push(value);
			return _state;
		}
		else if (states[_state].priority == states[value].priority)
		{
			pendingStates.push(_state);
		}
		return _state = value != null ? value : NONE;
	}

	@:noCompletion function get_state():RPGState
	{
		return _state;
	}

	public function toString():String
	{
		var str:String = "";
		str += 'Name:           ${this.data.name}\n';
		str += 'Class:          ${this.data.rpgclass.getName()}\n';
		str += 'State:          ${this.state.getName()}\n';
		str += 'HP:             ${this.points.hp}/${this.stats.max_hp}\n';
		str += 'PP/MP:          ${this.points.pp}/${this.stats.max_pp}\n';
		str += 'Party ID:       ${this.partyID}\n';
		str += 'Level:          ${this.level}\n';
		str += 'Attack/Offense: ${this.stats.atk}\n';
		str += 'Defense:        ${this.stats.def}\n';
		if (data.bio != null)
			str += 'Bio:            ${this.data.bio}';
		return str;
	}
}

typedef RPGCharacterSavedData =
{
	var data:RPGCharacterData;
	var partyID:Int;
	var stats:RPGStats;
	var level:Int;
}

typedef RPGClassesData = Map<RPGClass,
	{
		skils:Array<RPGSkill>,
		name:String,
		?bio:String
	}>;

enum RPGClass
{
	BEEPERDEV;
	CHIPDEV;

	HQNO;
	BEEPERPRINCESS;
	NOISEMAGE; // Not to be confused with the NOISEMAKER from Among Us

	ENEMY; // Internal
}

final classes:RPGClassesData = [
	BEEPERDEV => {
		skils: [],
		name: "Beeper Speaker Developper"
	},
	CHIPDEV => {
		skils: [],
		name: "Sound Chip Developper"
	},
	HQNO => {
		skils: [predefinedSkills.t85],
		name: "High Quality Nintendo OSTs"
	},
	BEEPERPRINCESS => {
		skils: [predefinedSkills.pong],
		name: "Beeper Princess"
	},
	NOISEMAGE => {
		skils: [predefinedSkills.pwns],
		name: "Noise Mage"
	},
];

typedef PredefSkills =
{
	/**
	 * The regular, boring option
	 */
	var lameAttack:RPGSkill;

	/**
	 * ATTiny85APU - Developped by Alexmush ebtirely in assembly
	 */
	var t85:RPGSkill;

	/**
	 * PONG - Developped by Atari (probably), mastered by TeraByte
	 */
	var pong:RPGSkill;

	/**
	 * POWERNOISE - Developped by jvxTSX (simplified to JavTSX in-game)
	 */
	var pwns:RPGSkill;
}

final predefinedSkills:PredefSkills = {
	lameAttack: {
		name: "Fight",
		element: REGULAR,
		logic: (user, allyID, enemyID, castByParty) ->
		{
			var damage:Int = user.stats.atk * 4 - 2 * RPGEnemy.getEnemy(enemyID).stats.def;
			// RPGEnemy.getEnemy(enemyID).
		}
	},
	t85: {
		name: "ATTiny85APU",
		element: FANTASYCHIP,
		logic: (user, allyID, enemyID, castByParty) ->
		{
			if (user.data.name != "Alexmush")
				return; // Only Alexmush knows how to ATTiny85APU
		}
	},
	pong: {
		name: "PONG",
		element: REALBEEPER,
		logic: (user, allyID, enemyID, castByParty) ->
		{
			if (user.data.name != "TeraByte")
				return; // Only TeraByte knows how to PONG
		}
	},
	pwns: {
		name: "POWERNOISE",
		element: FANTASYCHIP,
		logic: (user, allyID, enemyID, castByParty) ->
		{
			if (user.data.name != "JavTSX")
				return; // Only JavTSX (formerly jvxTSX in-game) knows how to POWERNOISE
		}
	}
}

// Enemies

class RPGEnemy extends RPGCharacter
{
	public var checkData(default, null):RPGEnemyData;

	var isWeak:Bool = false;

	public function new(name:String, data:RPGEnemyData)
	{
		isEnemy = true;
		this.data = null;
		this.level = 0;
		// this.loss = null;
		this.statCurves = null;
		this.partyID = -1;
		this.checkData = data;
		super(name, ENEMY); // Why do you require this, Haxe?
	}

	override function convertToSave():RPGCharacterSavedData
	{
		return null;
	}

	override function getAllies():Array<RPGCharacter>
	{
		return null;
	}

	override function get_stats()
	{
		return null;
	}

	@:deprecated("Why did I add this?") public static inline function getEnemies():Array<RPGEnemy>
		return troop;

	@:deprecated("Why did I add this?") public static inline function getTroop():Array<RPGEnemy>
		return troop;

	override function upLevel() {}

	override function toString():String
	{
		var str:String = "";
		str += 'Name:           ${this.data.name}\n';
		str += 'Class:          ${this.data.rpgclass.getName()}\n';
		str += 'State:          ${this.state.getName()}\n';
		str += 'HP:             ${this.points.hp}/${this.checkData.hp}\n';
		str += 'PP/MP:          ${this.points.pp}/${this.checkData.pp}\n';
		// str += 'Party ID:       ${this.partyID}\n';
		// str += 'Level:          ${this.level}\n';
		str += 'Attack/Offense: ${this.checkData.atk}\n';
		str += 'Defense:        ${this.checkData.def}\n';
		if (checkData.bio != null)
			str += 'Bio:            ${this.checkData.bio}';
		return str;
	}

	/**
	 * This is just as useless as `RPGEnemy.getEnemies` and `RPGEnemy.getTroop`, but at least it has
	 * a valid `RPGCharacter` counterpart!
	 * @param enemyID The index of the enemy in the `troop`
	 * @return The enemy
	 */
	public static inline function getEnemy(enemyID:Int)
		return troop[enemyID];

	public static function weak(name:String, data:RPGEnemyData):RPGEnemy
	{
		var enemy:RPGEnemy = new RPGEnemy(name, data);
		enemy.isWeak = true;
		return enemy;
	}

	public static var troop:Array<RPGEnemy> = [];
}

typedef RPGEnemyData =
{
	var hp:Int;
	var pp:Int;
	var atk:Int;
	var def:Int;
	var ?bio:String;
}
#end
