# Validation Notes

Every headline number in this repository was independently recomputed from the raw data. This note records what was verified and the corrections that recomputation produced.

## Workplace Friendship Network

- Degrees (A2 B4 C1 D3 E2 F2 G0 H0 I1 J1), average degree 1.6 and density 8/45 = 0.178 verified directly from the adjacency matrix.
- Betweenness (B 5.5, D 2.0, F 1.0, E 0.5) and eigenvector centrality (B 1.00, D 0.884, A 0.725) verified.
- Department densities verified: Operations 2/10 = 0.20, Finance 1/1 = 1.00, HR 0/3 = 0.00. Finance's perfect score rests on a single possible tie and should not be compared directly with larger departments.
- Disconnected-network artefacts documented in the project README: component-wise closeness normalisation (I/J = 1.00, isolates = `NaN`) and eigenvector concentration on the largest component (I/J = 0).

## Silicon Systems Advice Network

- Re-running the LAS construction on the transcribed matrices reproduces closeness and betweenness **exactly** for all 36 actors, confirming the transcription and centrality computation.
- Corrections found by recomputation: directed LAS ties are **147 (density 0.117)**, symmetrised ties **123 (density 0.195)**, mean path length **1.99**, and **Actor 1's degree is 4**. Earlier write-ups of this project stated 133/113 ties and degree 1 for Actor 1.
- Table 1 verification: 27/33 published betweenness values match within 5%. For the six mismatches, the largest relative difference is Actor 20 (4.243 vs 4.96 published); Actor 16's absolute difference is 1.047 (about 5.4%).
- Closeness values are unnormalised (1 / sum of distances), which preserves rankings while keeping isolates at 0.

## Reproducibility

All scripts in `R/` use relative paths and read the CSVs in `data/`, so the full pipeline — from transcribed matrices to centrality tables — runs from a fresh clone with only R and `igraph`. First-draft scripts are kept in `original-scripts/` for provenance; two of them read local Excel files via hard-coded paths and one ends mid-statement, which is why the cleaned versions exist.
