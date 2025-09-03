///@func angle_step_towards(a, b, [step], [spin])
///@param {Real} a Original angle in degrees
///@param {Real} b Target angle in degrees
///@param {Real} [step] (Optional, default=1): Step size in degrees
///@param {Real} [spin] (Optional, default=0): The direction to check for difference in. -1=clockwise, 0=closest approach, 1=counter-clockwise
///@return {Real}
///@pure
///@desc Return the new angle after a moves towards b for up to the given step size.
function angle_step_towards(a, b, step=1, spin=0) {
    var ad = angle_delta(a, b, spin);
	return (abs(ad) <= step) ? b : (a+sign(ad)*step);
}
