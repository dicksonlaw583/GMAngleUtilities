///@func angle_normalize(v)
///@param {Real} v The angle to normalize
///@return {Real}
///@pure
///@desc Normalize the given angle in degrees to the [0, 360) range.
function angle_normalize(v) {
    gml_pragma("forceinline");
    return v-floor(v/360)*360;
}
