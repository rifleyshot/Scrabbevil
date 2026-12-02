if (global.slideComplete && !rewardGiven) {
    if (instance_exists(objSlideEmpty) && objSlideEmpty.image_alpha >= 1) {
        giveReward();
    }
}