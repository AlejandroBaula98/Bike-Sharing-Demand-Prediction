# Bike Sharing Demand Prediction
# Proyecto CD-501 | Grupo 1 | Diciembre 2026
# Integrantes: Oscar Castrillo Obregon, Alejandro Serrano Rodríguez, Vanessa Ulloa Martínez
# Reconstruido del informe HTML CD_501_Avance3_G1(1).html.
# Fuente de datos: https://doi.org/10.24432/C5W894
# Ejecutar desde la carpeta que contiene Bike Sharing Demand.csv o day.csv.
# En RStudio, usar Source with Echo para mostrar las tablas y los gráficos.
# Dependencias: tidyverse, caret, randomForest, rpart, lubridate, knitr.

# Descripción del problema

# Presentación del dataset

# Importar librerías
library(tidyverse)
library(caret)
library(randomForest)
library(rpart)
library(lubridate)
library(knitr)

# Cargar el dataset
# Aceptar el nombre original o day.csv del dataset oficial de UCI.
archivo_datos <- if (file.exists("Bike Sharing Demand.csv")) {
  "Bike Sharing Demand.csv"
} else if (file.exists("day.csv")) {
  "day.csv"
} else {
  stop("No se encontro Bike Sharing Demand.csv ni day.csv en el directorio de trabajo.")
}
datos <- read_csv(archivo_datos, show_col_types = FALSE)
datos$dteday <- as.Date(datos$dteday)
datos$mes <- as.integer(format(datos$dteday, "%m"))
datos$fin_semana <- ifelse(datos$weekday %in% c(0, 6),
                          "Fin de semana", "Lunes a viernes")

# Estructura del archivo

dim(datos)

str(datos)

head(datos)

# Calidad de datos

cat("Filas:", nrow(datos), "\n")

cat("Columnas originales:", ncol(datos) - 2, "\n")

cat("Valores faltantes:", sum(is.na(datos)), "\n")

cat("Filas duplicadas:", sum(duplicated(datos)), "\n")

cat("Fechas repetidas:", sum(duplicated(datos$dteday)), "\n")

cat("Coincidencia cnt = casual + registered:",
    all(datos$cnt == datos$casual + datos$registered), "\n")

# Estadística descriptiva y valores atípicos

datos %>% summarise(
  media = mean(cnt), mediana = median(cnt),
  desviacion = sd(cnt), minimo = min(cnt), maximo = max(cnt),
  q1 = quantile(cnt, 0.25), q3 = quantile(cnt, 0.75)
) %>% kable(digits = 2)

q1 <- quantile(datos$cnt, 0.25)
q3 <- quantile(datos$cnt, 0.75)
lim_inf <- q1 - 1.5 * (q3 - q1)
lim_sup <- q3 + 1.5 * (q3 - q1)
sum(datos$cnt < lim_inf | datos$cnt > lim_sup)

ggplot(datos, aes(x = cnt)) +
  geom_histogram(bins = 25, fill = "steelblue", color = "white") +
  labs(title = "Distribución de la demanda diaria", x = "Alquileres por día", y = "Frecuencia") +
  theme_minimal()

ggplot(datos, aes(x = cnt)) +
  geom_boxplot(fill = "skyblue") +
  labs(title = "Boxplot de demanda diaria", x = "Alquileres por día") +
  theme_minimal()

# Visualizaciones obligatorias

# Demanda por mes

datos %>% group_by(mes) %>% summarise(demanda_media = mean(cnt), .groups = "drop") %>%
  ggplot(aes(x = mes, y = demanda_media)) +
  geom_col(fill = "steelblue") +
  scale_x_continuous(breaks = 1:12) +
  labs(title = "Demanda diaria promedio por mes", x = "Mes", y = "Bicicletas por día (promedio)") +
  theme_minimal()

# Días de semana frente a fin de semana

datos %>% group_by(fin_semana) %>%
  summarise(demanda_media = mean(cnt), dias = n(), .groups = "drop") %>% kable(digits = 1)

datos %>% group_by(fin_semana) %>% summarise(demanda_media = mean(cnt), .groups = "drop") %>%
  ggplot(aes(x = fin_semana, y = demanda_media)) +
  geom_col(fill = "steelblue") +
  labs(title = "Demanda diaria promedio: semana vs. fin de semana",
       x = "Tipo de día", y = "Bicicletas por día (promedio)") +
  theme_minimal()

# Demanda y temperatura

datos %>% ggplot(aes(x = temp * 41, y = cnt)) +
  geom_point(alpha = 0.35, color = "steelblue") +
  geom_smooth(method = "lm", se = FALSE, color = "firebrick") +
  labs(title = "Demanda diaria y temperatura", x = "Temperatura aproximada (°C)", y = "Bicicletas por día") +
  theme_minimal()

cor(datos$temp, datos$cnt)

datos %>% group_by(yr) %>% summarise(demanda_media = mean(cnt), .groups = "drop") %>% kable(digits = 1)

datos %>% group_by(season) %>% summarise(demanda_media = mean(cnt), .groups = "drop") %>% kable(digits = 1)

datos %>% group_by(weathersit) %>% summarise(demanda_media = mean(cnt), .groups = "drop") %>% kable(digits = 1)

datos %>% summarise(
  cor_temp = cor(cnt, temp),
  cor_atemp = cor(cnt, atemp),
  cor_hum = cor(cnt, hum),
  cor_viento = cor(cnt, windspeed)
) %>% kable(digits = 3)

# Primera hipótesis predictiva

# Preparación del dataset

# Limpieza final del dataset

# Revisar estructura del dataset
str(datos)

# Revisar valores faltantes
sum(is.na(datos))

# Revisar registros duplicados
sum(duplicated(datos))

# Revisar fechas duplicadas
sum(duplicated(datos$dteday))

# Resumen estadístico
summary(datos)

# Ingeniería de características (Feature Engineering)

# Transformar la variable fecha
datos$dteday <- ymd(datos$dteday)

# Extraer características de la fecha
datos$anio <- year(datos$dteday)
datos$mes <- month(datos$dteday)
datos$dia_semana <- wday(datos$dteday)

# Revisar las nuevas variables
head(datos)

# Codificación de variables categóricas

# Convertir variables categóricas
datos$mes <- factor(datos$mes)
datos$dia_semana <- factor(datos$dia_semana)
datos$holiday <- factor(datos$holiday)
datos$weathersit <- factor(datos$weathersit)
datos$season <- factor(datos$season)
datos$workingday <- factor(datos$workingday)
datos$fin_semana <- factor(datos$fin_semana)

# Verificar las transformaciones
str(datos)

# Selección de variables predictoras

# Seleccionar variables para el modelo
datos_modelo <- datos %>%
  select(dteday,
         anio,
         mes,
         dia_semana,
         holiday,
         weathersit,
         temp,
         hum,
         windspeed,
         cnt)

# Revisar el dataset final
str(datos_modelo)

head(datos_modelo)

dim(datos_modelo)

# División Train/Test

# Ordenar los datos por fecha
datos_modelo <- datos_modelo %>%
  arrange(dteday)

# Definir cantidad de registros para entrenamiento
trainIndex <- floor(0.80 * nrow(datos_modelo))

# Dividir entrenamiento y prueba
train_data <- datos_modelo[1:trainIndex, ]
test_data <- datos_modelo[-(1:trainIndex), ]

# Mostrar cantidad de registros
nrow(train_data)

nrow(test_data)

# Revisar periodos de entrenamiento y prueba
range(train_data$dteday)

range(test_data$dteday)

# Eliminar fecha original antes del entrenamiento
train_data <- train_data %>% select(-dteday)
test_data <- test_data %>% select(-dteday)

# Correlación entre temperatura y sensación térmica

# Ordenar los datos originales por fecha
datos_ordenados <- datos %>% arrange(dteday)

# Calcular correlación en el conjunto de entrenamiento
cor(datos_ordenados$temp[1:trainIndex],
    datos_ordenados$atemp[1:trainIndex])

# Entrenamiento de modelos predictivos

# Definir control de entrenamiento
control <- trainControl(method = "none")

# Fórmula general
fml <- cnt ~ .

# Establecer semilla
set.seed(123)

# Modelo de regresión lineal múltiple

# Entrenar modelo de regresión lineal múltiple
model_linear <- lm(cnt ~ anio +
                     mes +
                     dia_semana +
                     holiday +
                     weathersit +
                     temp +
                     hum +
                     windspeed,
                   data = train_data)

# Mostrar resultados del modelo
summary(model_linear)

# Modelo de árbol de regresión

# Entrenar modelo de árbol de regresión
model_tree <- train(fml,
                    data = train_data,
                    method = "rpart",
                    trControl = control,
                    tuneGrid = data.frame(cp = 0.01),
                    metric = "RMSE")

# Mostrar resultados del modelo
print(model_tree)

# Modelo Random Forest

# Entrenar modelo Random Forest
model_rf <- train(fml,
                  data = train_data,
                  method = "rf",
                  trControl = control,
                  tuneGrid = data.frame(mtry = 3),
                  metric = "RMSE",
                  importance = TRUE)

# Mostrar resultados del modelo
print(model_rf)

# Almacenamiento de los modelos

# Almacenar todos los modelos
modelos <- list(
  RegresionLineal = model_linear,
  Arbol = model_tree,
  RandomForest = model_rf
)

# Evaluación de los modelos predictivos

# Crear marco de resultados
resultados <- data.frame(
  Modelo = character(),
  RMSE = numeric(),
  MAE = numeric(),
  R2 = numeric(),
  stringsAsFactors = FALSE
)

# Recorremos todos los modelos para evaluar
for (nombre_modelo in names(modelos)) {
  modelo <- modelos[[nombre_modelo]]

  # Generar predicciones
  pred <- predict(modelo, newdata = test_data)

  # Calcular métricas
  RMSE <- sqrt(mean((test_data$cnt - pred)^2))
  MAE <- mean(abs(test_data$cnt - pred))
  R2 <- cor(test_data$cnt, pred)^2

  # Guardar resultados
  resultados <- rbind(resultados, data.frame(
    Modelo = nombre_modelo,
    RMSE = RMSE,
    MAE = MAE,
    R2 = R2
  ))
}

# Mostrar tabla ordenada por RMSE
resultados <- resultados[order(resultados$RMSE), ]
kable(resultados, digits = 4)

# Comparación técnica de los modelos

# Comparación de RMSE

ggplot(resultados, aes(x = Modelo, y = RMSE)) +
  geom_col(fill = "steelblue") +
  labs(title = "Comparación de modelos mediante RMSE",
       x = "Modelo", y = "RMSE") +
  theme_minimal()

# Comparación de MAE

ggplot(resultados, aes(x = Modelo, y = MAE)) +
  geom_col(fill = "steelblue") +
  labs(title = "Comparación de modelos mediante MAE",
       x = "Modelo", y = "MAE") +
  theme_minimal()

# Comparación de R²

ggplot(resultados, aes(x = Modelo, y = R2)) +
  geom_col(fill = "steelblue") +
  labs(title = "Comparación de modelos mediante R²",
       x = "Modelo", y = "R²") +
  theme_minimal()

# Modelo con mejor desempeño

# Identificar el modelo con menor RMSE
resultados[1, ]

# Identificar el modelo con menor MAE
resultados[which.min(resultados$MAE), ]

# Identificar el modelo con mayor R2
resultados[which.max(resultados$R2), ]

# Regresión lineal múltiple

pred_linear <- predict(model_linear, newdata = test_data)

ggplot(data.frame(real = test_data$cnt, pred = pred_linear),
       aes(x = real, y = pred)) +
  geom_point() +
  geom_abline(slope = 1, intercept = 0, color = "red") +
  labs(title = "Valores reales y predichos - Regresión lineal",
       x = "Valores reales", y = "Valores predichos") +
  theme_minimal()

# Árbol de regresión

pred_tree <- predict(model_tree, newdata = test_data)

ggplot(data.frame(real = test_data$cnt, pred = pred_tree),
       aes(x = real, y = pred)) +
  geom_point() +
  geom_abline(slope = 1, intercept = 0, color = "red") +
  labs(title = "Valores reales y predichos - Árbol de regresión",
       x = "Valores reales", y = "Valores predichos") +
  theme_minimal()

# Random Forest

pred_rf <- predict(model_rf, newdata = test_data)

ggplot(data.frame(real = test_data$cnt, pred = pred_rf),
       aes(x = real, y = pred)) +
  geom_point() +
  geom_abline(slope = 1, intercept = 0, color = "red") +
  labs(title = "Valores reales y predichos - Random Forest",
       x = "Valores reales", y = "Valores predichos") +
  theme_minimal()

# Análisis preliminar de importancia de variables

# Obtener importancia de variables
importancia_rf <- varImp(model_rf)

# Mostrar tabla en consola
print(importancia_rf)

# Graficar
plot(importancia_rf,
     main = "Importancia de variables - Modelo Random Forest")

# Conclusiones

# Referencias

# Resultados finales de predicción

# Métricas finales sobre datos de prueba

predicciones <- data.frame(
  fecha = tail(datos_modelo$dteday, nrow(test_data)),
  real = test_data$cnt,
  RegresionLineal = as.numeric(pred_linear),
  Arbol = as.numeric(pred_tree),
  RandomForest = as.numeric(pred_rf)
)

metricas_finales <- resultados
metricas_finales$R2_predictivo <- sapply(metricas_finales$Modelo, function(nombre) {
  pred <- predicciones[[nombre]]
  1 - sum((predicciones$real - pred)^2) /
    sum((predicciones$real - mean(predicciones$real))^2)
})

kable(metricas_finales, digits = 4,
      caption = "Resultados finales de los modelos en el conjunto de prueba")

# Gráficos de predicción frente a valores reales

predicciones_largas <- predicciones %>%
  pivot_longer(cols = c(RegresionLineal, Arbol, RandomForest),
               names_to = "Modelo", values_to = "Prediccion")

ggplot(predicciones_largas, aes(x = fecha)) +
  geom_line(aes(y = real, color = "Real"), linewidth = 0.5) +
  geom_line(aes(y = Prediccion, color = "Predicción"), linewidth = 0.5) +
  facet_wrap(~ Modelo, ncol = 1) +
  scale_color_manual(values = c("Real" = "black", "Predicción" = "steelblue")) +
  labs(title = "Demanda diaria real y predicha por modelo",
       x = "Fecha", y = "Alquileres diarios", color = "Serie") +
  theme_minimal()

# Errores del modelo seleccionado

mejor_modelo <- metricas_finales$Modelo[which.min(metricas_finales$RMSE)]
errores_finales <- predicciones %>%
  transmute(fecha, real,
            predicho = .data[[mejor_modelo]],
            error = real - predicho)

ggplot(errores_finales, aes(x = fecha, y = error)) +
  geom_col(fill = "steelblue") +
  geom_hline(yintercept = 0, color = "red") +
  labs(title = paste("Errores de predicción -", mejor_modelo),
       x = "Fecha", y = "Error (real - predicho)") +
  theme_minimal()

# Revisión de Random Forest en días de alta demanda

umbral_alto <- quantile(predicciones$real, 0.75)
dias_altos <- predicciones %>% filter(real >= umbral_alto)

revision_rf <- data.frame(
  Indicador = c("Días de demanda alta", "Demanda real promedio",
                "Predicción RF promedio", "Error promedio (real - predicho)",
                "Porcentaje de días subestimados"),
  Valor = c(nrow(dias_altos), mean(dias_altos$real),
            mean(dias_altos$RandomForest),
            mean(dias_altos$real - dias_altos$RandomForest),
            100 * mean(dias_altos$real > dias_altos$RandomForest))
)

kable(revision_rf, digits = 2,
      caption = "Comportamiento de Random Forest en el cuartil superior de demanda")
