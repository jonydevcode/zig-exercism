const std = @import("std");

fn populate(lookup: []u8, score_string: []const u8, s: u8) void {
    for (score_string) |letter| {
        lookup[std.ascii.toUpper(letter)] = s;
    }
}

pub fn score(s: []const u8) u32 {
    var lookup = [_]u8{0} ** 256;
    populate(lookup[0..], "AEIOULNRST", 1);
    populate(lookup[0..], "DG", 2);
    populate(lookup[0..], "BCMP", 3);
    populate(lookup[0..], "FHVWY", 4);
    populate(lookup[0..], "K", 5);
    populate(lookup[0..], "JX", 8);
    populate(lookup[0..], "QZ", 10);

    var sum: u32 = 0;

    for (s) |c| {
        const letter_score = lookup[std.ascii.toUpper(c)];
        sum += letter_score;
    }

    return sum;
}


pub fn main() void {
    const input = "cabbage";
    std.debug.print("score: {}\n", .{score(input)});
}
