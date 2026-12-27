# ============================================================
# Q2: DEPARTMENT-WISE NETWORK ANALYSIS
# ============================================================


# ============================================================
# 1. INSTALL PACKAGES
# ============================================================

install.packages("readxl")
install.packages("igraph")


# ============================================================
# 2. LOAD PACKAGES
# ============================================================

library(readxl)
library(igraph)


# ============================================================
# 3. SET EXCEL FILE PATH
# ============================================================

file <- "C://Users//debsa//Downloads//New folder (3)//Q2_SNA_Excel_Data.xlsx"


# ============================================================
# 4. IMPORT DATA FROM EXCEL
# ============================================================

# Import the network/adjacency matrix
network_data <- read_excel(
  file,
  sheet = "Network"
)

# Import employee attributes
attributes <- read_excel(
  file,
  sheet = "Attributes"
)


# ============================================================
# 5. VIEW THE IMPORTED DATA
# ============================================================

print(network_data)
print(attributes)


# ============================================================
# 6. CREATE ADJACENCY MATRIX
# ============================================================

# Extract actor names from first column
actors <- network_data[[1]]

# Remove the actor-name column
adj_matrix <- as.matrix(
  network_data[, -1]
)

# Assign actor names to rows and columns
rownames(adj_matrix) <- actors
colnames(adj_matrix) <- actors

# Display adjacency matrix
print(adj_matrix)


# ============================================================
# 7. CREATE NETWORK
# ============================================================

g <- graph_from_adjacency_matrix(
  adj_matrix,
  mode = "undirected",
  diag = FALSE
)


# ============================================================
# 8. CHECK BASIC NETWORK INFORMATION
# ============================================================

cat("Number of actors:", vcount(g), "\n")
cat("Number of edges:", ecount(g), "\n")


# ============================================================
# 9. ADD DEPARTMENT ATTRIBUTE TO EACH ACTOR
# ============================================================

V(g)$department <- attributes$Department[
  match(
    V(g)$name,
    attributes$Employee
  )
]


# Display actor and department
actor_department <- data.frame(
  Actor = V(g)$name,
  Department = V(g)$department
)

print(actor_department)


# ============================================================
# 10. ASSIGN COLORS TO DEPARTMENTS
# ============================================================

V(g)$color <- ifelse(
  V(g)$department == "Operations",
  "skyblue",
  ifelse(
    V(g)$department == "Finance",
    "lightgreen",
    "orange"
  )
)


# ============================================================
# 11. CALCULATE DEGREE OF EACH ACTOR
# ============================================================

degree_values <- degree(g)

print(degree_values)


# Add degree to actor information
actor_department$Degree <- degree_values

print(actor_department)


# ============================================================
# 12. NETWORK VISUALIZATION
# ============================================================

plot(
  g,
  layout = layout_with_fr(g),
  
  # Node size based on degree
  vertex.size = 10 + degree_values * 4,
  
  # Node color based on department
  vertex.color = V(g)$color,
  
  # Actor labels
  vertex.label = V(g)$name,
  vertex.label.color = "black",
  vertex.label.cex = 1,
  
  # Edges
  edge.color = "gray40",
  edge.width = 2,
  
  # Network title
  main = "Department-wise Social Network"
)


# ============================================================
# 13. ADD DEPARTMENT LEGEND
# ============================================================

legend(
  "topleft",
  
  legend = c(
    "Operations",
    "Finance",
    "HR"
  ),
  
  col = c(
    "skyblue",
    "lightgreen",
    "orange"
  ),
  
  pch = 19,
  pt.cex = 1.5,
  bty = "n"
)


# ============================================================
# 14. OVERALL NETWORK DENSITY
# ============================================================

# Number of actual edges
actual_edges <- ecount(g)

# Number of actors
number_of_actors <- vcount(g)

# Maximum possible edges
maximum_edges <- choose(
  number_of_actors,
  2
)

# Calculate density
overall_density <- actual_edges / maximum_edges

cat(
  "\nOverall Network Density:",
  overall_density,
  "\n"
)


# Verify using igraph
cat(
  "igraph Network Density:",
  edge_density(g),
  "\n"
)


# ============================================================
# 15. DEPARTMENT-WISE NETWORK DENSITY
# ============================================================

departments <- unique(
  V(g)$department
)


for (dept in departments) {
  
  # Create subnetwork containing only actors
  # from the selected department
  
  sub_g <- induced_subgraph(
    g,
    V(g)[department == dept]
  )
  
  
  # Number of actors
  n <- vcount(sub_g)
  
  
  # Actual edges
  edges <- ecount(sub_g)
  
  
  # Maximum possible edges
  max_edges <- choose(n, 2)
  
  
  # Density
  density <- edge_density(sub_g)
  
  
  cat(
    "\n----------------------------------\n"
  )
  
  cat(
    "Department:",
    dept,
    "\n"
  )
  
  cat(
    "Number of actors:",
    n,
    "\n"
  )
  
  cat(
    "Actual edges:",
    edges,
    "\n"
  )
  
  cat(
    "Maximum possible edges:",
    max_edges,
    "\n"
  )
  
  cat(
    "Density:",
    round(density, 4),
    "\n"
  )
  
  cat(
    "----------------------------------\n"
  )
}


# ============================================================
# 16. CREATE A DEPARTMENT DENSITY TABLE
# ============================================================

density_results <- data.frame(
  Department = character(),
  Actors = numeric(),
  Actual_Edges = numeric(),
  Possible_Edges = numeric(),
  Density = numeric()
)


for (dept in departments) {
  
  sub_g <- induced_subgraph(
    g,
    V(g)[department == dept]
  )
  
  n <- vcount(sub_g)
  
  edges <- ecount(sub_g)
  
  max_edges <- choose(n, 2)
  
  density <- edge_density(sub_g)
  
  
  density_results <- rbind(
    density_results,
    data.frame(
      Department = dept,
      Actors = n,
      Actual_Edges = edges,
      Possible_Edges = max_edges,
      Density = round(density, 4)
    )
  )
}


# Display final density table
print(density_results)


# ============================================================
# 17. OPTIONAL: SAVE DENSITY RESULTS TO CSV
# ============================================================

write.csv(
  density_results,
  "department_density_results.csv",
  row.names = FALSE

