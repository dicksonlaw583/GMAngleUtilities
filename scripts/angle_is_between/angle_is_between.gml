///@func angle_is_between(v, a, b, [spin])
///@param {Real} v The angle to check
///@param {Real} a The first angle
///@param {Real} b The second angle
///@param {Real} [spin] (Optional, default=0): The direction to run. -1=clockwise, 0=closest approach, 1=counter-clockwise
///@return {Bool}
///@pure
///@desc Return whether the angle t is between a and b inclusively.
function angle_is_between(v, a, b, spin=0) {
    var ad = angle_delta(a, b, spin)/2;
	return abs(angle_delta(a+ad, v)) <= abs(ad);
}
