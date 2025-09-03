function angle_test_normalize(){
    for (var aa = -720; aa <= 720; aa += 360) {
        assert_equal(angle_normalize(0+aa), 0);
        assert_equal(angle_normalize(0.5+aa), 0.5);
        assert_equal(angle_normalize(45+aa), 45);
        assert_equal(angle_normalize(135+aa), 135);
        assert_equal(angle_normalize(225+aa), 225);
        assert_equal(angle_normalize(315+aa), 315);
    }
}
