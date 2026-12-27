# Silicon Systems Advice Network

A reconstruction and analysis of the advice network in Krackhardt (1990), "Assessing the Political Landscape," *Administrative Science Quarterly* 35: 342–369.

**Question:** Who holds structural power in a 36-person organisation, based on who seeks advice from whom?

## Data

The raw data are cognitive social structures: each of 33 respondents supplied a 36x36 matrix recording who they believed seeks advice from whom (actors 13, 24 and 35 did not respond). All 4,804 reported ties are in `../../data/krackhardt_css_ties.csv`; the derived locally aggregated adjacency matrix is in `../../data/krackhardt_las_adjacency.csv`, and full centrality results are in `results/centrality.csv`.

## Methods

1. **Locally aggregated structure (LAS):** a directed tie i→j counts as real only if it appears in both i's and j's own matrices, with adjusted rules for dyads involving non-respondents.
2. **Symmetrisation:** actors are linked if an advice tie exists in either direction, treating the relation as an information channel.
3. **Centrality:** degree, closeness and Freeman betweenness on the symmetrised network (R + `igraph`, `../../R/krackhardt_advice_network.R`).
4. **Validation:** computed betweenness compared with the advice-centrality values published in Krackhardt's Table 1.

## Results

- Directed LAS network: **147 ties, density 0.117**. Symmetrised: **123 ties, density 0.195** — one 34-actor component (diameter 4, mean path length 1.99) plus two isolates (actors 4 and 11).
- **Actors 5 and 19 are the structural hubs** (degree 19 each; betweenness 117.87 and 94.23; actor 19 has the highest closeness). A second tier (actors 6, 13, 17, 24, 25, 30) brokers specific parts of the network.
- **Validation:** 27 of 33 published betweenness values (81.8%) reproduced within 5%. The six mismatches (actors 1, 12, 15, 16, 20, 26) are consistent with betweenness being highly sensitive to single-tie differences around non-respondents.

## Takeaway

Formal position and structural position diverge: influence in this organisation runs through a small set of brokers, and betweenness — being on the shortest paths between others — captures that power better than raw contact counts. Centrality describes position in perceived advice relations, not individual capability or formal authority.
