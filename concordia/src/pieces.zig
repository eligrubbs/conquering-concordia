// The pieces in the game


// The coins in Concordia
pub const Coins = enum(u2) {
    const total_coins = 4;

    ONE,
    TWO,
    FIVE,
    TEN
};


pub const Colonist = enum(u1) {
    const total_colonists = 2;

    SEA,
    LAND
};


pub const Storehouse = struct {

    spaces: [12]u8,
};