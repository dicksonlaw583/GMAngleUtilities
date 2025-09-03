///@func angle_unlerp(v, a, b, [spin])
///@param {Real} v The angle to work with.
///@param {Real} a The starting angle of the range.
///@param {Real} b The ending angle of the range.
///@param {Real} [spin] (Optional, default=0): The direction to run the range in. -1=clockwise, 0=closest approach, 1=counter-clockwise
///@return {Real}
///@pure
///@desc Return the interpolation factor that would give v in the angular range from a to b.
function angle_unlerp(v, a, b, spin=0) {
    gml_pragma("forceinline");
    return angle_delta(a, v, spin)/angle_delta(a, b, spin);
}
