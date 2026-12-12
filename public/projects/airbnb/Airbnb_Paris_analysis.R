#Topic: Determinants of Pricing in Paris
# Prices labelled in USD, as described on the Kaggle dataset page.

# install.packages("stargazer")
library(tidyverse)
library(scales)
library(fastDummies)
library(stargazer)


# DATA IMPORT
data_raw = read_csv("Listings.csv")  # download Listings.csv from the Kaggle dataset

#Keep only Paris data 
airbnb_paris = data_raw %>%
  filter(city == "Paris") %>% 
  select(price, neighbourhood, room_type, review_scores_rating, city)


#Remove any rows with NA in these variables 
airbnb_paris = airbnb_paris %>% 
  drop_na()

#Check Distribution of Prices
summary(airbnb_paris$price)

ggplot(airbnb_paris, aes(x = price)) +
  geom_histogram(fill = "lightblue", color = "white", bins = 30) +
  labs(title = "Distribution of Airbnb Prices in Paris",
       x = "Price per night ($)",
       y = "Count") +
  theme_minimal()

#Eliminate Outliers
airbnb_paris = airbnb_paris %>% 
  filter(between(price, 30, 300))

ggplot(airbnb_paris, aes(x = price)) +
  geom_histogram(fill = "lightblue", color = "white", bins = 30) +
  labs(title = "Distribution of Airbnb Prices in Paris ($30 to $300)",
       x = "Price per night ($)",
       y = "Count") +
  theme_minimal()

# STEP 2 DESCRIPTIVE STATISTICS
# 1. General Summary of the Target Variable (Price)
summary(airbnb_paris$price)

# 2. Average Price by room type
airbnb_paris %>%
  group_by(room_type) %>%
  summarise(avg_price = mean(price),
            med_price = median(price),
            listings = n())
    

# 3. Price by Neighborhood (Location Effect)
# This finds the top 5 most expensive districts for your report.
airbnb_paris %>%
  group_by(neighbourhood) %>%
  summarise(Average_Price = mean(price),
            Median_Price = median(price),
            Count = n()) %>%
  arrange(desc(Average_Price)) %>% 
  head(5)

# 4. Correlation Check (Reputation Effect)
# Does a higher rating actually mean a higher price?
cor(airbnb_paris$price, airbnb_paris$review_scores_rating, use = "complete.obs")
 
  
# STEP 3: VISUALIZATION
  
# For formatting currency (e.g., $100)
# GRAPH 1: STRUCTURE EFFECT (Room Type vs. Price)
# ------------------------------------------------------------------------------
p1 = ggplot(airbnb_paris, aes(x = room_type, y = price, fill = room_type)) +
  geom_boxplot(alpha = 0.6, outlier.color = "black", outlier.alpha = 0.1) +
  scale_y_continuous(labels = dollar_format(prefix = "$", suffix = "")) +
  labs(x = "Room Type", 
       y = "Price per night ($)",
       title = "Structure Effect: Price by Room Type") +
  theme_minimal() +
  theme(legend.position = "none",
        plot.title = element_text(hjust = 0.5, face='bold'),
        axis.title.x = element_text(face='bold'),
        axis.title.y = element_text(face='bold'))
  
  print(p1)
  ggsave("Graph1_Structure.png", p1, width = 8, height = 6)
  
  
  
# GRAPH 2: LOCATION EFFECT (Top 10 Districts)
# 1. Identify the Top 10 most popular neighborhoods
top_neighborhood = airbnb_paris %>% 
  count(neighbourhood, sort = TRUE) %>% 
  head(10) %>% 
  pull(neighbourhood)
  
# 2. Create the Plot (Filtered for Top 10)
p2 = airbnb_paris %>%
  filter(neighbourhood %in% top_neighborhood) %>%
  ggplot(aes(x = reorder(neighbourhood, price), y = price, fill = neighbourhood)) +
  geom_boxplot(alpha = 0.6, outlier.shape = NA) +
  scale_y_continuous(labels = dollar_format(prefix = "$", suffix = "")) +
  labs(x = "Neighborhood", 
       y = "Price per night ($)",
       title = "Location Effect: Price by Neighbourhood (Top 10)") +
  theme_minimal() +
  theme(legend.position = "none",
        plot.title = element_text(hjust = 0.5, face='bold'),
        axis.title.x = element_text(face='bold'),
        axis.title.y = element_text(face='bold'),
        axis.text.x = element_text(angle = 45))

  print(p2)
  ggsave("Graph2_Location.png", p2, width = 8, height = 6)
  
# GRAPH 3: REPUTATION EFFECT (Rating vs. Price)
# ------------------------------------------------------------------------------
p3 <- airbnb_paris %>%
  sample_n(2000) %>%  # Sample 2000 points to keep the plot clean
  ggplot(aes(x = review_scores_rating, y = price)) +
  geom_point(alpha = 0.3, color = "darkblue") +
  geom_smooth(method = "lm", color = "red", se = FALSE) +# Trend line
  labs(x = "Review Score (0-100)", 
       y = "Price per night ($)",
       title = "Reputation Effect: Rating vs. Price") +
    theme_minimal()
  
  print(p3)
  ggsave("Graph3_Reputation.png", p3, width = 8, height = 6)
  
# ------------------------------------------------------------------------------
# STEP 4: ECONOMETRIC ANALYSIS
# MODEL 1: LOCATION ONLY
# "How much of the price is determined just by the neighborhood?"
airbnb_paris = airbnb_paris %>% 
  dummy_cols(select_columns = 'neighbourhood')
  
  #Remove other columns and reference neighborhood: neighbourhood_Batignolles
reg1_data = airbnb_paris %>% 
  select(-c(neighbourhood, room_type, review_scores_rating, city, `neighbourhood_Batignolles-Monceau`))
  
reg1 = lm(price ~ ., data = reg1_data)
summary(reg1)

#Output summary as html  
stargazer(reg1, type = 'html', out='regression1.html')

# MODEL 2: LOCATION + STRUCTURE
# "If we add Room Type, how much better does our model get?"
airbnb_paris = airbnb_paris %>% 
  dummy_cols(select_columns = 'room_type')

#Remove other columns, reference room type and reference neighborhood:
reg2_data = airbnb_paris %>% 
  select(-c(neighbourhood, room_type, `room_type_Entire place`, review_scores_rating, city, `neighbourhood_Batignolles-Monceau`))

reg2 = lm(price ~ ., data = reg2_data)
summary(reg2)

#Output summary as html  
stargazer(reg2, type = 'html', out='regression2.html')

#Compare side by side
stargazer(reg1, reg2, 
          type = "html",
          title = "Regression Results",
          column.labels = c("Model 1", "Model 2"),
          out = "regressionComparison.html")
