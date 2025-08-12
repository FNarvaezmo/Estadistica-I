# Introducción al concepto
# Las tablas de frecuencia son una herramienta fundamental en estadística que nos permiten organizar
# y resumir un conjunto de datos. Existen dos tipos principales de tablas de frecuencia:

# 1. No agrupadas: En estas, cada valor único de la variable se cuenta y se muestra su frecuencia.
# 2. Agrupadas: Los valores se agrupan en intervalos y se cuenta la frecuencia de los valores dentro de cada intervalo.

# The learningtower package provides data from OECD PISA database. For size reasons only a small subset is provided in the package. Use the function load_student() to access the full data
# Recuerda que algunos paquetes deben ser instalados "una única vez" en cada equipo para esto utilizaremos la siguiente función

install.packages("learningtower")

# Para que los podamos utilizar los paquetes estos debemos cargarlos previamente en la sesión de R en la que estamos trabajando. Para esto tenemos dos opciones

library(learningtower)
require(learningtower)

# Investiga un poco sobre la diferencia entre usar una y otra y la compartes en la próxima sesión.

# Cargamos los datos con los que vamos a trabajar

data <- load_student()

# Si deseamos ver el nombre de las variables utilizamos la función "colnames". De igual forma podemos utilizar la función str para conocer la naturaleza de las variables

colnames(data)
str(data)

# La función más básica para tablas de frecuencia es la función table.

table(data$gender)

# Utilizaremos dos paquetes para hacer tablas de frecuencia. 

library(descriptr)
ds_freq_table(data, internet) # Si tienes problemas puedes asignar el argumento bins
ds_freq_table(data, math)

library(summarytools)
# Style to be used by pander. One of “simple” (default), “grid”, “rmarkdown”, or “jira”. 
freq(data, internet, order = "names", style = "simple") 
freq(data, math) # ¿qué puedes concluir al respecto?

# Tambien podemos construir tablas de contingencia 
ctable(x=data$room,
       y=data$gender,
       prop = "r") # Show row proportion. You can also use c. Try !!!

with(data, 
     print(ctable(x = room, 
                  y = gender, 
                  prop     = 'n',
                  totals   = FALSE, 
                  headings = FALSE),
           method = "pander") # Please try "render" when using RMarkdown
)

# Siempre puedes encontrar mas de una opción para trabar en R

library(MASS) # Para usar base de datos SURVEY
library(crosstable) # Función para tablas de contingencia
library(dplyr) # Se usa para los pipes (%>%) que facilita la lectura del código y la cadena de operaciones.

CT = crosstable(survey, Smoke, by=Exer, total="both",
                percent_pattern=, percent_digits=0) %>%
  as_flextable()
CT

# %>% (pipe operator): Se usa para encadenar operaciones de manera que la salida de una función se convierte en la entrada de la siguiente, facilitando la lectura del código.

# Dataset idiomas

set.seed(123)
idiomas <- data.frame(
  estudiante_id = 1:50,
  edad = sample(18:30, 50, replace = TRUE),
  genero = sample(c("Masculino", "Femenino", "No Binario"), 50, replace = TRUE),
  idioma_estudio = sample(c("Inglés", "Francés", "Alemán", "Italiano", "Portugués"), 50, replace = TRUE),
  nivel_competencia = sample(c("A1", "A2", "B1", "B2", "C1", "C2"), 50, replace = TRUE),
  promedio = round(runif(50, 60, 100), 1),
  horas_exposicion = sample(5:20, 50, replace = TRUE),
  intercambio = sample(c("Sí", "No"), 50, replace = TRUE)
)
