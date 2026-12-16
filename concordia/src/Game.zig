// The Concordia Game

const std = @import("std");

const Game = @This();

const num_players = 2;

/// Prng that drives game random events
prng: std.Random.DefaultPrng,
/// Config used to set up this game
config: GameConfig,


/// Type for the game configuration.
pub const GameConfig = struct {
    /// Seed for consistent random events in a game
    seed: ?u64 = null,
};


/// Create a new game.
pub fn new(config: GameConfig) Game {
    const game = Game {
        .config = config,
        .prng = std.Random.DefaultPrng.init(blk: {
            var _seed: u64 = undefined;
            if (config.seed == null) {
                try std.posix.getrandom(std.mem.asBytes(&_seed));
            } else {
                _seed = config.seed.?;
            }
            break :blk _seed;
        })
    };
    return game;
}
