///@func angle_lerp_towards(a, b, [t], [tolerance], [spin])
///@param {Real} a Original angle in degrees
///@param {Real} b Target angle in degrees
///@param {Real} [t] (Optional, default=0.1) Fraction of the difference to cover
///@param {Real} [tolerance] (Optional, default=1) The difference in degrees under which to snap directly
///@param {Real} [spin] (Optional, default=0): The direction to check for difference in. -1=clockwise, 0=closest approach, 1=counter-clockwise
///@return {Real}
///@pure
///@desc Return the new angle after a moves the given fraction t of the distance to b. If the distance is lower than the tolerance, move directly to b.
function angle_lerp_towards(a, b, t=0.1, tolerance=1, spin=0) {
    var ad = angle_delta(a, b, spin);
    return (abs(ad) <= tolerance) ? b : (a+t*ad);
}
