///@func sector_to_angle(sector, [sectors], [baseAngle])
///@param {Real} sector The sector number
///@param {Real} [sectors] (Optional, default=4) The number of sectors
///@param {Real} [baseAngle] (Optional, default=0) The base angle for the sector system
///@return {Real}
///@desc Return the central angle for the given sector number (0 to N-1). Sectors start centered at the base angle and rotate counter-clockwise.
function sector_to_angle(sector, sectors=4, baseAngle=0) {
    return baseAngle+360*(sector/sectors);
}
