const std = @import("std");

fn allTrue(items: []const bool) bool {
    for (items) |item| {
        if (!item) return false;
    }
    return true;
}

pub fn isPangram(str: []const u8) bool {
    var check: [26]bool = [_]bool{false} ** 26;
    for (str) |c| {
        if (!std.ascii.isAlphabetic(c)) continue;
        const index = std.ascii.toLower(c) - 'a';
        check[index] = true;
    }

    return allTrue(check[0..]);
}

pub fn main() void {
    const input = "The quick brown fox jumps over the lazy dog.";
    std.debug.print("{}\n", .{isPangram(input)});
}
