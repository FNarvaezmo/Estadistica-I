# ¡Bienvenidos a R!
# Este es un breve tutorial para que empieces a usar R en tus estudios.
# No necesitas tener conocimientos previos, solo sigue los pasos y observa qué pasa.

# 1. ¿Qué es R?
# R es un lenguaje de programación que nos permite hacer cálculos, analizar datos y crear gráficos.
# Hoy veremos algunos conceptos básicos.

# 2. Operaciones básicas
# Vamos a empezar con operaciones matemáticas simples. Escribe el código y presiona 'Enter' para ver el resultado.

2 + 3   # Suma
5 - 1   # Resta
4 * 2   # Multiplicación
8 / 2   # División

# 3. Asignación de valores
# Puedes guardar un valor en una variable y usarlo después. 
# Piensa en una variable como una caja donde guardas algo que quieres usar más tarde.

edad_promedio <- 5    # Guardamos la edad promedio de un grupo de niños
numero_de_ninos <- 30 # Guardamos el número de niños en el grupo

# 📌 Operaciones con variables
cat("🔹 Operaciones matemáticas básicas:\n")
num1 <- 5
num2 <- 3
suma <- num1 + num2
resta <- num1 - num2
multiplicacion <- num1 * num2
division <- num1 / num2

# Mostrar resultados
cat("Suma:", suma, "\n")
cat("Resta:", resta, "\n")
cat("Multiplicación:", multiplicacion, "\n")
cat("División:", division, "\n\n")

# 4. Creación de vectores y data frame
# Un vector es una colección de valores. Por ejemplo, podemos guardar las edades de los niños en un vector.

edades <- c(4, 5, 5, 6, 4, 5, 6, 4, 5, 5)
edades   # Al escribir el nombre de la variable, R nos muestra su contenido

elementos <- c("Hidrógeno", "Oxígeno", "Carbono", "Nitrógeno")
pesos_atomicos <- c(1.008, 16.00, 12.01, 14.01)


# 📌 DataFrames: Creación de tablas de datos químicas
cat("🔹 Creación de un DataFrame:\n")
datos_quimicos <- data.frame(Elemento = elementos, Peso_Atomico = pesos_atomicos)
print(datos_quimicos)

# 5. Calcular la media de las edades
# Podemos calcular la media (promedio) de las edades con la función 'mean'.

media_edades <- mean(edades)
media_edades

# 6. Crear un gráfico simple
# Ahora vamos a visualizar los datos en un gráfico. No te preocupes por entender cada detalle, 
# solo observa cómo R puede ayudarte a ver los datos de manera diferente.

hist(edades, main = "Histograma de Edades", xlab = "Edades", col = "skyblue")

# 7. Usando texto
# También podemos trabajar con texto en R. Por ejemplo, vamos a crear un saludo personalizado.

nombre <- "Isabella"
saludo <- paste("Hola,", nombre, "! Bienvenida a R.")
saludo

# 8. Paquetes en R
# R tiene una gran cantidad de funciones adicionales que están organizadas en paquetes.
# Estos paquetes se pueden instalar y cargar según sea necesario.

# Instalar un paquete (esto se hace una sola vez)
# install.packages("readr")

# Cargar un paquete (esto se hace cada vez que quieras usarlo)
library(readr)

# 9. Leer datos desde un archivo
# Ahora vamos a leer un archivo CSV que contiene datos de ejemplo.
# Asegúrate de tener un archivo llamado "datos.csv" en tu carpeta de trabajo.

datos <- read_csv("datos.csv")
datos   # Esto mostrará los datos que hemos cargado

# 10. Trabajando con los datos
# Podemos usar las funciones básicas de R para explorar los datos.
# Vamos a ver las primeras filas del conjunto de datos.

head(datos)

# 11. Guardar resultados en un archivo
# Podemos guardar los resultados en un archivo para usarlos después. Aquí guardaremos las edades en un archivo de texto.

write.table(edades, file = "edades.txt", row.names = FALSE, col.names = FALSE)

# 12. Finalizando
# ¡Eso es todo por ahora! Esto es solo el comienzo de lo que puedes hacer con R.
# A medida que avances, verás cómo R puede ayudarte a analizar datos y crear gráficos de manera fácil y divertida.
