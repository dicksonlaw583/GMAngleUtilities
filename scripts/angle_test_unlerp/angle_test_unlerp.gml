function angle_test_unlerp(){
    for (var aa = -720; aa <= 720; aa += 360) {
        for (var bb = -720; bb <= 720; bb += 360) {
            for (var cc = -720; cc <= 720; cc += 360) {
                #region Closest approach
                assert_equal(angle_unlerp(10+cc, 50+aa, 330+bb), 0.5);
                assert_equal(angle_unlerp(10+cc, 330+aa, 50+bb), 0.5);
            
                assert_equal(angle_unlerp(10+cc, 50+aa, 330+bb), 0.5);
                assert_equal(angle_unlerp(10+cc, 330+aa, 50+bb), 0.5);
                assert_equal(angle_unlerp(350+cc, 30+aa, 310+bb), 0.5);
                assert_equal(angle_unlerp(350+cc, 310+aa, 30+bb), 0.5);
            
                assert_equal(angle_unlerp(30+cc, 50+aa, 330+bb), 0.25);
                assert_equal(angle_unlerp(350+cc, 330+aa, 50+bb), 0.25);
                assert_equal(angle_unlerp(10+cc, 30+aa, 310+bb), 0.25);
                assert_equal(angle_unlerp(330+cc, 310+aa, 30+bb), 0.25);
            
                assert_equal(angle_unlerp(310+cc, 50+aa, 330+bb), 1.25);
                assert_equal(angle_unlerp(70+cc, 330+aa, 50+bb), 1.25);
                assert_equal(angle_unlerp(290+cc, 30+aa, 310+bb), 1.25);
                assert_equal(angle_unlerp(50+cc, 310+aa, 30+bb), 1.25);
            
                assert_equal(angle_unlerp(70+cc, 50+aa, 330+bb), -0.25);
                assert_equal(angle_unlerp(310+cc, 330+aa, 50+bb), -0.25);
                assert_equal(angle_unlerp(50+cc, 30+aa, 310+bb), -0.25);
                assert_equal(angle_unlerp(290+cc, 310+aa, 30+bb), -0.25);
                #endregion

                #region Counter-clockwise
                assert_equal(angle_unlerp(190+cc, 50+aa, 330+bb, 1), 0.5);
                assert_equal(angle_unlerp(170+cc, 30+aa, 310+bb, 1), 0.5);
                assert_equal(angle_unlerp(120+cc, 50+aa, 330+bb, 1), 0.25);
                assert_equal(angle_unlerp(100+cc, 30+aa, 310+bb, 1), 0.25);
                assert_equal(angle_unlerp(40+cc, 50+aa, 330+bb, 1), 1.25);
                assert_equal(angle_unlerp(20+cc, 30+aa, 310+bb, 1), 1.25);
                #endregion

                #region Clockwise
                assert_equal(angle_unlerp(190+cc, 330+aa, 50+bb, -1), 0.5);
                assert_equal(angle_unlerp(170+cc, 310+aa, 30+bb, -1), 0.5);
                assert_equal(angle_unlerp(260+cc, 330+aa, 50+bb, -1), 0.25);
                assert_equal(angle_unlerp(240+cc, 310+aa, 30+bb, -1), 0.25);
                assert_equal(angle_unlerp(340+cc, 330+aa, 50+bb, -1), 1.25);
                assert_equal(angle_unlerp(320+cc, 310+aa, 30+bb, -1), 1.25);
                #endregion
            }
        }
    }
}