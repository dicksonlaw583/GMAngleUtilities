function angle_test_equals(){   
    for (var aa = -720; aa <= 720; aa += 360) {
        for (var bb = -720; bb <= 720; bb += 360) {
            #region ==
            assert(angle_equals(65+aa, 65+bb));
            assert(angle_equals(0+aa, 360+bb));
            assert(angle_equals(270+aa, -90+bb));
            #endregion
    
            #region !=
            assert_fail(angle_equals(66+aa, 65+bb));
            assert_fail(angle_equals(0+aa, 359+bb));
            assert_fail(angle_equals(271+aa, -90+bb));
            #endregion
        }
    }
}
