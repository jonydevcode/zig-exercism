const std = @import("std");
const mem = std.mem;

pub fn sum(allocator: mem.Allocator, factors: []const u32, limit: u32) !u64 {
    var set = std.AutoHashMap(u32, void).init(allocator); // AutoHashMap(key T, value T)
    defer set.deinit();

    for (factors) |n| {
        if (n <= 0) continue;
        var i = n;
        while (i < limit) : (i += n) {
            std.debug.print("{}\n", .{i});
            try set.put(i, {});
        }
    }
    var collect: u64 = 0;
    var it = set.keyIterator();
    while (it.next()) |value| {
        collect += value.*;
    }

    return collect;
}
