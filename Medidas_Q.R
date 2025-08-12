# Cargar las librerías necesarias
library(dplyr)     # Manipulación de datos
library(ggplot2)   # Visualización de datos
library(e1071)     # Para el cálculo de la kurtosis y skewness
library(modeest)   # Para calcular la moda
library(goeveg)    # Para calcular el coeficiente de variación

# 1. Cargar base de datos

datos <- ggplot2::diamonds
datos <- diamonds

# Ver los primeros registros del conjunto de datos
head(datos)

# 2. Medidas de tendencia central
mean(datos$carat)
median(datos$carat)
mfv(datos$cut)


# 3. Medidas de dispersión
var(datos$carat)
sd(datos$carat)
range(datos$carat)
diff(range(datos$carat))
IQR(datos$carat)
cv(datos$carat, na.rm = FALSE)
sd(datos$carat)/mean(datos$carat)

# 4. Medidas de posición (cuartiles y percentiles)
quantile(datos$carat, probs = c(0.25, 0.5, 0.75))
quantile(datos$carat, probs = 0.90)


# 5. Medidas de forma (asimetría y curtosis)
skewness(datos$carat)
kurtosis(datos$carat)


# 6. Visualización de los datos
# Histograma
ggplot(datos, aes(x = carat)) + 
  geom_histogram( fill = "skyblue", color = "black") + 
  labs(title = "Histograma del peso", x = "Peso", y = "Frecuencia")

# Boxplot
ggplot(datos, aes(x = carat)) + 
  geom_boxplot(fill = "lightgreen", color = "black") +
  labs(title = "Diagrama de Caja del peso", y = "Peso")

# Gráfico de dispersión para observar la tendencia central
ggplot(datos, aes(y = carat, x = cut)) +
  geom_point(color = "blue") +
  geom_hline(yintercept = mean(datos$carat), color = "red", linetype = "dashed", size = 1) +
  labs(title = "Dispersión del peso con el corte", x = "Corte", y = "Peso")+
  theme_minimal()

# Funciónes recomendada

summary((datos$carat))
summary(datos)
library(DescTools)
Desc(datos$carat,plotit = F)
