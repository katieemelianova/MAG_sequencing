library(microViz)
library(DESeq2)
library(dplyr)
library(magrittr)
library(readr)
library(stringr)
library(tidyverse)
library(DESeq2)
library(phyloseq)
library(patchwork)
library(vegan)
library(webshot2)
library(sf)
library(mapview)
library(leaflet)
library(png)




######################################################################
#          functional annotation info for taxa from Rolando paper    #
######################################################################


functional <- readxl::read_xlsx("/Users/katieemelianova/Desktop/Spartina/JR_functionally_annotated_genera.xlsx", skip=2) %>% 
  dplyr::select("S/Sulfate reducing genera", "Sulfur oxidizing genera", "Iron oxidizing genera", "Nitrifying genera") %>%
  set_colnames(c("sulfate_reducers", "sulfur_oxidisers", "iron_oxidisers", "nitrifiers"))

sulfate_reducers <- functional %>% dplyr::select(sulfate_reducers) %>% drop_na() %>% pull() %>% str_replace_all("_", " ")
sulfur_oxidisers <- functional %>% dplyr::select(sulfur_oxidisers) %>% drop_na() %>% pull() %>% str_replace_all("_", " ")
iron_oxidisers <- functional %>% dplyr::select(iron_oxidisers) %>% drop_na() %>% pull() %>% str_replace_all("_", " ")
nitrifiers <- functional %>% dplyr::select(nitrifiers) %>% drop_na() %>% pull() %>% str_replace_all("_", " ")

# removing arcbacter because only one of them is a sulfur oxidiser
sulfur_oxidisers <- sulfur_oxidisers[sulfur_oxidisers != "Arcobacter"]

#####################################################
#           Read in RDS and sample data             # 
#####################################################

phylo_rennes <- readRDS("/Users/katieemelianova/Desktop/Spartina/JMF_results/JMF-2508-06_16S_raw_phyloseq.rds")
sample_info <- read_tsv("/Users/katieemelianova/Desktop/Spartina/Spartina2025//Rennes_Sampling.tsv") %>% 
  dplyr::select(Locality, Species, `Sample number`)

##############################################
#    filter on prevalence, set metadata      # 
##############################################

# abundance and prevalence filter
phylo_rennes <- tax_filter(
  phylo_rennes,
  min_prevalence = 10,
  prev_detection_threshold = 5,
  min_total_abundance = 5,
  min_sample_abundance = 5)

# sample names currently in format "1058 r", split this and set sample ID as the number 
# and compartment as the letter translated to the compartment name
phylo_rennes@sam_data
phylo_rennes@sam_data$User_sample_ID_number <- phylo_rennes@sam_data %>% data.frame() %>% pull(User_sample_ID) %>% str_split_i(" ", 1)
phylo_rennes@sam_data$compartment <- phylo_rennes@sam_data %>% data.frame() %>% pull(User_sample_ID) %>% str_split_i(" ", 2) %>% 
  str_replace("root", "r") %>%
  str_replace("rhizome", "z") %>%
  str_replace("soil", "s") %>%
  str_replace("r", "Root") %>%
  str_replace("z", "Rhizome") %>%
  str_replace("s", "Rhizosphere") %>% 
  replace_na('Unknown')

# set locality and species as metadata slots
phylo_rennes@sam_data$Locality <- phylo_rennes@sam_data %>% data.frame() %>% left_join(sample_info, by = c("User_sample_ID_number" = "Sample number")) %>% pull(Locality) %>% replace_na('Unknown')
phylo_rennes@sam_data$Species <- phylo_rennes@sam_data %>% data.frame() %>% left_join(sample_info, by = c("User_sample_ID_number" = "Sample number")) %>% pull(Species) %>% replace_na('Unknown')
phylo_rennes@sam_data$Species %<>% 
  str_replace("Spartina alternifllora", "S. alterniflorus") %>%
  str_replace("Spartina maritima", "S. maritimus") %>%
  str_replace("Spartina anglica", "S. anglicus")

phylo_rennes@sam_data %>% data.frame() %>% dplyr::select(JMF_library_ID, compartment, Species, Locality)


library(vroom)
myfiles <- list.files(path = ".", pattern="*.tsv", recursive = TRUE)
names(myfiles) <- myfiles %>% substr(1, 16) %>% paste0("A")
classified_mags <- vroom(myfiles, id = "file", delim = "\t")

pal15 <- c(
  "#E6194B",  # 1  crimson red
  "#2E9E44",  # 2  green
  "#4363D8",  # 3  royal blue
  "#FFD60A",  # 4  bright yellow
  "#F58231",  # 5  orange
  "#00C2D1",  # 6  cyan
  "#7B2D8E",  # 7  purple
  "#A6D81B",  # 8  lime
  "#FF4FA3",  # 9  hot pink
  "#0B5D5E",  # 10 deep teal
  "#A0A0A0",  # 11 mid grey
  "#7F4A22",  # 12 brown
  "#B8A9E8",  # 13 lavender
  "#2F2F2F",  # 14 charcoal
  "#8C1C13"   # 15 maroon
)

phyla <- c("Acidobacteriota", "Actinomycetota", "Bacillota", "Bacteroidota",
           "Campylobacterota", "Chloroflexota", "Desulfobacterota",
           "Myxococcota_A", "Pseudomonadota", "Spirochaetota",
           "UBA10199", "Verrucomicrobiota")

phyla_cols <- setNames(pal15[1:length(phyla)], phyla)



mag_info <- classified_mags %>% dplyr::select(file, classification, user_genome) %>%
  mutate(placeholder=str_split_i(file, "/", 2) %>% substr(1, 16)) %>%
  mutate(JMF_library_ID=paste0(placeholder, "A")) %>%
  mutate(bin_id=paste(placeholder, user_genome, sep="_")) %>%
  dplyr::select(-c(placeholder, file, user_genome)) %>%
  separate(
    classification,
    c("domain", "phylum", "class", "order", "family", "genus", "species"),
    sep = ";") %>%
  dplyr::select(-c(domain, species)) %>%
  left_join((phylo_rennes@sam_data %>% data.frame()), by="JMF_library_ID") %>%
  dplyr::select(c("bin_id", "compartment", "Locality", "Species", "phylum", "class", "genus", "Species")) %>%
  mutate(phylum = str_replace(phylum, "p__", ""),
         genus = str_replace(genus, "g__", "")) %>%
  filter(!(genus == ""))


mag_plot <- mag_info %>%
  ggplot(aes(x=Species, y = genus, color = phylum)) + 
  geom_point(size=9) +
  facet_wrap(~Species, drop = TRUE, scales="free_x") +
  theme(panel.background = element_blank(),
        panel.grid.major = element_line(colour = "grey70", linewidth = 0.1),
        axis.ticks = element_blank(),
        axis.title = element_blank(),
        strip.text.x = element_text(size=21, face="bold.italic"),
        strip.background = element_blank(),
        legend.text=element_text(size=25),
        axis.text = element_text(size=25),
        axis.text.x = element_blank(),
        legend.title = element_blank()) +
  scale_colour_manual(values=pal15)


spartina_sampling <- read_tsv("/Users/katieemelianova/Desktop/Spartina/Spartina2025/Rennes_Sampling.tsv")
m <- phylo_rennes@sam_data %>% data.frame() %>% 
  dplyr::select(JMF_library_ID, User_sample_ID_number, compartment, Species, Locality) %>% 
  filter(JMF_library_ID %in% test) %>%
  inner_join(spartina_sampling, by = c("User_sample_ID_number" = "Sample number")) %>%
  rename("Locality" = "Locality.x") %>%
  st_as_sf(coords = c("Longitude", "Latitude"), crs=4642) %>%
  mapview(zcol=c("Locality"), col.regions = c("plum2", "darkolivegreen3", "dodgerblue3", "darkgoldenrod1", "firebrick2"), cex=15,
          map.types = c("OpenStreetMap"), layer.name = ' ')


final_map <- m@map %>%
  addProviderTiles(providers$Stadia.AlidadeSmooth,
                   options = providerTileOptions(apikey = "cb1_5onr_1_b776a9f19c6bdaf90ae71108")) %>%
  onRender("
    function(el, x) {
      this.zoomControl.remove();
      this.attributionControl.remove();
      setTimeout(function() {
        el.querySelectorAll('.leaflet-control-scale, .leaflet-control-layers')
          .forEach(function(e) { e.remove(); });
      }, 200);
    }
  ")

###################################
#     now save as png in window   #
###################################

map_pic <- ggplot() + 
  theme(panel.background = element_blank(),
        plot.margin = margin(0,0,0,0, "cm")) + 
  cowplot::draw_image("spartina_map.png", x = 0, y = 0, width = 1, height =1)

mag_info_grob <- mag_info %>% 
  group_by(Locality) %>%
  count(Species) %>% 
  rename("MAGs Recovered" = "n") %>%
  flextable() %>% 
  align(align = "center", part = "all") %>%
  fontsize(size = 70000, part = "body") %>%
  fontsize(size = 80000, part = "header") %>% 
  italic(j = "Species", italic = TRUE, part = "body") %>%
  bold(bold = TRUE, part = "header") %>%
  gen_grob()

#right <- wrap_elements(mag_info_grob) / wrap_elements(map_pic)
right <- wrap_elements(mag_info_grob) / wrap_elements(map_pic) + 
  plot_layout(heights = c(1, 2))

png("testing.png", width=1800, height=1000)
(mag_plot | plot_spacer() | right | plot_spacer()) + plot_layout(widths = c(1, 0.1, 1.7, 0.01)) + plot_annotation(tag_levels = "A") & theme(plot.tag = element_text(size = 38, face = "bold"))
dev.off()





