const std = @import("std");

pub const NucleotideError = error{Invalid};

// this only defines the shape of Counts
pub const Counts = struct {
    a: u32,
    c: u32,
    g: u32,
    t: u32,
};

pub fn countNucleotides(s: []const u8) NucleotideError!Counts {
    var counts = Counts{ .a = 0, .c = 0, .g = 0, .t = 0 };
    for (s) |ch| {
        switch (std.ascii.toLower(ch)) {
            'a' => counts.a += 1,
            'c' => counts.c += 1,
            'g' => counts.g += 1,
            't' => counts.t += 1,
            else => return NucleotideError.Invalid,
        }
    }
    return counts;
}

pub fn main() !void {
    const input = "INVALID";
    const result = try countNucleotides(input);
    std.debug.print("{} {} {} {}\n", .{ result.a, result.c, result.g, result.t });
}
