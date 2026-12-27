# Workplace Friendship Network

**Question:** In a 10-person workplace friendship network (actors A–J, each assigned to Operations, Finance or HR), who is structurally central, and how are ties distributed within and across departments?

## Data

- `../../data/friendship_adjacency.csv` — 10x10 undirected adjacency matrix (8 ties)
- `../../data/department_attributes.csv` — department of each actor

## Methods

Degree and average degree, network density, betweenness centrality (raw and normalised), Freeman closeness, eigenvector centrality, and within-department density on induced subgraphs — all in R with `igraph` (`../../R/friendship_centrality.R`, `../../R/department_density.R`).

## Results

- **Structure:** 8 undirected ties, average degree 1.6, density 0.178. One 6-person component (A–F), an isolated pair (I–J), and two isolates (G, H).
- **Most central actor: B** — degree 4, raw betweenness 5.5, eigenvector centrality 1.00 — followed by D (degree 3, betweenness 2.0). B brokers most shortest paths in the main component.
- **Department densities:** Finance 1.00 (B–F, the only possible internal tie), Operations 0.20 (2 of 10), HR 0.00 (0 of 3). Most ties cross department boundaries, so the network is integrated mainly through cross-functional friendships rather than within-team clusters.

## Interpretation notes

The network is disconnected, which affects two measures: closeness normalises within components (the I–J pair scores 1.00 and isolates return `NaN`), and eigenvector centrality concentrates on the largest component (I and J score 0 despite being tied). Both are artefacts of the definitions, not signs that I/J are the most or least central actors overall — see `../../docs/validation-notes.md`.
