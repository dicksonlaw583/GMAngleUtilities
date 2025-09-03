function angle_test_is_between(){
    for (var aa = -720; aa <= 720; aa += 360) {
        for (var bb = -720; bb <= 720; bb += 360) {
            for (var cc = -720; cc <= 720; cc += 360) {
                #region Closest approach
                assert(angle_is_between(15+aa, 45+bb, -45+cc));
                assert(angle_is_between(-20+aa, -45+bb, 45+cc));
                assert_fail(angle_is_between(55+aa, 45+bb, -45+cc));
                assert_fail(angle_is_between(300+aa, -45+bb, 45+cc));
                #endregion
                
                #region Counter-clockwise
                assert_fail(angle_is_between(15+aa, 45+bb, -45+cc, 1));
                assert(angle_is_between(-20+aa, -45+bb, 45+cc, 1));
                assert(angle_is_between(55+aa, 45+bb, -45+cc, 1));
                assert_fail(angle_is_between(300+aa, -45+bb, 45+cc, 1));
                #endregion
                
                #region Clockwise
                assert(angle_is_between(15+aa, 45+bb, -45+cc, -1));
                assert_fail(angle_is_between(-20+aa, -45+bb, 45+cc, -1));
                assert_fail(angle_is_between(55+aa, 45+bb, -45+cc, -1));
                assert(angle_is_between(300+aa, -45+bb, 45+cc, -1));
                #endregion
            }
        }
    }
}
