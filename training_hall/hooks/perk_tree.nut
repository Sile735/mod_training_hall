// If a brother's perk tree is built again (by another mod), the perks of his lessons are put back
::TrainingHall.HooksMod.hook("scripts/mods/mod_dynamic_perks/classes/perk_tree", function(q) {
	q.build = @(__original) { function build()
	{
		__original();
		local actor = this.getActor();
		if (!::MSU.isNull(actor) && ::MSU.isKindOf(actor, "player"))
			::TrainingHall.addPerks(actor);
	}}.build;
});
