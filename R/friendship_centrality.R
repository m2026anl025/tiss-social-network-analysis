# Project 1: Centrality measures for the 10-actor friendship network (A-J)
# Cleaned version of original-scripts/friendship-network-original.R:
# reads data/friendship_adjacency.csv
# instead of a hard-coded Windows Excel path.
# Run from the repository root: Rscript R/friendship_centrality.R

library(igraph)

adj <- read.csv("data/friendship_adjacency.csv", row.names = 1, check.names = FALSE)
adj_matrix <- as.matrix(adj)

g <- graph_from_adjacency_matrix(adj_matrix, mode = "undirected", diag = FALSE)

cat("Nodes:", vcount(g), " Edges:", ecount(g), "\n")
cat("Components:", paste(sapply(components(g)$membership, function(x) x), collapse = ","), "\n")

degree_value <- degree(g, mode = "all")
betweenness_raw <- betweenness(g, directed = FALSE, normalized = FALSE)
betweenness_norm <- betweenness(g, directed = FALSE, normalized = TRUE)
freeman_closeness <- centr_clo(g, mode = "all", normalized = TRUE)
eigenvector_value <- eigen_centrality(g, directed = FALSE)$vector

results <- data.frame(
  Node = V(g)$name,
  Degree = degree_value,
  Betweenness_Raw = betweenness_raw,
  Betweenness_Normalized = betweenness_norm,
  Freeman_Closeness = freeman_closeness$res,
  Eigenvector = eigenvector_value
)
print(results)
cat("\nAverage degree:", mean(degree_value), "\n")
cat("Network density:", edge_density(g), "\n")
cat("Freeman closeness centralization:", freeman_closeness$centralization, "\n")
# Caution: the network is disconnected (G, H isolates; I-J dyad), so
# closeness is normalised within components (I, J = 1; G, H = NaN) and
# eigenvector centrality concentrates on the largest component (I, J = 0).

plot(g, vertex.label = V(g)$name, vertex.size = 20 + degree_value * 5,
     vertex.color = "lightblue", edge.color = "gray40",
     main = "Social Network - Q1 (sized by degree)")
