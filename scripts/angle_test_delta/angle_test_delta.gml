function angle_test_delta(){
    for (var aa = -720; aa <= 720; aa += 360) {
        for (var bb = -720; bb <= 720; bb += 360) {
            #region Closest approach
            assert_equal(angle_delta(10+aa, 30+bb), 20);
            assert_equal(angle_delta(10+aa, 150+bb), 140);
            assert_equal(angle_delta(10+aa, 330+bb), -40);
            assert_equal(angle_delta(10+aa, 210+bb), -160);
            assert_equal(angle_delta(170+aa, 30+bb), -140);
            assert_equal(angle_delta(170+aa, 150+bb), -20);
            assert_equal(angle_delta(170+aa, 330+bb), 160);
            assert_equal(angle_delta(170+aa, 210+bb), 40);
            #endregion
            
            #region Counter-clockwise approach
            assert_equal(angle_delta(10+aa, 30+bb, 1), 20);
            assert_equal(angle_delta(10+aa, 150+bb, 1), 140);
            assert_equal(angle_delta(10+aa, 330+bb, 1), 320);
            assert_equal(angle_delta(10+aa, 210+bb, 1), 200);
            assert_equal(angle_delta(170+aa, 30+bb, 1), 220);
            assert_equal(angle_delta(170+aa, 150+bb, 1), 340);
            assert_equal(angle_delta(170+aa, 330+bb, 1), 160);
            assert_equal(angle_delta(170+aa, 210+bb, 1), 40);
            #endregion
            
            #region Clockwise approach
            assert_equal(angle_delta(10+aa, 30+bb, -1), -340);
            assert_equal(angle_delta(10+aa, 150+bb, -1), -220);
            assert_equal(angle_delta(10+aa, 330+bb, -1), -40);
            assert_equal(angle_delta(10+aa, 210+bb, -1), -160);
            assert_equal(angle_delta(170+aa, 30+bb, -1), -140);
            assert_equal(angle_delta(170+aa, 150+bb, -1), -20);
            assert_equal(angle_delta(170+aa, 330+bb, -1), -200);
            assert_equal(angle_delta(170+aa, 210+bb, -1), -320);
            #endregion
        }
    }
}
