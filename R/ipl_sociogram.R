# Project 3: Two-mode (bipartite) sociogram, IPL players to pitches.
# Ties are illustrative examples, not derived from match data.
# Run from the repository root: Rscript R/ipl_sociogram.R

library(igraph)

# 1. Define the connections (Edges) between Players and Pitches
# Format: "Player", "Pitch"
cricket_edges <- c(
  "Kohli", "Chinnaswamy (Flat)",
  "Kohli", "Wankhede (Pace)",
  "Dhoni", "Chepauk (Spin)",
  "Ashwin", "Chepauk (Spin)",
  "Ashwin", "Eden Gardens (Spin/Pace)",
  "Bumrah", "Wankhede (Pace)",
  "Bumrah", "Chinnaswamy (Flat)",
  "Narine", "Eden Gardens (Spin/Pace)",
  "Narine", "Chepauk (Spin)"
)

# 2. Create the undirected graph
g_cricket <- graph(cricket_edges, directed = FALSE)

# 3. Define the Two-Mode (Bipartite) Structure
# We list the pitches to tell igraph which nodes belong to "Mode 2"
pitches <- c("Chinnaswamy (Flat)", "Wankhede (Pace)", "Chepauk (Spin)", "Eden Gardens (Spin/Pace)")

# Assign a logical TRUE/FALSE attribute called 'type'
# TRUE = Pitch (Mode 2), FALSE = Player (Mode 1)
V(g_cricket)$type <- V(g_cricket)$name %in% pitches

# 4. Style the Sociogram for clarity
# Players will be green circles; Pitches will be blue squares
V(g_cricket)$color <- ifelse(V(g_cricket)$type, "lightblue", "lightgreen")
V(g_cricket)$shape <- ifelse(V(g_cricket)$type, "square", "circle")

# 5. Plot the Two-Mode Sociogram
plot(
  g_cricket,
  layout = layout_as_bipartite(g_cricket), # Arranges nodes in two distinct columns/rows
  main = "Two-Mode Sociogram: Players to Pitch Performance",
  vertex.size = 25,
  vertex.label.color = "black",
  vertex.label.cex = 0.8,
  edge.color = "gray50",
  edge.width = 2
)

# Add a legend
legend(
  "bottomright",
  legend = c("Players", "Pitches"),
  col = c("lightgreen", "lightblue"),
  pch = c(19, 15), # 19 is solid circle, 15 is solid square
  pt.cex = 2,
  bty = "n"
)

