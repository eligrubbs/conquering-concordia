// The pieces in the game

// The types of goods in Concordia
pub const Goods = enum(u3) {
    const total_goods = 5;

    BRICK,
    FOOD,
    TOOL,
    WINE,
    CLOTH
};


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