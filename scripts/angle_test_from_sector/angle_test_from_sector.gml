function angle_test_from_sector(){
    /// Test sector_to_angle
    assert_equal(sector_to_angle(0), 0, "Failed to convert sector 0 to angle");
    assert_equal(sector_to_angle(1), 90, "Failed to convert sector 1 to angle");
    assert_equal(sector_to_angle(2), 180, "Failed to convert sector 2 to angle");
    assert_equal(sector_to_angle(3), 270, "Failed to convert sector 3 to angle");

    /// Test sector_to_angle with custom sectors (6)
    assert_equal(sector_to_angle(0, 6), 0, "Failed to convert sector 0 to angle for 6 sectors");
    assert_equal(sector_to_angle(1, 6), 60, "Failed to convert sector 1 to angle for 6 sectors");
    assert_equal(sector_to_angle(2, 6), 120, "Failed to convert sector 2 to angle for 6 sectors");
    assert_equal(sector_to_angle(3, 6), 180, "Failed to convert sector 3 to angle for 6 sectors");
    assert_equal(sector_to_angle(4, 6), 240, "Failed to convert sector 4 to angle for 6 sectors");
    assert_equal(sector_to_angle(5, 6), 300, "Failed to convert sector 5 to angle for 6 sectors");

    /// Test sector_to_angle with custom base angle
    assert_equal(sector_to_angle(0, 4, 45), 45, "Failed to convert sector 0 to angle with custom base angle");
    assert_equal(sector_to_angle(1, 4, 45), 135, "Failed to convert sector 1 to angle with custom base angle");
    assert_equal(sector_to_angle(2, 4, 45), 225, "Failed to convert sector 1 to angle with custom base angle");
    assert_equal(sector_to_angle(3, 4, 45), 315, "Failed to convert sector 1 to angle with custom base angle");
}