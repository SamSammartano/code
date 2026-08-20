library(tidyverse)

set.seed(123)

diamonds_50000 <- diamonds |>
	slice_sample(n = 50000)

hist_p <- ggplot(diamonds_50000, aes(x = carat)) +
	geom_histogram(binwidth = 0.1, color = "white") +
	labs(
		title = "Diamond carat weights",
		x = "Carat",
		y = "Count"
	)

ggsave(plot = hist_p, file = "diamonds.png")