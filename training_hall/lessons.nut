// The lessons of the training hall that give a perk tree, and what a brother can learn.
// A lesson adds its perk to the brother's perk tree at the given tier; the brother still picks it with a perk point.
// A brother who learned a lesson gets a flag, so the perk comes back if his perk tree is ever built again (hooks/perk_tree.nut).

::TrainingHall.Lessons <- [
	{
		ID = 100,	// sent by the training window; the base game's lessons use 0-2
		Key = "Defensive",
		Name = "Shield Sparring",
		TreeName = "Defensive",
		Description = "Day after day of trading blows with a grizzled shieldman, until the shield moves before the mind does.",
		PerkID = "perk.shield_expert",
		Tier = 3,
		Price = 750
	},
	{
		ID = 101,
		Key = "Aware",
		Name = "Circle of Blades",
		TreeName = "Aware",
		Description = "Thrown into a ring of drill masters striking from every side, a man learns to keep his head when surrounded.",
		PerkID = "perk.underdog",
		Tier = 5,
		Price = 1300
	},
	{
		ID = 102,
		Key = "Stoic",
		Name = "Pain Training",
		TreeName = "Stoic",
		Description = "Cudgels, cold water and no mercy. Those who endure learn to shrug off what would break other men.",
		PerkID = "perk.indomitable",
		Tier = 7,
		Price = 1800
	},
	{
		ID = 103,
		Key = "Versatile",
		Name = "Master of Arms",
		TreeName = "Versatile",
		Description = "Sword at dawn, axe at noon, spear by torchlight. An old master of arms puts every weapon on the rack into a man's hands, until none of them feels strange.",
		PerkID = "perk.rf_weapon_master",
		Tier = 7,
		Price = 3000,
		Note = "Useful only to a brother with at least 2 weapon perk groups: without them, the perk stays locked"
	}
].filter(@(_, _lesson) ::Const.Perks.findById(_lesson.PerkID) != null);	// Weapon Master only exists with Reforged

::TrainingHall.getFlag <- function( _lesson )
{
	return ::TrainingHall.ID + "." + _lesson.Key;
}

::TrainingHall.findLesson <- function( _id )
{
	foreach (lesson in ::TrainingHall.Lessons)
	{
		if (lesson.ID == _id || lesson.Key == _id)
			return lesson;
	}
	return null;
}

::TrainingHall.getPerkName <- function( _lesson )
{
	local perkDef = ::Const.Perks.findById(_lesson.PerkID);
	return perkDef == null ? _lesson.PerkID : perkDef.Name;
}

::TrainingHall.getPerkIcon <- function( _lesson )
{
	local perkDef = ::Const.Perks.findById(_lesson.PerkID);
	return perkDef == null ? "ui/icons/special.png" : perkDef.Icon;
}

::TrainingHall.hasLearned <- function( _bro, _lesson )
{
	return _bro.getFlags().get(::TrainingHall.getFlag(_lesson)) == true;
}

// null if the brother can learn it, otherwise why not: he learned it already, or his perk trees already hold the perk
::TrainingHall.getBlocker <- function( _bro, _lesson )
{
	if (this.hasLearned(_bro, _lesson))
		return "learned";
	if (_bro.getPerkTree().hasPerk(_lesson.PerkID))
		return "has_perk";
	return null;
}

::TrainingHall.canLearnAny <- function( _bro )
{
	foreach (lesson in ::TrainingHall.Lessons)
	{
		if (this.getBlocker(_bro, lesson) == null)
			return true;
	}
	return false;
}

::TrainingHall.learn <- function( _bro, _lesson )
{
	_bro.getFlags().set(this.getFlag(_lesson), true);
	this.addPerks(_bro);
}

// Puts the perks of all learned lessons into the brother's perk tree (adding one he has already does nothing)
::TrainingHall.addPerks <- function( _bro )
{
	local perkTree = _bro.getPerkTree();
	foreach (lesson in ::TrainingHall.Lessons)
	{
		if (this.hasLearned(_bro, lesson) && !perkTree.hasPerk(lesson.PerkID))
			perkTree.addPerk(lesson.PerkID, lesson.Tier);
	}
}

// The lessons as the training window shows them (same fields as the base game's, plus TH_*)
::TrainingHall.getTrainingUIData <- function( _bro )
{
	local ret = [];
	foreach (lesson in ::TrainingHall.Lessons)
	{
		ret.push({
			id = lesson.ID,
			icon = this.getPerkIcon(lesson),
			name = lesson.Name,
			tooltip = "",	// replaced by this mod's tooltip in the window (training_hall.js)
			price = lesson.Price,
			TH_Key = lesson.Key,
			TH_Disabled = this.getBlocker(_bro, lesson) != null
		});
	}
	return ret;
}
