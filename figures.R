library(tidyverse)

load("~/Documents/Projects/RSDB/assets/cases_db.Rda")
rs <- read_csv("~/Documents/Projects/RSDB/assets/generic_types_RSDB_new.csv")

rs_types <- read.csv(
    file = "~/Documents/Projects_old/Cascading Effects/data/rs_coords_paper.csv", dec = ".") |>
    as_tibble() |> 
    rename(type = name, long = x, lat = y) |> select(-X) |> 
    mutate(type = str_to_sentence(type)) |> 
    mutate(type = case_when(
        type == "Desertification" ~ "Dryland degradation",
        type == "Wais" ~ "West antarctic ice sheet collapse", 
        .default = type
    ))

#### map ####

world <- ggplot(map_data("world"), aes(x = long, y = lat)) +
    geom_polygon(aes(group = group), color = "grey65",
                 fill = "#f9f9f9", linewidth = 0.1) +
    #coord_map(projection = "mercator" ) #
    coord_quickmap() 

world + 
    # geom_point(data = rs, aes(x = long, y = lat, color = type),
    #            size = 4, alpha = 0.5, show.legend = TRUE) +
    geom_point(
        data = dat |> select(type , long, lat ), 
        aes(x = long, y = lat, color = type), 
        alpha = 0.4, size = 0.5, show.legend = TRUE) +
    scale_colour_hue(
        "Regime shift type", guide = guide_legend(title.position = "top")) +
    labs(title = "Regime shifts documented in the world",
         subtitle = "Big dots are regime shift types, small dots 3722 case studies",
         caption = "Data source: The regime shifts database (www.regimeshifts.org)") +
    theme_void(base_size = 12) +
    theme(legend.position = "bottom")
