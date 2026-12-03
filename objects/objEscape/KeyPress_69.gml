if (place_meeting(x, y, ObjectPlayer))  {
	if (objItems.hasDoorKey) {
	leaveText = "No one will see this text for the demo."
	} else {
	leaveText = "You don't have the door key to escape."
	}
}

leaveTimer = 120;