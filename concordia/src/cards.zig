//! The various types of personality cards in the game and their types.

const gt = @import("game_types.zig");


/// Cards you hold. can buy more. Allow you to take actions.
pub const PersonalityCard = struct {

    type: gt.PCType,
    god: gt.RomanGod,
    cost: [2:.none]gt.Good,
    tranche: gt.PCTranche,

};


/// The same starting cards each player has
pub const startingCards: [7]PersonalityCard = .{
    PersonalityCard{
        .type = gt.PCType.SENATOR,
        .god = gt.RomanGod.VESTA,
        .cost = .{gt.Good.none, gt.Good.none},
        .tranche = gt.PCTranche.STARTING,
    },
    PersonalityCard{
        .type = gt.PCType.DIPLOMAT,
        .god = gt.RomanGod.JVPITER,
        .cost = .{gt.Good.none, gt.Good.none},
        .tranche = gt.PCTranche.STARTING,
    },
    PersonalityCard{
        .type = gt.PCType.ARCHITECT,
        .god = gt.RomanGod.JVPITER,
        .cost = .{gt.Good.none, gt.Good.none},
        .tranche = gt.PCTranche.STARTING,
    },
    PersonalityCard{
        .type = gt.PCType.MERCATOR_3,
        .god = gt.RomanGod.MERCVRIVS,
        .cost = .{gt.Good.none, gt.Good.none},
        .tranche = gt.PCTranche.STARTING,
    },
    PersonalityCard{
        .type = gt.PCType.PREFECT,
        .god = gt.RomanGod.SATVRNVS,
        .cost = .{gt.Good.none, gt.Good.none},
        .tranche = gt.PCTranche.STARTING,
    },
    PersonalityCard{
        .type = gt.PCType.PREFECT,
        .god = gt.RomanGod.SATVRNVS,
        .cost = .{gt.Good.none, gt.Good.none},
        .tranche = gt.PCTranche.STARTING,
    },

    PersonalityCard{
        .type = gt.PCType.TRIBUNE,
        .god = gt.RomanGod.MARS,
        .cost = .{gt.Good.none, gt.Good.none},
        .tranche = gt.PCTranche.STARTING,
    },
};


pub const trancheOneCards: [8]PersonalityCard = .{

    PersonalityCard{
        .type = gt.PCType.ARCHITECT,
        .god = gt.RomanGod.JVPITER,
        .cost = .{gt.Good.TOOL, gt.Good.none},
        .tranche = gt.PCTranche.ONE,
    },
    PersonalityCard{
        .type = gt.PCType.PREFECT,
        .god = gt.RomanGod.SATVRNVS,
        .cost = .{gt.Good.WINE, gt.Good.none},
        .tranche = gt.PCTranche.ONE,
    },
    PersonalityCard{
        .type = gt.PCType.MERCATOR_5,
        .god = gt.RomanGod.MERCVRIVS,
        .cost = .{gt.Good.WINE, gt.Good.none},
        .tranche = gt.PCTranche.ONE,
    },
    PersonalityCard{
        .type = gt.PCType.COLONIST,
        .god = gt.RomanGod.MARS,
        .cost = .{gt.Good.FOOD, gt.Good.none},
        .tranche = gt.PCTranche.ONE,
    },
    PersonalityCard{
        .type = gt.PCType.DIPLOMAT,
        .god = gt.RomanGod.SATVRNVS,
        .cost = .{gt.Good.TOOL, gt.Good.none},
        .tranche = gt.PCTranche.ONE,
    },
    PersonalityCard{
        .type = gt.PCType.MASON,
        .god = gt.RomanGod.MINERVA,
        .cost = .{gt.Good.FOOD, gt.Good.none},
        .tranche = gt.PCTranche.ONE,
    },
    PersonalityCard{
        .type = gt.PCType.FARMER,
        .god = gt.RomanGod.MINERVA,
        .cost = .{gt.Good.BRICK, gt.Good.FOOD},
        .tranche = gt.PCTranche.ONE,
    },
    PersonalityCard{
        .type = gt.PCType.SMITH,
        .god = gt.RomanGod.MINERVA,
        .cost = .{gt.Good.BRICK, gt.Good.TOOL},
        .tranche = gt.PCTranche.ONE,
    },
};


const trancheTwoCards: [7]PersonalityCard = .{
    PersonalityCard{
        .type = gt.PCType.ARCHITECT,
        .god = gt.RomanGod.JVPITER,
        .cost = .{gt.Good.TOOL, gt.Good.none},
        .tranche = gt.PCTranche.TWO,
    },
    PersonalityCard{
        .type = gt.PCType.PREFECT,
        .god = gt.RomanGod.SATVRNVS,
        .cost = .{gt.Good.WINE, gt.Good.none},
        .tranche = gt.PCTranche.TWO,
    },
    PersonalityCard{
        .type = gt.PCType.MERCATOR_5,
        .god = gt.RomanGod.MERCVRIVS,
        .cost = .{gt.Good.WINE, gt.Good.none},
        .tranche = gt.PCTranche.TWO,
    },
    PersonalityCard{
        .type = gt.PCType.COLONIST,
        .god = gt.RomanGod.MARS,
        .cost = .{gt.Good.FOOD, gt.Good.none},
        .tranche = gt.PCTranche.TWO,
    },
    PersonalityCard{
        .type = gt.PCType.CONSUL,
        .god = gt.RomanGod.JVPITER,
        .cost = .{gt.Good.CLOTH, gt.Good.none},
        .tranche = gt.PCTranche.TWO,
    },
    PersonalityCard{
        .type = gt.PCType.VINTNER,
        .god = gt.RomanGod.MINERVA,
        .cost = .{gt.Good.BRICK, gt.Good.WINE},
        .tranche = gt.PCTranche.TWO,
    },
    PersonalityCard{
        .type = gt.PCType.WEAVER,
        .god = gt.RomanGod.MINERVA,
        .cost = .{gt.Good.BRICK, gt.Good.CLOTH},
        .tranche = gt.PCTranche.TWO,
    },
};


pub const total_hidden_cards = trancheOneCards.len + trancheTwoCards.len;
