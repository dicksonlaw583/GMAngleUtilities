function angle_test_closest_spin(){
    for (var aa = -720; aa <= 720; aa += 360) {
        for (var bb = -720; bb <= 720; bb += 360) {
            assert_equal(angle_closest_spin(30+aa, 90+bb), 1);
            assert_equal(angle_closest_spin(30+aa, 270+bb), -1);
            assert_equal(angle_closest_spin(350+aa, 90+bb), 1);
            assert_equal(angle_closest_spin(350+aa, 270+bb), -1);
            assert_equal(angle_closest_spin(45+aa, 405+bb), 0);
        }
    }
}
