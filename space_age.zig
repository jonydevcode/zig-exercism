const std = @import("std");

const earth_year_secs = 31_557_600;

pub const Planet = enum {
    mercury,
    venus,
    earth,
    mars,
    jupiter,
    saturn,
    uranus,
    neptune,

    pub fn age(self: Planet, seconds: usize) f64 {
        const secondsfloat: f64 = @as(f64, @floatFromInt(seconds));
        switch (self) {
            .mercury => return secondsfloat / (0.2408467 * earth_year_secs),
            .venus => return secondsfloat / (0.61519726 * earth_year_secs),
            .earth => return secondsfloat / (1.0 * earth_year_secs),
            .mars => return secondsfloat / (1.8808158 * earth_year_secs),
            .jupiter => return secondsfloat / (11.862615 * earth_year_secs),
            .saturn => return secondsfloat / (29.447498 * earth_year_secs),
            .uranus => return secondsfloat / (84.016846 * earth_year_secs),
            .neptune => return secondsfloat / (164.79132 * earth_year_secs),
        }
    }
};

pub fn main() void {
    const e = Planet.earth;
    const input_secs = 1_000_000_000;

    std.debug.print("On {}, {} secs would be {} years old.\n", .{ e, input_secs, e.age(input_secs) });
}
