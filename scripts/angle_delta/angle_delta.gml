///@func angle_delta(a, b, [spin])
///@param {Real} a The starting angle.
///@param {Real} b The ending angle.
///@param {Real} [spin] (Optional, default=0): The direction to check for difference in. -1=clockwise, 0=closest approach, 1=counter-clockwise
///@return {Real}
///@pure
///@desc Return the difference in angle from a to b.
function angle_delta(a, b, spin=0) {
    gml_pragma("forceinline");
    return (angle_difference(b, a)+sign(spin)*360) mod 360;
}
