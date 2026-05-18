const std = @import("std");
const mem = std.mem;

pub fn abbreviate(allocator: mem.Allocator, words: []const u8) mem.Allocator.Error![]u8 {
    // first, replace all the '-' with ' ' and delete all the other punctuation
    var words_copy: std.ArrayList(u8) = .empty;
    defer words_copy.deinit(allocator);

    for (words) |c| {
        if (std.ascii.isAlphanumeric(c)) {
            try words_copy.append(allocator, c);
        } else if (c == '-' or c == ' ') {
            try words_copy.append(allocator, ' ');
        }
    }

    var buf = std.Io.Writer.Allocating.init(allocator);
    defer buf.deinit();

    var it = std.mem.tokenizeScalar(u8, words_copy.items, ' ');
    while (it.next()) |part| {
        buf.writer.writeByte(std.ascii.toUpper(part[0])) catch {};
    }
    return try buf.toOwnedSlice();
}
