///@func angle_closest_spin(a, b)
///@param {Real} a The starting angle.
///@param {Real} b The ending angle.
///@return {Real}
///@pure
///@desc Return the spin of the closest rotation from a to b (-1 for clockwise, 1 for counter-clockwise, 0 if a is the same direction as b).
function angle_closest_spin(a, b) {
    gml_pragma("forceinline");
    return sign(angle_difference(b, a));
}
