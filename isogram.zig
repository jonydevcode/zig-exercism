const std = @import("std");

pub fn isIsogram(str: []const u8) bool {
    var check: [256]u8 = [_]u8{0} ** 256;
    for (str) |c| {
        const d = std.ascii.toLower(c);
        if (d == '-' or d == ' ') {
            continue;
        }
        if (check[d] == 1) {
            return false;
        }
        check[d] = 1;
    }
    return true;
}
