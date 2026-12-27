# Krackhardt (1990) Silicon Systems advice network -- standalone R script
#
# Run from the repository root:
#   Rscript R/krackhardt_advice_network.R
# Requires the igraph package (dplyr/tibble/ggraph only for the plot section
# of the original script, which is preserved in
# original-scripts/krackhardt-original.R).
#
# Data: data/krackhardt_css_ties.csv holds every reported tie (value 1) from
# the 33 respondents' 36x36 cognitive-social-structure matrices transcribed
# in the original workbook (respondents 13, 24, 35 are missing). All cells not listed are 0. This script rebuilds the locally
# aggregated structure (LAS) exactly as the original script did, then
# computes density and centrality on the symmetrised network and verifies
# betweenness against Krackhardt's Table 1.
#
# Note: recomputing from the original data gives 147 directed LAS ties
# (density 0.117) and 123 symmetrised ties (density 0.195), and Actor 1 has
# degree 4. See docs/validation-notes.md for the verification details.

library(igraph)

n_actors <- 36
ties <- read.csv("data/krackhardt_css_ties.csv")
respondents <- sort(unique(ties$respondent))
cat("Respondents:", length(respondents),
    " Missing:", paste(setdiff(1:n_actors, respondents), collapse = ", "), "\n")

# Rebuild each respondent's 36x36 matrix
css_array <- array(NA, dim = c(n_actors, n_actors, n_actors))
for (k in respondents) {
  mat <- matrix(0, n_actors, n_actors)
  sub <- ties[ties$respondent == k, ]
  mat[cbind(sub$actor_i, sub$actor_j)] <- 1
  css_array[, , k] <- mat
}

# Locally aggregated structure (LAS), as in the original script
R_star <- matrix(0, n_actors, n_actors)
for (i in 1:n_actors) {
  for (j in 1:n_actors) {
    if (i == j) next
    i_present <- i %in% respondents
    j_present <- j %in% respondents
    if (i_present && j_present) {
      R_star[i, j] <- as.integer(css_array[i, j, i] == 1 && css_array[i, j, j] == 1)
    } else if (i_present) {
      R_star[i, j] <- css_array[i, j, i]
    } else if (j_present) {
      R_star[i, j] <- css_array[i, j, j]
    } else {
      votes <- sum(css_array[i, j, respondents] == 1, na.rm = TRUE)
      R_star[i, j] <- as.integer(votes / length(respondents) >= 0.5)
    }
  }
}

R_sym <- matrix(as.integer(R_star == 1 | t(R_star) == 1), n_actors, n_actors)
diag(R_sym) <- 0

g_directed <- graph_from_adjacency_matrix(R_star, mode = "directed", diag = FALSE)
g_sym <- graph_from_adjacency_matrix(R_sym, mode = "undirected", diag = FALSE)

cat(sprintf("Directed LAS network: %d ties, density %.4f\n",
            ecount(g_directed), edge_density(g_directed)))
cat(sprintf("Symmetrised network:  %d ties, density %.4f\n",
            ecount(g_sym), edge_density(g_sym)))

centrality_df <- data.frame(
  Actor = 1:n_actors,
  Degree = degree(g_sym),
  Closeness = closeness(g_sym, normalized = FALSE),
  Betweenness = betweenness(g_sym, directed = FALSE, normalized = FALSE)
)
print(centrality_df)

# Verification against Krackhardt's Table 1 (published values as entered in
# the original script)
krackhardt_table1 <- data.frame(
  Actor = c(1,2,3,4,5,6,7,8,9,10,11,12,14,15,16,17,18,19,20,21,
            22,23,25,26,27,28,29,30,31,32,33,34,36),
  Published_Advice_Cent = c(0.82,0.14,0.00,0.00,119.77,37.18,1.15,0.40,0.00,9.48,
                            0.00,14.54,0.00,2.79,19.38,34.22,4.75,97.61,4.96,8.16,
                            2.23,0.14,33.02,0.43,19.14,0.00,31.31,32.65,0.00,0.00,
                            1.63,0.00,0.66)
)
comparison <- merge(centrality_df, krackhardt_table1, by = "Actor")
comparison$Difference <- abs(comparison$Betweenness -
                             comparison$Published_Advice_Cent)
comparison$Match <- comparison$Difference <= 0.05 * comparison$Published_Advice_Cent
cat(sprintf("\nVerification match rate: %.2f%% (%d/%d)\n",
            100 * mean(comparison$Match), sum(comparison$Match), nrow(comparison)))
print(comparison[!comparison$Match, ], row.names = FALSE)

plot(g_sym, vertex.size = 5 + centrality_df$Betweenness / 10,
     vertex.label = 1:n_actors,
     main = "Silicon Systems 'Actual' Advice Network (size = betweenness)")
