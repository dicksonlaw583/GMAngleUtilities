function angle_test_clamp(){
    for (var aa = -720; aa <= 720; aa += 360) {
        for (var bb = -720; bb <= 720; bb += 360) {
            for (var cc = -720; cc <= 720; cc += 360) {
                #region Nearest approach
                assert_angle_equal(angle_clamp(170+aa, 100+bb, 260+cc), 170);
                assert_angle_equal(angle_clamp(190+aa, 100+bb, 260+cc), 190);
                assert_angle_equal(angle_clamp(10+aa, 100+bb, 260+cc), 100);
                assert_angle_equal(angle_clamp(350+aa, 100+bb, 260+cc), 260);
                assert_angle_equal(angle_clamp(170+aa, 260+bb, 100+cc), 170);
                assert_angle_equal(angle_clamp(190+aa, 260+bb, 100+cc), 190);
                assert_angle_equal(angle_clamp(10+aa, 260+bb, 100+cc), 100);
                assert_angle_equal(angle_clamp(350+aa, 260+bb, 100+cc), 260);
                #endregion
                
                #region Counter-clockwise
                assert_angle_equal(angle_clamp(170+aa, 260+bb, 100+cc, 1), 100);
                assert_angle_equal(angle_clamp(190+aa, 260+bb, 100+cc, 1), 260);
                assert_angle_equal(angle_clamp(10+aa, 260+bb, 100+cc, 1), 10);
                assert_angle_equal(angle_clamp(350+aa, 260+bb, 100+cc, 1), 350);
                #endregion
                
                #region Clockwise
                assert_angle_equal(angle_clamp(170+aa, 100+bb, 260+cc, -1), 100);
                assert_angle_equal(angle_clamp(190+aa, 100+bb, 260+cc, -1), 260);
                assert_angle_equal(angle_clamp(10+aa, 100+bb, 260+cc, -1), 10);
                assert_angle_equal(angle_clamp(350+aa, 100+bb, 260+cc, -1), 350);
                #endregion
            }
        }
    }
}
