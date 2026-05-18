const std = @import("std");

pub fn convert(buffer: []u8, n: u32) []const u8 {
    var writer = std.Io.Writer.fixed(buffer[0..]);
    // writer.writeAll("testin") catch |err| {
    //     std.debug.print("write.WriteAll failed: {}\n", .{err});
    // };

    if (n % 3 == 0) {
        writer.writeAll("Pling") catch {};
    }
    if (n % 5 == 0) {
        writer.writeAll("Plang") catch {};
    }
    if (n % 7 == 0) {
        writer.writeAll("Plong") catch {};
    }
    if (!(n % 3 == 0 or n % 5 == 0 or n % 7 == 0)) {
        writer.print("{}", .{n}) catch {};
    }
    return buffer[0..writer.end];
}

pub fn main() void {
    const input = 34;
    var buffer: [100]u8 = undefined; // Allocate space for 100 bytes, but do not initialize them yet.

    std.debug.print("{s}\n", .{convert(buffer[0..], input)});
}
