const std = @import("std");

/// Writes a reversed copy of `s` to `buffer`.
pub fn reverse(buffer: []u8, s: []const u8) []u8 {
    var i: usize = 0;
    while (i < s.len) : (i += 1) {
        buffer[i] = s[s.len - i - 1];
    }
    return buffer[0..s.len];
}

pub fn main() void {
    const input = "n";
    var buffer: [input.len]u8 = undefined;

    std.debug.print("{s}\n", .{reverse(buffer[0..], input)});
}
