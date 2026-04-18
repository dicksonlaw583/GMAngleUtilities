function angle_test_to_sector(){
    for (var aa = -720; aa <= 720; aa += 360) {
        /// Test angle_to_sector with default sectors (4)
        assert_equal(angle_to_sector(aa+0), 0, "Failed to convert 0 degree to sector");
        assert_equal(angle_to_sector(aa+30), 0, "Failed to convert 30 degrees to sector");
        assert_equal(angle_to_sector(aa+60), 1, "Failed to convert 60 degrees to sector");
        assert_equal(angle_to_sector(aa+90), 1, "Failed to convert 90 degrees to sector");
        assert_equal(angle_to_sector(aa+120), 1, "Failed to convert 120 degrees to sector");
        assert_equal(angle_to_sector(aa+150), 2, "Failed to convert 150 degrees to sector");
        assert_equal(angle_to_sector(aa+180), 2, "Failed to convert 180 degrees to sector");
        assert_equal(angle_to_sector(aa+210), 2, "Failed to convert 210 degrees to sector");
        assert_equal(angle_to_sector(aa+240), 3, "Failed to convert 240 degrees to sector");
        assert_equal(angle_to_sector(aa+270), 3, "Failed to convert 270 degrees to sector");
        assert_equal(angle_to_sector(aa+300), 3, "Failed to convert 300 degrees to sector");
        assert_equal(angle_to_sector(aa+330), 0, "Failed to convert 330 degrees to sector");

        /// Test angle_to_sector with custom sectors (6)
        assert_equal(angle_to_sector(aa-15, 6), 0, "Failed to convert -15 degree to sector for 6 sectors");
        assert_equal(angle_to_sector(aa+0, 6), 0, "Failed to convert 0 degree to sector for 6 sectors");
        assert_equal(angle_to_sector(aa+15, 6), 0, "Failed to convert 15 degree to sector for 6 sectors");
        assert_equal(angle_to_sector(aa+45, 6), 1, "Failed to convert 45 degrees to sector for 6 sectors");
        assert_equal(angle_to_sector(aa+60, 6), 1, "Failed to convert 60 degrees to sector for 6 sectors");
        assert_equal(angle_to_sector(aa+75, 6), 1, "Failed to convert 75 degrees to sector for 6 sectors");
        assert_equal(angle_to_sector(aa+105, 6), 2, "Failed to convert 105 degrees to sector for 6 sectors");
        assert_equal(angle_to_sector(aa+120, 6), 2, "Failed to convert 120 degrees to sector for 6 sectors");
        assert_equal(angle_to_sector(aa+135, 6), 2, "Failed to convert 135 degrees to sector for 6 sectors");
        assert_equal(angle_to_sector(aa+165, 6), 3, "Failed to convert 165 degrees to sector for 6 sectors");
        assert_equal(angle_to_sector(aa+180, 6), 3, "Failed to convert 180 degrees to sector for 6 sectors");
        assert_equal(angle_to_sector(aa+195, 6), 3, "Failed to convert 195 degrees to sector for 6 sectors");
        assert_equal(angle_to_sector(aa+225, 6), 4, "Failed to convert 225 degrees to sector for 6 sectors");
        assert_equal(angle_to_sector(aa+240, 6), 4, "Failed to convert 240 degrees to sector for 6 sectors");
        assert_equal(angle_to_sector(aa+255, 6), 4, "Failed to convert 255 degrees to sector for 6 sectors");
        assert_equal(angle_to_sector(aa+285, 6), 5, "Failed to convert 285 degrees to sector for 6 sectors");
        assert_equal(angle_to_sector(aa+300, 6), 5, "Failed to convert 300 degrees to sector for 6 sectors");
        assert_equal(angle_to_sector(aa+315, 6), 5, "Failed to convert 315 degrees to sector for 6 sectors");

        /// Test angle_to_sector with custom base angle
        assert_equal(angle_to_sector(aa+45, 4, 45), 0, "Failed to convert 45 degree to sector with custom base angle");
        assert_equal(angle_to_sector(aa+75, 4, 45), 0, "Failed to convert 75 degrees to sector with custom base angle");
        assert_equal(angle_to_sector(aa+105, 4, 45), 1, "Failed to convert 105 degrees to sector with custom base angle");
        assert_equal(angle_to_sector(aa+135, 4, 45), 1, "Failed to convert 135 degrees to sector with custom base angle");
        assert_equal(angle_to_sector(aa+165, 4, 45), 1, "Failed to convert 165 degrees to sector with custom base angle");
        assert_equal(angle_to_sector(aa+195, 4, 45), 2, "Failed to convert 195 degrees to sector with custom base angle");
        assert_equal(angle_to_sector(aa+225, 4, 45), 2, "Failed to convert 225 degrees to sector with custom base angle");
        assert_equal(angle_to_sector(aa+255, 4, 45), 2, "Failed to convert 255 degrees to sector with custom base angle");
        assert_equal(angle_to_sector(aa+285, 4, 45), 3, "Failed to convert 285 degrees to sector with custom base angle");
        assert_equal(angle_to_sector(aa+315, 4, 45), 3, "Failed to convert 315 degrees to sector with custom base angle");
        assert_equal(angle_to_sector(aa+345, 4, 45), 3, "Failed to convert 345 degrees to sector with custom base angle");
        assert_equal(angle_to_sector(aa+375, 4, 45), 0, "Failed to convert 375 degrees to sector with custom base angle");
    }
}