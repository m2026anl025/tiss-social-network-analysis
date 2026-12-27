# ============================================================
# SOCIAL NETWORK ANALYSIS - QUESTION 1
# ============================================================

# ------------------------------------------------------------
# 1. Load packages
# ------------------------------------------------------------

library(igraph)
library(readxl)


# ------------------------------------------------------------
# 2. Read adjacency matrix from Excel
# ------------------------------------------------------------

file_path <- "C:\Users\debsa\Downloads\New folder (2)\sna question1.xlsx"

adj <- read_excel("C://Users//debsa//Downloads//New folder (2)//sna question1.xlsx")

# First column contains actor names
actors <- adj[[1]]

# Remaining columns contain the adjacency matrix
adj_matrix <- as.matrix(adj[, -1])

# Assign actor names to rows and columns
rownames(adj_matrix) <- actors
colnames(adj_matrix) <- actors

# Check adjacency matrix
cat("\n===== ADJACENCY MATRIX =====\n")
print(adj_matrix)


# ------------------------------------------------------------
# 3. Create the network
# ------------------------------------------------------------

g <- graph_from_adjacency_matrix(
  adj_matrix,
  mode = "undirected",
  diag = FALSE
)

cat("\n===== NETWORK INFORMATION =====\n")

cat("Number of nodes:", vcount(g), "\n")
cat("Number of edges:", ecount(g), "\n")

print(g)


# ------------------------------------------------------------
# 4. Visualize the network
# ------------------------------------------------------------

plot(
  g,
  vertex.label = V(g)$name,
  vertex.size = 30,
  vertex.color = "lightblue",
  vertex.frame.color = "black",
  vertex.label.color = "black",
  vertex.label.cex = 1.2,
  edge.color = "gray40",
  main = "Social Network - Q1"
)


# ============================================================
# Q1(b): DEGREE AND AVERAGE DEGREE
# ============================================================

degree_value <- degree(g, mode = "all")

degree_table <- data.frame(
  Node = V(g)$name,
  Degree = degree_value
)

cat("\n===== DEGREE =====\n")
print(degree_table)

average_degree <- mean(degree_value)

cat("\nAverage Degree:", average_degree, "\n")


# ============================================================
# Q1(c): NETWORK DENSITY
# ============================================================

density_value <- edge_density(g)

cat("\n===== NETWORK DENSITY =====\n")
cat("Density:", density_value, "\n")


# ============================================================
# Q1(d): BETWEENNESS CENTRALITY
# ============================================================

betweenness_value <- betweenness(
  g,
  directed = FALSE,
  normalized = TRUE
)

betweenness_table <- data.frame(
  Node = V(g)$name,
  Betweenness = betweenness_value
)

cat("\n===== BETWEENNESS CENTRALITY =====\n")
print(betweenness_table)


# ============================================================
# Q1(e): FREEMAN CLOSENESS
# ============================================================

freeman_closeness <- centr_clo(
  g,
  mode = "all",
  normalized = TRUE
)

closeness_table <- data.frame(
  Node = V(g)$name,
  Freeman_Closeness = freeman_closeness$res
)

cat("\n===== FREEMAN CLOSENESS =====\n")
print(closeness_table)

cat(
  "\nFreeman Closeness Centralization:",
  freeman_closeness$centralization,
  "\n"
)


# ============================================================
# Q1(f): EIGENVECTOR CENTRALITY
# ============================================================

eigenvector_value <- eigen_centrality(
  g,
  directed = FALSE
)$vector

eigenvector_table <- data.frame(
  Node = V(g)$name,
  Eigenvector = eigenvector_value
)

cat("\n===== EIGENVECTOR CENTRALITY =====\n")
print(eigenvector_table)


# ============================================================
# 5. FINAL RESULTS TABLE
# ============================================================

results <- data.frame(
  Node = V(g)$name,
  Degree = degree_value,
  Betweenness = betweenness_value,
  Freeman_Closeness = freeman_closeness$res,
  Eigenvector = eigenvector_value
)

cat("\n============================================================\n")
cat("FINAL RESULTS\n")
cat("============================================================\n")

print(results)

cat("\nAverage Degree:", average_degree, "\n")
cat("Network Density:", density_value, "\n")
cat(
  "Freeman Closeness Centralization:",
  freeman_closeness$centralization,
  "\n"
)


# ============================================================
# 6. VISUALIZATION BASED ON CENTRALITY
# ============================================================

# ---- Degree ----

V(g)$size <- 20 + degree_value * 5

plot(
  g,
  vertex.label = V(g)$name,
  vertex.size = V(g)$size,
  vertex.color = "lightblue",
  vertex.frame.color = "black",
  edge.color = "gray40",
  main = "Network Sized by Degree"
)


# ---- Betweenness ----

V(g)$size <- 20 + betweenness_value * 30

plot(
  g,
  vertex.label = V(g)$name,
  vertex.size = V(g)$size,
  vertex.color = "lightgreen",
  vertex.frame.color = "black",
  edge.color = "gray40",
  main = "Network Sized by Betweenness"
)


# ---- Eigenvector ----

V(g)$size <- 20 + eigenvector_value * 30

plot(
  g,
  vertex.label = V(g)$name,
  vertex.size = V(g)$size,
  vertex.color = "orange",
  vertex.frame.color = "black",
  edge.color = "gray40",
  main = "Network Sized by Eigenvector Centrality"
)
# Raw Betweenness
betweenness_raw <- betweenness(
  g,
  directed = FALSE,
  normalized = FALSE
)

# Normalized Betweenness
betweenness_normalized <- betweenness(
  g,
  directed = FALSE,
  normalized = TRUE
)

# Display both
betweenness_table <- data.frame(
  Node = V(g)$name,
  Betweenness_Raw = betweenness_raw,
  Betweenness_Normalized = betweenness_normalized
)

print(betweenness_table)

