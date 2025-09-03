///@func angle_midpoint(a, b, [t], [spin])
///@param {Real} a The first angle
///@param {Real} b The second angle
///@param {Real} [t] (Optional, default=0.5) The interpolation factor from a (0) to b (1)
///@param {Real} [spin] (Optional, default=0): The direction to run. -1=clockwise, 0=closest approach, 1=counter-clockwise
///@return {Real}
///@pure
///@desc Return the midpoint angle between a and b with the given interpolation factor.
function angle_midpoint(a, b, t=0.5, spin=0) {
    gml_pragma("forceinline");
    return a+t*angle_delta(a, b, spin)
}
