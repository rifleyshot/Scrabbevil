if (room==roomWallPaintings) && global.paintingReady {
	ObjectPlayer.visible = false;
    ObjectPlayer.canMove = false;
	objInventory.visible = false;
	objItems.visible = false;
    room_goto(targetWall);
}