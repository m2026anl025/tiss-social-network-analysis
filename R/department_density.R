# Project 1 (departments): Department-wise network and within-department density
# Cleaned version of original-scripts/department-network-original.R (which ended mid-statement
# and read a hard-coded Windows Excel path).
# Run from the repository root: Rscript R/department_density.R

library(igraph)

adj <- read.csv("data/friendship_adjacency.csv", row.names = 1, check.names = FALSE)
attributes <- read.csv("data/department_attributes.csv", stringsAsFactors = FALSE)

g <- graph_from_adjacency_matrix(as.matrix(adj), mode = "undirected", diag = FALSE)
V(g)$department <- attributes$Department[match(V(g)$name, attributes$Employee)]

dept_colors <- c(Operations = "skyblue", Finance = "lightgreen", HR = "orange")
V(g)$color <- dept_colors[V(g)$department]

degree_values <- degree(g)
print(data.frame(Actor = V(g)$name, Department = V(g)$department, Degree = degree_values))
cat("\nOverall density:", edge_density(g), "\n\n")

density_results <- do.call(rbind, lapply(sort(unique(V(g)$department)), function(dept) {
  sub_g <- induced_subgraph(g, V(g)[department == dept])
  data.frame(Department = dept, Actors = vcount(sub_g),
             Actual_Edges = ecount(sub_g),
             Possible_Edges = choose(vcount(sub_g), 2),
             Density = round(edge_density(sub_g), 4))
}))
print(density_results)
# Note: Finance density = 1.0 rests on a single possible tie (B-F).

plot(g, layout = layout_with_fr(g), vertex.size = 10 + degree_values * 4,
     vertex.color = V(g)$color, vertex.label = V(g)$name,
     edge.color = "gray40", edge.width = 2,
     main = "Department-wise Social Network")
legend("topleft", legend = names(dept_colors), col = dept_colors,
       pch = 19, pt.cex = 1.5, bty = "n")
