function angle_test_step_towards(){
    for (var aa = -720; aa <= 720; aa += 360) {
        for (var bb = -720; bb <= 720; bb += 360) {
            #region Closest approach
            assert_angle_equal(angle_step_towards(5, 45, 10), 15);
            assert_angle_equal(angle_step_towards(5, 135, 10), 15);
            assert_angle_equal(angle_step_towards(5, 225, 10), 355);
            assert_angle_equal(angle_step_towards(5, 315, 10), 355);
            assert_angle_equal(angle_step_towards(5, 5, 10), 5);
            assert_angle_equal(angle_step_towards(5, 11, 10), 11);
            assert_angle_equal(angle_step_towards(5, 359, 10), 359);
            
            assert_angle_equal(angle_step_towards(355, 45, 10), 5);
            assert_angle_equal(angle_step_towards(355, 135, 10), 5);
            assert_angle_equal(angle_step_towards(355, 225, 10), 345);
            assert_angle_equal(angle_step_towards(355, 315, 10), 345);
            assert_angle_equal(angle_step_towards(355, 355, 10), 355);
            assert_angle_equal(angle_step_towards(355, 1, 10), 1);
            assert_angle_equal(angle_step_towards(355, 349, 10), 349);
            #endregion
    
            #region Counter-clockwise
            assert_angle_equal(angle_step_towards(5, 45, 10, 1), 15);
            assert_angle_equal(angle_step_towards(5, 135, 10, 1), 15);
            assert_angle_equal(angle_step_towards(5, 225, 10, 1), 15);
            assert_angle_equal(angle_step_towards(5, 315, 10, 1), 15);
            assert_angle_equal(angle_step_towards(5, 5, 10, 1), 5);
            assert_angle_equal(angle_step_towards(5, 11, 10, 1), 11);
            assert_angle_equal(angle_step_towards(5, 359, 10, 1), 15);
            
            assert_angle_equal(angle_step_towards(355, 45, 10, 1), 5);
            assert_angle_equal(angle_step_towards(355, 135, 10, 1), 5);
            assert_angle_equal(angle_step_towards(355, 225, 10, 1), 5);
            assert_angle_equal(angle_step_towards(355, 315, 10, 1), 5);
            assert_angle_equal(angle_step_towards(355, 355, 10, 1), 355);
            assert_angle_equal(angle_step_towards(355, 1, 10, 1), 1);
            assert_angle_equal(angle_step_towards(355, 349, 10, 1), 5);
            #endregion
    
            #region Clockwise
            assert_angle_equal(angle_step_towards(5, 45, 10, -1), 355);
            assert_angle_equal(angle_step_towards(5, 135, 10, -1), 355);
            assert_angle_equal(angle_step_towards(5, 225, 10, -1), 355);
            assert_angle_equal(angle_step_towards(5, 315, 10, -1), 355);
            assert_angle_equal(angle_step_towards(5, 5, 10, -1), 5);
            assert_angle_equal(angle_step_towards(5, 11, 10, -1), 355);
            assert_angle_equal(angle_step_towards(5, 359, 10, -1), 359);
            
            assert_angle_equal(angle_step_towards(355, 45, 10, -1), 345);
            assert_angle_equal(angle_step_towards(355, 135, 10, -1), 345);
            assert_angle_equal(angle_step_towards(355, 225, 10, -1), 345);
            assert_angle_equal(angle_step_towards(355, 315, 10, -1), 345);
            assert_angle_equal(angle_step_towards(355, 355, 10, -1), 355);
            assert_angle_equal(angle_step_towards(355, 1, 10, -1), 345);
            assert_angle_equal(angle_step_towards(355, 349, 10, -1), 349);
            #endregion
        }
    }
}