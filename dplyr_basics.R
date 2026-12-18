require(tidyverse)
data()
View(starwars)
starwars%>%
  select(gender, mass,height, species) %>%
  filter(species == "Human")%>%
  na.omit() %>%
  mutate(height = height/100)%>%
  mutate(BMI = mass/height^2)%>%
  group_by(gender)%>%
  summarise(Average_BMI = mean(BMI))


view(msleep)
my_data = msleep%>%
  select(name, sleep_total) %>%
  filter(!sleep_total>18)
my_data

my_data = msleep%>%
  select(name, order, bodywt, sleep_total) %>%
  filter(order == "Primates"| bodywt>20)

my_data

my_data = msleep%>%
  select(name, sleep_total)%>%
  filter(name == "Cow"|
           name=="Dog"|
           name== "Goat")
my_data

my_data = msleep%>%
  select(name, sleep_total)%>%
  filter(name %in% c("Cow", "Dog", "Horse"))
my_data

my_data = msleep%>%
  select(name, sleep_total)%>%
  filter(between(sleep_total, 16, 18))
my_data

my_data = msleep%>%
  select(name, sleep_total)%>%
  filter(near(sleep_total, 17, tol=0.5))
my_data

my_data = msleep%>%
  select(name, conservation, sleep_total)%>%
  filter(!is.na(conservation))
my_data


#Group by and summarise 
names(msleep)
msleep%>%
  drop_na(sleep_rem, vore)%>%
  group_by(vore)%>%
  summarise('Average total sleep' = mean(sleep_total),
            'Maximum rem sleep' = max(sleep_rem))%>%
  View


str(starwars)
glimpse(starwars)
dim(starwars)
head(starwars)

View(sort(table(starwars$hair_color), decreasing=TRUE))
barplot(sort(table(starwars$hair_color), decreasing = TRUE))

starwars%>%
  select(hair_color)%>%
  count(hair_color)%>%
  arrange(desc(n))%>%
  View()

View(starwars[is.na(starwars$hair_color),])
boxplot(starwars$height)


#Cleaning data 
glimpse(starwars)
class(starwars$gender)
unique(starwars$gender)
starwars$gender = as.factor(starwars$gender)
class(starwars$gender)
starwars$gender = factor((starwars$gender), 
                         levels = c("masculine", 
                                    "feminine"))
levels(starwars$gender)

