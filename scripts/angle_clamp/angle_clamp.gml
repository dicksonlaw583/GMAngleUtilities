///@func angle_clamp(v, a, b, [spin])
///@param {Real} v The angle to clamp
///@param {Real} a The first angle
///@param {Real} b The second angle
///@param {Real} [spin] (Optional, default=0): The direction to run. -1=clockwise, 0=closest approach, 1=counter-clockwise
///@return {Real}
///@pure
///@desc Return the angle t restricted to the range between angles a and b inclusively. 
function angle_clamp(v, a, b, spin=0) {
    var mid = a+angle_delta(a, b, spin)/2;
    var ad = abs(mid-a);
	return mid+clamp(angle_delta(mid, v), -ad, ad);
}
