# Predicción de la demanda diaria de alquiler de bicicletas

Análisis predictivo en R que compara tres modelos de regresión para estimar la demanda diaria de alquiler de bicicletas a partir de variables de calendario y condiciones meteorológicas. Se utilizaron 731 registros diarios de 2011 y 2012 del conjunto [Bike Sharing de UCI](https://doi.org/10.24432/C5W894).

## Metodología

1. Se exploró cómo cambia la demanda según el mes, el día de la semana y la temperatura.
2. Se dividieron los datos en orden cronológico. Se usaron los primeros **584 días** para entrenar y los **147 días más recientes** para evaluar.
3. Se compararon una regresión lineal múltiple, un árbol de regresión y un Random Forest sobre el mismo período de prueba.

## Resultados

| Modelo | RMSE (alquileres) | MAE (alquileres) | R² predictivo |
| --- | ---: | ---: | ---: |
| **Regresión lineal múltiple** | **1 200,87** | **882,23** | **0,5896** |
| Árbol de regresión | 1 309,63 | 1 079,72 | 0,5119 |
| Random Forest | 1 619,18 | 1 486,37 | 0,2540 |

La **regresión lineal múltiple** obtuvo el menor error en el período de prueba. Random Forest subestimó la demanda en los 37 días del grupo de mayor demanda, con una diferencia promedio de **2 019 alquileres**. Los resultados corresponden a una sola división temporal de dos años de datos.

## Informe completo

Abra el [informe HTML](./informe.html) en GitHub y use el botón de descarga. Luego abra el archivo descargado en su navegador para consultar el código en R, los gráficos y las tablas del análisis.
