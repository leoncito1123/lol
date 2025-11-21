#' @export
library(ggplot2)

# -------------------------------
# DATOS YA DEFINIDOS
# -------------------------------
datos_fijos <- data.frame(
  Ciudad = c("Quito", "Loja", "Cuenca", "Quito", "Loja", "Cuenca"),
  Sexo = c("Hombre", "Hombre", "Hombre", "Mujer", "Mujer", "Mujer"),
  Masculinidad = c(80, 75, 85, 60, 55, 65)
)

# -------------------------------
# FUNCIÓN NORMAL
# -------------------------------
grafico_masculinidad <- function(color = "blue") {

  ggplot(datos_fijos, aes(
    x = Ciudad,
    y = Masculinidad,
    color = Sexo,
    group = Sexo
  )) +
    geom_point(size = 5) +
    geom_line(size = 1.2) +
    theme_minimal() +
    labs(
      title = "Relación entre Ciudad, Sexo y Masculinidad",
      x = "Ciudad",
      y = "Índice de Masculinidad"
    ) +
    scale_color_manual(values = c(
      Hombre = color,
      Mujer = color
    ))
}

# -------------------------------
# EJECUTAR EL GRÁFICO
# -------------------------------
grafico_masculinidad("purple")
