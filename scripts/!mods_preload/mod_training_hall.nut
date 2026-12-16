// Training Hall - preload / registration
// Adds four new lessons to the training hall of towns. Each one permanently gives a brother a perk tree that cannot
// be found anywhere else: Defensive (Shield Expert at tier 3), Aware (Underdog at tier 5), Stoic (Indomitable at tier 7),
// and with Reforged: Versatile (Weapon Master at tier 7).

::TrainingHall <- {
	ID = "mod_training_hall",
	Name = "Training Hall",
	Version = "0.2.0",	// keep in sync with the GitHub release tag
	GitHubURL = "https://github.com/Sile735/mod_training_hall"
};

local requiredMods = [
	"mod_msu",
	"mod_dynamic_perks"	// the perk trees of the brothers
];

::TrainingHall.HooksMod <- ::Hooks.register(::TrainingHall.ID, ::TrainingHall.Version, ::TrainingHall.Name);
::TrainingHall.HooksMod.require(requiredMods);

// ">" = load AFTER these mods. Reforged is optional (adds the Weapon Master lesson, and perk names in tooltips can be hovered).
::TrainingHall.HooksMod.queue([">mod_msu", ">mod_dynamic_perks", ">mod_reforged"], function() {
	::TrainingHall.Mod <- ::MSU.Class.Mod(::TrainingHall.ID, ::TrainingHall.Version, ::TrainingHall.Name);
	::TrainingHall.Mod.Registry.addModSource(::MSU.System.Registry.ModSourceDomain.GitHub, ::TrainingHall.GitHubURL);
	::TrainingHall.Mod.Registry.setUpdateSource(::MSU.System.Registry.ModSourceDomain.GitHub);

	::include("training_hall/lessons.nut");
	::include("training_hall/tooltips.nut");
	foreach (file in ::IO.enumerateFiles("training_hall/hooks"))
		::include(file);

	::Hooks.registerJS("ui/mods/mod_training_hall/training_hall.js");
	::Hooks.registerCSS("ui/mods/mod_training_hall/training_hall.css");
});
