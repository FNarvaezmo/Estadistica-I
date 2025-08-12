# Script de Introducción a la Visualización de Datos en R
# Versión para Estudiantes de Licenciatura en Química

# Cargamos el paquete ggplot2, que se utilizará para crear gráficos
if (!require(ggplot2)) {       # Verifica si el paquete ggplot2 está instalado
  install.packages("ggplot2")  # Si no está instalado, lo instala
}
library(ggplot2)  # Carga el paquete ggplot2

# Usamos la base de datos `mtcars` que ya está disponible en R.
data("mtcars")  # Carga la base de datos mtcars

# 1. Diagrama de Barras: Cantidad de cilindros (cyl) por modelo
# El uso de factor(cyl) es necesario porque la naturaleza de la variable
# es numérica.
ggplot(mtcars, aes(x = factor(cyl),fill = factor(cyl))) +  # Mapea la variable `cyl` al eje x
  geom_bar() +  # Se define la geometría del gráfico, si se desea ajustar color usar fill aquí
  geom_text(stat = "count", aes(label = after_stat(count)), vjust = 3.5) +  # Agrega los valores sobre cada barra
  labs(title = "Diagrama de Barras: Cantidad de Cilindros", 
       x = "Cilindros", y = "Frecuencia") + # Titulos y nombres de ejes
  scale_fill_brewer(palette = "Set2") + # Utiliza una paleta de colores predefinida
  theme_minimal()  # (classic, dark, get, gray, grey, light, linedraw, replace, set, test, update, void, )

# 2. Histograma: Distribución de la Potencia del Motor (hp)
ggplot(mtcars, aes(x = hp)) +  # Mapea la variable `hp` al eje x
  geom_histogram(fill = "darkgreen", color = "black",bins = 10) +  # Agrega un histograma con barras de color verde oscuro y bordes negros
  labs(title = "Histograma: Potencia del Motor", 
       x = "Potencia (hp)", y = "Frecuencia") +  # Titulos y nombres de ejes
  theme_minimal()  # Aplica un tema minimalista al gráfico

# 3. Boxplot: Comparación del Consumo de Combustible (mpg) según el Número de Cilindros
ggplot(mtcars, aes(x = factor(cyl), y = mpg, fill = factor(cyl))) +  # Mapea `cyl` al eje x y `mpg` al eje y, coloreando según `cyl`
  geom_boxplot() +  # Agrega un gráfico de cajas (boxplot)
  labs(title = "Boxplot: Consumo de Combustible según Cilindros",  
       x = "Cilindros", y = "Millas por Galón (mpg)") +  # Titulos y nombres de ejes
  theme_minimal()  # Aplica un tema minimalista al gráfico

# 4. Diagrama de Dispersión: Relación entre Peso (wt) y Potencia (hp)
ggplot(mtcars, aes(x = wt, y = hp)) +  # Mapea `wt` al eje x y `hp` al eje y
  geom_point(color = "red") +  # Agrega un gráfico de puntos (scatter plot)
  labs(title = "Diagrama de Dispersión: Peso vs Potencia",  
       x = "Peso (1000 lbs)", y = "Potencia (hp)") +  # Titulos y nombres de ejes
  theme_minimal()  # Aplica un tema minimalista al gráfico

# 5. Diagrama Circular: Proporción de Cilindros
# Creamos un diagrama de pastel (circular) a partir de la frecuencia de cilindros en la base de datos
library(magrittr)
require(dplyr)
cyl_data <- mtcars %>% 
  group_by(cyl) %>%           # Agrupa los datos por la variable 'cyl'
  summarise(count = n()) %>%   # Cuenta la cantidad de observaciones por cada grupo de 'cyl'
  mutate(prop = count / sum(count) * 100,  # Calcula el porcentaje que representa cada grupo
         label = paste0(round(prop, 1), "%"))  # Crea una etiqueta con el porcentaje redondeado a 1 decimal

ggplot(cyl_data, aes(x = "", y = prop, fill = factor(cyl))) +  # Mapea `prop` al eje y y `cyl` al color de las secciones
  geom_bar(width = 1, stat = "identity") +  # Agrega un gráfico de barras ajustado para crear el diagrama circular
  coord_polar("y") +  # Convierte el gráfico de barras en un diagrama circular (de pastel)
  geom_text(aes(label = label), position = position_stack(vjust = 0.5)) +  # Agrega valores a cada parte del pastel
  labs(title = "Diagrama Circular: Proporción de Cilindros",  
       fill = "Cilindros") +  # Titulos y nombres de ejes
  theme_void()  # Aplica un tema vacío, eliminando elementos de fondo innecesarios
