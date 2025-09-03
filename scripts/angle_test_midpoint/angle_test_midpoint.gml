function angle_test_midpoint(){
    for (var aa = -720; aa <= 720; aa += 360) {
        for (var bb = -720; bb <= 720; bb += 360) {
            #region Closest approach
            assert_angle_equal(angle_midpoint(50+aa, 330+bb), 10);
            assert_angle_equal(angle_midpoint(330+aa, 50+bb), 10);
            
            assert_angle_equal(angle_midpoint(50+aa, 330+bb, 0.5), 10);
            assert_angle_equal(angle_midpoint(330+aa, 50+bb, 0.5), 10);
            assert_angle_equal(angle_midpoint(30+aa, 310+bb, 0.5), 350);
            assert_angle_equal(angle_midpoint(310+aa, 30+bb, 0.5), 350);
            
            assert_angle_equal(angle_midpoint(50+aa, 330+bb, 0.25), 30);
            assert_angle_equal(angle_midpoint(330+aa, 50+bb, 0.25), 350);
            assert_angle_equal(angle_midpoint(30+aa, 310+bb, 0.25), 10);
            assert_angle_equal(angle_midpoint(310+aa, 30+bb, 0.25), 330);
            
            assert_angle_equal(angle_midpoint(50+aa, 330+bb, 1.25), 310);
            assert_angle_equal(angle_midpoint(330+aa, 50+bb, 1.25), 70);
            assert_angle_equal(angle_midpoint(30+aa, 310+bb, 1.25), 290);
            assert_angle_equal(angle_midpoint(310+aa, 30+bb, 1.25), 50);
            
            assert_angle_equal(angle_midpoint(50+aa, 330+bb, -0.25), 70);
            assert_angle_equal(angle_midpoint(330+aa, 50+bb, -0.25), 310);
            assert_angle_equal(angle_midpoint(30+aa, 310+bb, -0.25), 50);
            assert_angle_equal(angle_midpoint(310+aa, 30+bb, -0.25), 290);
            #endregion

            #region Counter-clockwise
            assert_angle_equal(angle_midpoint(50+aa, 330+bb, 0.5, 1), 190);
            assert_angle_equal(angle_midpoint(30+aa, 310+bb, 0.5, 1), 170);
            assert_angle_equal(angle_midpoint(50+aa, 330+bb, 0.25, 1), 120);
            assert_angle_equal(angle_midpoint(30+aa, 310+bb, 0.25, 1), 100);
            assert_angle_equal(angle_midpoint(50+aa, 330+bb, 1.25, 1), 40);
            assert_angle_equal(angle_midpoint(30+aa, 310+bb, 1.25, 1), 20);
            assert_angle_equal(angle_midpoint(50+aa, 330+bb, -0.25, 1), 340);
            assert_angle_equal(angle_midpoint(30+aa, 310+bb, -0.25, 1), 320);
            #endregion

            #region Clockwise
            assert_angle_equal(angle_midpoint(330+aa, 50+bb, 0.5, -1), 190);
            assert_angle_equal(angle_midpoint(310+aa, 30+bb, 0.5, -1), 170);
            assert_angle_equal(angle_midpoint(330+aa, 50+bb, 0.25, -1), 260);
            assert_angle_equal(angle_midpoint(310+aa, 30+bb, 0.25, -1), 240);
            assert_angle_equal(angle_midpoint(330+aa, 50+bb, 1.25, -1), 340);
            assert_angle_equal(angle_midpoint(310+aa, 30+bb, 1.25, -1), 320);
            assert_angle_equal(angle_midpoint(330+aa, 50+bb, -0.25, -1), 40);
            assert_angle_equal(angle_midpoint(310+aa, 30+bb, -0.25, -1), 20);
            #endregion
        }
    }
}