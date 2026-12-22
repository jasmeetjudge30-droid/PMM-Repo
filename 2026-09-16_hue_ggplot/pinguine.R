# HÜ SA-01 - Daten visualisieren
# install.packages(c("tidyverse", "palmerpenguins"))  # nur einmal nötig
library(tidyverse)
library(palmerpenguins)

# 1. Überblick
glimpse(penguins)

# 2. Flossenlänge und Körpermasse
p2 <- ggplot(penguins,
             aes(x = flipper_length_mm, y = body_mass_g, color = species)) +
  geom_point() +
  labs(x = "Flossengröße (mm)", y = "Körpermasse (g)")
ggsave("plot2_flosse_masse.png", p2, width = 7, height = 5, dpi = 120)

penguins |>
  filter(!is.na(body_mass_g)) |>
  group_by(species) |>
  summarise(n = n(), masse = mean(body_mass_g),
            r = cor(flipper_length_mm, body_mass_g)) |>
  print()

# 3a. Feste Farbe gegen Farbe aus den Daten
p3a <- ggplot(penguins, aes(x = species, y = body_mass_g)) +
  geom_point(color = "red")
p3b <- ggplot(penguins, aes(x = species, y = body_mass_g, color = species)) +
  geom_point()
ggsave("plot3a_rot.png", p3a, width = 7, height = 5, dpi = 120)
ggsave("plot3a_art.png", p3b, width = 7, height = 5, dpi = 120)

# 3b. Das + am Zeilenanfang (absichtlich falsch, Fehler wird abgefangen)
fehler <- try({
  ggplot(penguins, aes(x = body_mass_g))
  + geom_histogram(binwidth = 250)
}, silent = TRUE)
cat(fehler)

# 4. Eigene Frage: Schnabellänge und Schnabeltiefe
p4 <- ggplot(penguins,
             aes(x = bill_length_mm, y = bill_depth_mm, color = species)) +
  geom_point() +
  geom_smooth(method = "lm") +
  labs(x = "Schnabellänge (mm)", y = "Schnabeltiefe (mm)", color = "Art")
ggsave("plot4_schnabel.png", p4, width = 7, height = 5, dpi = 120)

cat("r gesamt:", cor(penguins$bill_length_mm, penguins$bill_depth_mm,
                     use = "complete.obs"), "\n")
penguins |>
  filter(!is.na(bill_length_mm)) |>
  group_by(species) |>
  summarise(r = cor(bill_length_mm, bill_depth_mm)) |>
  print()
