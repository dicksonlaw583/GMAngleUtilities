///@func angle_to_sector(angle, [sectors], [baseAngle])
///@param {Real} angle The angle in degrees
///@param {Real} [sectors] (Optional, default=4) The number of sectors
///@param {Real} [baseAngle] (Optional, default=0) The base angle for the sector system
///@return {Real}
///@desc Return the sector number that the given angle lies in (0 to N-1). Sectors start centered at the base angle and rotate counter-clockwise.
///
/// Example: The ranges for the default (4 sectors based at 0) are: -45-45 (0), 45-135 (1), 135-225 (2), 225-315 (3)
function angle_to_sector(angle, sectors=4, baseAngle=0) {
    return ((angle_difference(angle+180/sectors, baseAngle)+360) div (360/sectors)) mod sectors;
}
