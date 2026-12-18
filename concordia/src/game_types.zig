//! Various game types in the game. Not a lot of logic, just semantic information


/// The types of Roman God's
pub const RomanGod = enum {
    VESTA,
    JVPITER,
    SATVRNVS,
    MERCVRIVS,
    MARS,
    MINERVA,    
};


/// What trauche a personality card belongs too
pub const PCTranche = enum {
    STARTING,
    ONE,
    TWO,
};


/// What the personality card's power is
pub const PCType = enum {
    // Base types
    SENATOR,
    ARCHITECT,
    MERCATOR_3,
    PREFECT,
    DIPLOMAT,
    TRIBUNE,

    // The ones for the Goods
    MASON,
    FARMER,
    SMITH,
    VINTNER,
    WEAVER,

    // Purchase exclusive
    MERCATOR_5,
    COLONIST,
    CONSUL,
};


/// The types of goods in Concordia
pub const Good = enum(u3) {
    const total_goods = 5;

    // none type useful for sentinel-terminated arrays and such
    none = 0,
    BRICK,
    FOOD,
    TOOL,
    WINE,
    CLOTH,

    pub fn value(self: Good) u3 {
        switch (self) {
            .BRICK => 3,
            .FOOD => 4,
            .TOOL => 5,
            .WINE => 6,
            .CLOTH => 7
        }
    }
};
