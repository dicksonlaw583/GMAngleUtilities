///@func assert_angle_equal(got, expected, msg)
///@param {Real} got The actual received value for the assertion
///@param {Real} expected The value expected for the assertion
///@param {String} msg (optional) A custom message to display when the assertion fails
///@desc GMAssert extension: Assert that the given angles are equal, ignoring differences by full revolutions.
function assert_angle_equal(got, expected, msg="Angles are not equal!") {
    assert_operation(angle_normalize(got), angle_normalize(expected), angle_equals, false, msg, __angle_test_value__, __angle_test_value__);
}

///@func __angle_test_value__(v)
///@param {Real} v 
///@return {String}
///@ignore
///@desc Return a debug string of the given angle in degrees, with original and normalized values.
function __angle_test_value__(v) {
    return string(v) + " (" + string(angle_normalize(v)) + ")";
}
