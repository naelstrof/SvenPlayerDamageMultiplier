# Sven Coop Player Damage Multiplier

This Sven Coop plugin is intended to make it feel like you're fighting vanilla Half-Life monsters by dramatically increasing player damage.

## Philosophy

Sven Coop has some radical changes that adjusts both outgoing damage and health pools of enemies such that instead of downing a zombie in 3-7 shots, it takes roughly **23** shots.

Half-life's pacing relies heavily on monsters taking a certain number of shots to defeat, and as such this plugin tries to bring it closer in a crude fashion.

## Strategy

Damage in Sven-Coop is complex, monsters have damage type resistances, custom health pools, and damage values of weapons were arbitrarily adjusted, additionally there is a multiplayer balancing factor that adjusts how much damage players deal based on their count.

This plugin's damage multiplier was decided based on how many pistol shots it takes to kill a Barnacle, as they don't have any damage resistances or special hitboxes. It takes 3 pistol shots to kill a barnacle in Half-Life on normal difficulty. In Sven Coop, at 2.8x damage, it also takes 3 🥳.

Player damage is actually specified per map via the `mp_balancing_factorlist` configuration variable, this plugin properly parses it and multiplies each value by 3.5x on map load, keeping map intention the same, with everything just feeling much less tanky.

## Limitations

Some maps are actually tuned really reasonably, these maps get overtuned and have players dealing too much damage. I think this is an overall sacrifice I'm willing to make as the vast majority of maps, including the vanilla ones, need this change to feel like vanilla half life.

Explosives when they reach a certain damage value, suddenly ignore line of sight checks, this can multiply damage so far to bring genuine map balance changes, such as grenade throw puzzles being trivialized.

Knockback is based on damage, so knockback is hugely overtuned, but this is fun side effect imo.

The damage multiplier just being based on pistol shots means that some things might be way out of whack. It's not a perfect vanilla emulation, it's pretty close though!

## Installation

Git clone this repo into your `svencoop_addon/scripts/plugins` folder, then add

```
    "plugin"
    {
        "name" "DamageMultiplier"
        "script" "SvenCoopPlayerDamageMultiplier/DamageMultiplier"
    }
```

To your `svencoop/default_plugins.txt`.

## Usage

I've tuned the damage multiplier to be what I like, if you want to adjust it you can simply edit the script. Change `float multiply_factor = 3.5;` to whatever multiplier you like.
