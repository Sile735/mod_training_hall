// Tooltip of each lesson: "Lesson.<Key>"; the window passes the brother's ID (entityId) to explain a greyed-out lesson
local getLessonTooltip = function( _key, _data )
{
	local lesson = ::TrainingHall.findLesson(_key);
	local perkName = ::TrainingHall.getPerkName(lesson);
	local perkText = ::MSU.Text.colorPositive(perkName);
	if (::Hooks.hasMod("mod_reforged"))
	{
		local script = split(::Const.Perks.findById(lesson.PerkID).Script, "/").top();
		perkText = ::Reforged.Mod.Tooltips.parseString("[" + perkName + "|Perk+" + script + "]");
	}

	local ret = [
		{ id = 1, type = "title", text = lesson.Name },
		{ id = 2, type = "description", text = lesson.Description },
		{ id = 10, type = "text", icon = ::TrainingHall.getPerkIcon(lesson), text = "Adds the " + ::MSU.Text.colorPositive(lesson.TreeName) + " perk tree to this brother: " + perkText + " at tier " + lesson.Tier },
		{ id = 11, type = "text", icon = "ui/icons/special.png", text = "The perk still costs a perk point, and can be picked once the brother has reached tier " + lesson.Tier },
		{ id = 12, type = "text", icon = "ui/icons/special.png", text = "Only taught at training halls, and it lasts for good" }
	];
	if ("Note" in lesson)
		ret.push({ id = 13, type = "text", icon = "ui/icons/special.png", text = lesson.Note });

	local bro = ("entityId" in _data && _data.entityId != null) ? ::Tactical.getEntityByID(_data.entityId) : null;
	if (bro != null)
	{
		local blocker = ::TrainingHall.getBlocker(bro, lesson);
		if (blocker == "learned")
			ret.push({ id = 20, type = "text", icon = "ui/tooltips/warning.png", text = ::MSU.Text.colorNegative(bro.getName() + " has already learned this") });
		else if (blocker == "has_perk")
			ret.push({ id = 20, type = "text", icon = "ui/tooltips/warning.png", text = ::MSU.Text.colorNegative(perkName + " is already in " + bro.getName() + "'s perk trees") });
	}
	return ret;
}

local lessons = {};
foreach (lesson in ::TrainingHall.Lessons)
{
	local key = lesson.Key;
	lessons[key] <- ::MSU.Class.CustomTooltip(@(_data) getLessonTooltip(key, _data));
}
::TrainingHall.Mod.Tooltips.setTooltips({ Lesson = lessons });
