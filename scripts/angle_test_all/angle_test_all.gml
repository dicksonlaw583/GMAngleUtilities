///@func angle_test_all()
function angle_test_all() {
	global.__test_fails__ = 0;
	var timeA, timeB;
	timeA = current_time;
	
	/* v Tests here v */
    // Equals is the fundamental operation for the test suite, so test this first
    angle_test_equals();
    
    // These are the foundations of the angle library and should be tested next
    angle_test_delta();
    angle_test_normalize();
    angle_test_closest_spin();
    angle_test_midpoint();
    
    // These are derivative utilities and can be tested last
    angle_test_clamp();
    angle_test_is_between();
    angle_test_step_towards();
    angle_test_lerp_towards();
    angle_test_unlerp();
    
    // Angle-sector utilities are separate
    angle_test_to_sector();
    angle_test_from_sector();
	/* ^ Tests here ^ */
	
	timeB = current_time;
	show_debug_message("Angle Utilities tests done in " + string(timeB-timeA) + "ms.");
	return global.__test_fails__ == 0;
}
