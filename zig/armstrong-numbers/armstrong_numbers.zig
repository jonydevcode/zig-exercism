const std = @import("std");

fn getDigitCount(num: u128) u128 {
    var count: u128 = 0;
    var temp = num;
    while (temp > 0) : (count += 1) {
        temp /= 10;
    }
    return count;
}

pub fn isArmstrongNumber(num: u128) bool {
    var n: u128 = num;
    const digitCount = getDigitCount(num);
    var sum: u128 = 0;

    while (n > 0) : (n /= 10) {
        const exp = std.math.pow(u128, n % 10, digitCount);
        sum += exp;
    }

    return sum == num;
}
