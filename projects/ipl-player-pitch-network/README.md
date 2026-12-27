# IPL Player–Pitch Performance Network

**Question:** Which cricketers perform on which pitch types — and can a network model reveal player–environment fit better than season averages?

## Design

A **two-mode (bipartite) network** with two node sets:

- **Players** — top-order batters and frontline bowlers
- **Pitches/venues** — e.g. Wankhede (pace), Chepauk (spin), Chinnaswamy (flat), Eden Gardens (mixed)

A weighted tie links a player to a venue where they perform above threshold: strike rate above 135 for batters; economy rate below 7.5 over at least five matches for bowlers. Tie weight scales with the performance index.

## Data plan

Archival extraction of ball-by-ball scorecards and tracking data (e.g. ESPNcricinfo) across five IPL seasons — a complete, objective dataset with no survey bias. The sociogram in `../../R/ipl_sociogram.R` uses illustrative ties to demonstrate the visualisation (players as circles, pitches as squares, bipartite layout).

## Why two-mode?

A one-mode player–player network would mostly recover team membership. The two-mode design directly models the player–environment relationship and clusters players who thrive on grippy, spinning surfaces versus bouncy, fast ones — useful for auction strategy, playing-XI selection by venue, and opposition planning.

## Ethics

Network labels can pigeonhole: a player classified as a "one-pitch specialist" may lose auction value and earnings even though the model ignores leadership, injury context and match situation. Metrics like these should advise coaches, not automate selection decisions.
