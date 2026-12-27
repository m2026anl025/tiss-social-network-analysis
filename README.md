# Social Network Analysis Projects

A portfolio of social network analysis projects in **R** by **Sagnik Deb**, M.Sc. Analytics student at the Tata Institute of Social Sciences (TISS), Mumbai. The projects cover centrality analysis, department-level network structure, reconstruction of a classic organisational advice network from cognitive social structure data, and a two-mode network design for sports analytics.

## Projects

| Project | Question | Methods | Key result |
|---|---|---|---|
| [Workplace Friendship Network](projects/workplace-friendship-network/) | Who is central in a 10-person friendship network, and how do ties distribute across departments? | Degree, betweenness, Freeman closeness, eigenvector centrality; within-group density (igraph) | B is the network hub (degree 4, betweenness 5.5); Finance is fully connected internally, HR has no internal ties |
| [Silicon Systems Advice Network](projects/krackhardt-advice-network/) | Who holds structural power in a 36-person organisation's advice network? | Cognitive social structure transcription, locally aggregated structure (LAS), symmetrisation, centrality, validation against published values | Actors 5 and 19 dominate (degree 19 each); 81.8% of published betweenness values reproduced within 5% |
| [IPL Player–Pitch Network](projects/ipl-player-pitch-network/) | Which players perform on which pitch types? | Two-mode (bipartite) network design, weighted performance ties, sociogram | Design proposal with data-collection plan and ethics analysis |

## Repository layout

- `projects/` — one folder per project, with its own README (question, data, methods, results)
- `R/` — cleaned, reproducible analysis scripts (relative paths; run from the repository root)
- `data/` — adjacency matrices, attributes and transcribed network data as CSV
- `original-scripts/` — first-draft scripts preserved for provenance
- `docs/validation-notes.md` — independent verification of every headline number, including corrections found by recomputing from raw data

## Running the code

Requires R with the `igraph` package.

```sh
Rscript R/friendship_centrality.R     # Project 1: centrality
Rscript R/department_density.R        # Project 1: department densities
Rscript R/krackhardt_advice_network.R # Project 2: full LAS reconstruction
Rscript R/ipl_sociogram.R             # Project 3: two-mode sociogram
```

## Skills demonstrated

Network data modelling (one-mode and two-mode), centrality and brokerage analysis, group-level density, handling disconnected networks and isolates, reconstructing networks from perceptual (cognitive social structure) data, validating results against published benchmarks, and reproducible R workflows.
