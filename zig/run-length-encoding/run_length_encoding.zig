const std = @import("std");

// writer - use a Writer pointer because Writer is stateful
fn writeToBuf(writer: *std.Io.Writer, count: usize, c: u8) void {
    if (count == 1) {
        writer.print("{c}", .{c}) catch {};
    } else {
        writer.print("{}{c}", .{ count, c }) catch {};
    }
}

pub fn encode(buffer: []u8, string: []const u8) []u8 {
    // empty string case
    if (string.len == 0) return buffer[0..0];

    var writer = std.Io.Writer.fixed(buffer);

    var last_char: u8 = string[0];
    var last_count: u64 = 1;

    for (string[1..]) |c| {
        if (last_char == c) {
            last_count += 1;
        } else {
            // reset
            writeToBuf(&writer, last_count, last_char);
            last_char = c;
            last_count = 1;
        }
    }
    writeToBuf(&writer, last_count, last_char);

    return buffer[0..writer.end];
}

pub fn decode(buffer: []u8, string: []const u8) []u8 {
    // empty string case
    if (string.len == 0) return buffer[0..0];

    var writer = std.Io.Writer.fixed(buffer);
    var current_count: u64 = 0;

    for (string) |c| {
        if (std.ascii.isDigit(c)) {
            current_count = current_count * 10 + (c - '0');
        } else {
            // not a digit, so a letter or space
            if (current_count == 0) {
                writer.print("{c}", .{c}) catch {};
            } else {
                // current_count is >= 2
                writer.splatByteAll(c, current_count) catch {};
            }
            current_count = 0;
        }
    }

    return buffer[0..writer.end];
}
