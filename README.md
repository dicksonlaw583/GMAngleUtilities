# GM Angle Utilities

## Overview

This GameMaker library contains several utility functions for handling angles.

## Requirements

- GameMaker 2022.0.3 LTS / 2024.11 Monthly or above

## Installation

- Go to [the Releases page](https://github.com/dicksonlaw583/GMAngleUtilities/releases) to download the latest YYMPS package.
- In GameMaker, select **Tools > Import Local Package**, and select the downloaded YYMPS package.
- Import everything under `Libraries/GMAngleUtilities`.

## Available Functions

| Function | Description |
| :-- | :-- |
| `angle_clamp(v, a, b, [spin])` | Return the angle t restricted to the range between angles `a` and `b` inclusively. |
| `angle_closest_spin(a, b)` | Return the spin of the closest rotation from a to b (-1 for clockwise, 1 for counter-clockwise, 0 if a is the same direction as b). |
| `angle_delta(a, b, [spin])` | Return the difference in angle from `a` to `b`. |
| `angle_equals(a, b, [tolerance])` | Return whether angles `a` and `b` point in the same direction (within the given tolerance in degrees). |
| `angle_is_between(v, a, b, [spin])` | Return whether the angle `t` is between `a` and `b` inclusively. |
| `angle_lerp_towards(a, b, [t], [tolerance], [spin])` | Return the new angle after `a` moves the given fraction `t` of the distance to `b`. If the distance is lower than the tolerance, move directly to `b`. |
| `angle_midpoint(a, b, [t], [spin])` | Return the midpoint angle between `a` and `b` with the given interpolation factor `t`. |
| `angle_normalize(v)` | Normalize the given angle in degrees to the [0, 360) range. |
| `angle_step_towards(a, b, [step], [spin])` | Return the new angle after `a` moves towards `b` for up to the given step size `step`. |
| `angle_to_sector(angle, [sectors], [baseAngle])` | Return the sector number that the given angle lies in (0 to N-1). Sectors start centered at the base angle and rotate counter-clockwise. |
| `angle_unlerp(v, a, b, [spin])` | Return the interpolation factor that would give `v` in the angular range from `a` to `b`. |
| `sector_to_angle(sector, [sectors], [baseAngle])` | Return the central angle for the given sector number (0 to N-1). Sectors start centered at the base angle and rotate counter-clockwise. |

These spin constants can be used to force the spin of functions involving `a`-to-`b` angle ranges to work in a specified direction only.

| Spin Constant | Value | Description |
| :-- | :-- | :-- |
| `SPIN_CCW` | `1` | Force the spin from `a` to `b` to work counter-clockwise. |
| **`SPIN_TO`** | **`0`** | **Force the spin from `a` to `b` to work using the shortest rotation direction (default).** |
| `SPIN_CW` | `-1` | Force the spin from `a` to `b` to work clockwise. |

## Examples

### Limiting an angle within a range

```gml
image_angle = angle_clamp(point_direction(x, y, mouse_x, mouse_y), owner.direction-40, owner.direction+40);
```

### Homing towards an angle at a fixed rate

```gml
image_angle = angle_step_towards(image_angle, point_direction(x, y, mouse_x, mouse_y), 4);
```

### Homing towards an angle smoothly

```gml
image_angle = angle_lerp_towards(image_angle, point_direction(x, y, mouse_x, mouse_y), 0.05);
```

### Translating a fractional figure to an angle that crosses the 0-360 line

```gml
image_angle = angle_midpoint(210, -30, clamp(gas/maxGas, 0, 1), SPIN_CW);
```

### Converting a facing direction to a 4-directional sprite

```gml
sprites = [
    spr_gun_right,
    spr_gun_up,
    spr_gun_left,
    spr_gun_down,
];
```

```gml
var aimDirection = point_direction(x, y, obj_player.x, obj_player.y);
sprite_index = sprites[angle_to_sector(aimDirection, 4)];
```
