const std = @import("std");

pub fn twoFer(buffer: []u8, name: ?[]const u8) ![]u8 {
    var writer = std.Io.Writer.fixed(buffer);
    const val: []const u8 = name orelse "you";
    try writer.print("One for {s}, one for me.", .{val});
    return buffer[0..writer.end];
}
