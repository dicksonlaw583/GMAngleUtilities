///@func angle_equals(a, b, [tolerance])
///@param {Real} a The first angle
///@param {Real} b The second angle
///@param {Real} [tolerance] (Optional, default=0) The comparison tolerance in degrees
///@return {Bool}
///@pure
///@desc Return whether angles a and b point in the same direction (within the given tolerance in degrees).
function angle_equals(a, b, tolerance=0) {
    gml_pragma("forceinline");
    return abs(angle_difference(b, a)) <= tolerance;
}
