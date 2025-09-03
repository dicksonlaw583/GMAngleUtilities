function angle_test_lerp_towards(){
    for (var aa = -720; aa <= 720; aa += 360) {
        for (var bb = -720; bb <= 720; bb += 360) {
            #region Closest approach
            assert_angle_equal(angle_lerp_towards(50+aa, 330+bb, 0.25), 30);
            assert_angle_equal(angle_lerp_towards(50+aa, 130+bb, 0.25), 70);
            assert_angle_equal(angle_lerp_towards(5+aa, 285+bb, 0.25), 345);
            assert_angle_equal(angle_lerp_towards(50+aa, 49+bb, 0.25), 49);
            assert_angle_equal(angle_lerp_towards(50+aa, 51+bb, 0.25), 51);
            assert_angle_equal(angle_lerp_towards(50+aa, 48+bb, 0.25, 2), 48);
            assert_angle_equal(angle_lerp_towards(50+aa, 52+bb, 0.25, 2), 52);
            #endregion
    
            #region Counter-clockwise
            assert_angle_equal(angle_lerp_towards(50+aa, 330+bb, 0.25, 1, 1), 120);
            assert_angle_equal(angle_lerp_towards(50+aa, 130+bb, 0.25, 1, 1), 70);
            assert_angle_equal(angle_lerp_towards(50+aa, 51+bb, 0.25, 1, 1), 51);
            assert_angle_equal(angle_lerp_towards(50+aa, 52+bb, 0.25, 2, 1), 52);
            #endregion
    
            #region Clockwise
            assert_angle_equal(angle_lerp_towards(50+aa, 330+bb, 0.25, 1, -1), 30);
            assert_angle_equal(angle_lerp_towards(50+aa, 130+bb, 0.25, 1, -1), 340);
            assert_angle_equal(angle_lerp_towards(50+aa, 49+bb, 0.25, 1, -1), 49);
            assert_angle_equal(angle_lerp_towards(50+aa, 48+bb, 0.25, 2, -1), 48);
            #endregion
        }
    }
}