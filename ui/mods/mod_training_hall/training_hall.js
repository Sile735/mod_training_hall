// Training Hall: the new lessons in the training window get this mod's tooltips (with the brother, to explain a
// greyed-out lesson), and a lesson the brother cannot learn is greyed out.
var TrainingHall = {
	ModID: "mod_training_hall"
};

TrainingHall.createTrainingControlDIV = WorldTownScreenTrainingDialogModule.prototype.createTrainingControlDIV;
WorldTownScreenTrainingDialogModule.prototype.createTrainingControlDIV = function (_i, _parentDiv, _entityID, _data, _money)
{
	TrainingHall.createTrainingControlDIV.call(this, _i, _parentDiv, _entityID, _data, _money);
	if (!('TH_Key' in _data))
	{
		return;
	}

	var row = _parentDiv.children('.is-injury-row').last();
	row.addClass('th-lesson');
	row.find('.is-icon, .is-name').each(function ()
	{
		$(this).unbindTooltip();
		$(this).bindTooltip({ contentType: 'msu-generic', modId: TrainingHall.ModID, elementId: 'Lesson.' + _data.TH_Key, entityId: _entityID });
	});

	if (_data.TH_Disabled === true)
	{
		row.addClass('is-unavailable');
		row.find('.is-button > .ui-control').enableButton(false);
	}
};
