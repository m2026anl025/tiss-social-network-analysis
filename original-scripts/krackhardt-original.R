
library(readxl)
library(igraph)
library(dplyr)
library(tibble)
library(ggraph)


file_path <- "/cloud/project/matrices.xlsx"
sheet_names <- excel_sheets(file_path)
n_actors <- 36

css_array <- array(NA, dim = c(n_actors, n_actors, n_actors))

for (sheet in sheet_names) {
  k <- as.numeric(sheet)
  
  mat <- read_excel(file_path, sheet = sheet, col_names = FALSE, .name_repair = "minimal")
  mat <- as.matrix(mat)
  
  mat[is.na(mat)] <- 0
  
  css_array[, , k] <- mat
}

respondents <- which(!is.na(css_array[1, 2, ]))


R_star <- matrix(0, nrow = n_actors, ncol = n_actors)

for (i in 1:n_actors) {
  for (j in 1:n_actors) {
    if (i == j) next # Diagonal is always 0
    
    i_present <- i %in% respondents
    j_present <- j %in% respondents
    
    if (i_present & j_present) {
      R_star[i, j] <- ifelse((css_array[i, j, i] == 1) & (css_array[i, j, j] == 1), 1, 0)
      
    } else if (i_present & !j_present) {
      R_star[i, j] <- css_array[i, j, i]
      
    } else if (!i_present & j_present) {
      R_star[i, j] <- css_array[i, j, j]
      
    } else {
      votes <- sum(css_array[i, j, respondents] == 1, na.rm = TRUE)
      R_star[i, j] <- ifelse((votes / length(respondents)) >= 0.5, 1, 0)
    }
  }
}



R_sym <- matrix(0, nrow = n_actors, ncol = n_actors)
for (i in 1:n_actors) {
  for (j in 1:n_actors) {
    R_sym[i, j] <- ifelse(R_star[i, j] == 1 | R_star[j, i] == 1, 1, 0)
  }
}

# Create igraph objects for calculations
g_directed <- graph_from_adjacency_matrix(R_star, mode = "directed")
g_sym <- graph_from_adjacency_matrix(R_sym, mode = "undirected")

# Network Density 
density_directed <- edge_density(g_directed)
density_sym <- edge_density(g_sym)
cat(sprintf("Network Density (Directed 'Actual' Network): %.3f\n", density_directed))
cat(sprintf("Network Density (Symmetrized Network): %.3f\n\n", density_sym))

# Compute Centralities on the Symmetrized Graph
centrality_df <- data.frame(
  Actor = 1:n_actors,
  Degree = degree(g_sym),
  Closeness = closeness(g_sym, normalized = FALSE),
  # normalized=FALSE perfectly matches Freeman's unscaled raw betweenness
  Betweenness = betweenness(g_sym, directed = FALSE, normalized = FALSE)
)

print("Calculated Centrality Metrics (All 36 Actors):")
print(centrality_df)

# Add betweenness directly to the network nodes
g_sym <- set_vertex_attr(g_sym, "Betweenness", value = centrality_df[["Betweenness"]])

# Add 'name' attribute so geom_node_text knows what to label the nodes
g_sym <- set_vertex_attr(g_sym, "name", value = as.character(1:36))

# Build the visual
set.seed(42) # Set seed for reproducible layout
visual <- ggraph(g_sym, layout = "fr") + 
  geom_edge_link(alpha = 0.3, color = "purple") + 
  geom_node_point(aes(size = Betweenness, color = Betweenness)) + 
  scale_size_continuous(range = c(2, 10)) +
  scale_color_viridis_c(option = "ice") +
  geom_node_text(aes(label = name), vjust = 1.5, size = 3.5) +
  theme_void() + 
  labs(
    title = "Silicon Systems 'Actual' Advice Network",
    # subtitle = "Node size and color correspond to Betweenness Centrality",
    color = "Betweenness", 
    size = "Betweenness"
  )

print(visual)


krackhardt_table1 <- tibble(
  Actor = c(1,2,3,4,5,6,7,8,9,10,11,12,14,15,16,17,18,19,20,21,
            22,23,25,26,27,28,29,30,31,32,33,34,36),
  Published_Advice_Cent = c(0.82, 0.14, 0.00, 0.00, 119.77, 37.18, 1.15, 0.40, 0.00, 9.48, 
                            0.00, 14.54, 0.00, 2.79, 19.38, 34.22, 4.75, 97.61, 4.96, 8.16,
                            2.23, 0.14, 33.02, 0.43, 19.14, 0.00, 31.31, 32.65, 0.00, 0.00, 
                            1.63, 0.00, 0.66)
)

comparison_df <- centrality_df %>%
  inner_join(krackhardt_table1, by = "Actor") %>%
  mutate(
    Difference = abs(Betweenness - Published_Advice_Cent),
    Match = Difference <= (0.05*Published_Advice_Cent)
  )

match_rate <- sum(comparison_df$Match) / nrow(comparison_df) * 100

cat(sprintf("\nVerification Complete. Match Rate: %.2f%%\n", match_rate))

mismatches <- comparison_df %>% filter(!Match)
if(nrow(mismatches) > 0) {
  cat("\nWARNING: The following IDs disagreed with Krackhardt's Table 1:\n")
  print(mismatches)
} else {
  cat("\nAll computed betweenness centralities match Table 1 successfully.\n")
}

