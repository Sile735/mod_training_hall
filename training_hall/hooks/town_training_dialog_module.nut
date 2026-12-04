// The training window: the new lessons are offered to every brother who can still learn one of them, also to those
// the base game leaves out (level 11 and above, or already training).
::TrainingHall.HooksMod.hook("scripts/ui/screens/world/modules/world_town_screen/town_training_dialog_module", function(q) {
	q.queryRosterInformation = @(__original) { function queryRosterInformation()
	{
		local ret = __original();

		local baseEntries = {};
		foreach (entry in ret.Roster)
			baseEntries[entry.ID] <- entry;

		local roster = [];
		foreach (bro in ::World.getPlayerRoster().getAll())
		{
			local entry = bro.getID() in baseEntries ? baseEntries[bro.getID()] : null;
			if (entry == null)
			{
				if (!::TrainingHall.canLearnAny(bro))
					continue;
				entry = this.TH_createEntry(bro);
			}
			entry.Training.extend(::TrainingHall.getTrainingUIData(bro));
			roster.push(entry);
		}
		ret.Roster = roster;
		return ret;
	}}.queryRosterInformation;

	q.onTrain = @(__original) { function onTrain( _data )
	{
		local lesson = ::TrainingHall.findLesson(_data[1]);
		if (lesson == null)
		{
			// A base game lesson: afterwards the brother can still learn the new ones
			local ret = __original(_data);
			if (ret != null)
				ret.Entity.Training = this.TH_getEntry(::Tactical.getEntityByID(_data[0])).Training;
			return ret;
		}

		local bro = ::Tactical.getEntityByID(_data[0]);
		if (::TrainingHall.getBlocker(bro, lesson) == null && ::World.Assets.getMoney() >= lesson.Price)
		{
			::World.Assets.addMoney(-lesson.Price);
			::TrainingHall.learn(bro, lesson);
		}
		return {
			Entity = this.TH_getEntry(bro),
			Assets = this.m.Parent.queryAssetsInformation()
		};
	}}.onTrain;

	// The brother's line as the window shows it now: all lessons, base game and new
	q.TH_getEntry <- function( _bro )
	{
		foreach (entry in this.queryRosterInformation().Roster)
		{
			if (entry.ID == _bro.getID())
				return entry;
		}
		return this.TH_createEntry(_bro);	// nothing left to learn
	}

	// Same fields as the base game's entries; shows the effect of a training he is in
	q.TH_createEntry <- function( _bro )
	{
		local background = _bro.getBackground();
		local entry = {
			ID = _bro.getID(),
			Name = _bro.getName(),
			Level = _bro.getLevel(),
			ImagePath = _bro.getImagePath(),
			ImageOffsetX = _bro.getImageOffsetX(),
			ImageOffsetY = _bro.getImageOffsetY(),
			BackgroundImagePath = background.getIconColored(),
			BackgroundText = background.getDescription(),
			Training = [],
			Effects = []
		};
		local trained = _bro.getSkills().getSkillByID("effects.trained");
		if (trained != null)
			entry.Effects.push({ id = trained.getID(), icon = trained.getIcon() });
		return entry;
	}
});
