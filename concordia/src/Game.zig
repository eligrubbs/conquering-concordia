// The Concordia Game

const std = @import("std");

const gt = @import("game_types.zig");
const cards = @import("cards.zig");

const Game = @This();

const num_players = 2;

/// Prng that drives game random events
prng: std.Random.DefaultPrng,
/// Config used to set up this game
config: GameConfig,
/// Hidden Cards
hidden_cards: [cards.total_hidden_cards]cards.PersonalityCard,
hidden_cards_left: usize,


const GameError = error{
    NoSeedOrIOProvidedForInit
};

/// Type for the game configuration.
pub const GameConfig = struct {
    /// Seed for consistent random events in a game
    seed: ?u64 = null,
};


/// Create a new game. Will ignore `io` if seed is set.
pub fn new(config: GameConfig, io: ?std.Io) GameError!Game {
    if (config.seed == null and io == null) {
        return GameError.NoSeedOrIOProvidedForInit;
    }

    const prng = std.Random.DefaultPrng.init(
        blk: {
            break :blk if (config.seed == null) {
                get_random_seed(io.?);
            } else {
                config.seed.?;
            };
        }
    );

    const game = Game {
        .config = config,
        .prng = prng,
    };

    return game;
}


/// helper to call a random seed using an Io interface.
pub fn get_random_seed(io: std.Io) u64 {
    var buf: [8]u8 = undefined;
    io.random(&buf);
    return std.mem.readInt(u64, &buf, .big);
}


const expect = std.testing.expect;

test "simple game creation no seed" {
    var game = try Game.new(
        .{
            .seed = 5
        },
        null,
    );

    const expected_value_i_collected_once = 5386871174976764958;

    const dude = game.prng.next();
    try expect(dude == expected_value_i_collected_once);


    const game_error = Game.new(
        .{ .seed = null },
        null,
    );
    try expect(game_error == GameError.NoSeedOrIOProvidedForInit);

}
