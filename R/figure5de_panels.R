# Figure 5D/E at manuscript size. All coordinates are in PDF points.
write_figure5de <- function(scores, rocs, output_dir) {
  stopifnot(all(is.finite(scores$T1)), all(is.finite(scores$T2)))
  blue <- "#6F97D4"
  orange <- "#D08441"
  ink <- "#110F0D"
  roc_colors <- c(all_timepoints = "#29375F", extra_early = "#F03880",
                  extra_late = "#50BED6")
  h <- 110.175
  start <- function(name, width, png = FALSE) {
    path <- file.path(output_dir, paste0(name, if (png) ".png" else ".pdf"))
    if (png) grDevices::png(path, width = width / 72, height = h / 72,
                           units = "in", res = 600, bg = "white")
    else if (capabilities("aqua")) grDevices::quartz(file = path, type = "pdf",
      width = width / 72, height = h / 72, family = "Arial", bg = "white")
    else grDevices::cairo_pdf(path, width = width / 72, height = h / 72,
                             family = "Arial", bg = "white")
    grid::grid.newpage()
    grid::pushViewport(grid::viewport(xscale = c(0, width), yscale = c(h, 0)))
  }
  line <- function(x, y, color = ink, width = 0.5, lty = 1) {
    grid::grid.lines(x, y, default.units = "native",
      gp = grid::gpar(col = color, lwd = width / 0.75, lty = lty, lineend = "butt"))
  }
  label <- function(text, x, y, size = 6, just = "left", rot = 0,
                    color = ink, bold = FALSE) {
    grid::grid.text(text, x, y, default.units = "native", just = just, rot = rot,
      gp = grid::gpar(fontfamily = "Arial", fontsize = size, col = color,
                     fontface = if (bold) "bold" else "plain", lineheight = 1.2))
  }
  point <- function(x, y, shape, fill, radius = 2.3) {
    gp <- grid::gpar(fill = fill, col = ink, lwd = 0.25 / 0.75)
    if (shape == "24") {
      grid::grid.circle(x, y, r = grid::unit(radius, "bigpts"),
                        default.units = "native", gp = gp)
    } else {
      xy <- switch(shape,
        "48" = list(x = c(-1, 1, 1, -1) * .88, y = c(-1, -1, 1, 1) * .88),
        "72" = list(x = c(0, 1.2, 0, -1.2), y = c(-1.2, 0, 1.2, 0)),
        "96" = list(x = c(0, 1.2, -1.2), y = c(-1.3, .9, .9)))
      grid::grid.polygon(x + radius * xy$x, y + radius * xy$y,
                         default.units = "native", gp = gp)
    }
  }
  for (png in c(FALSE, TRUE)) {
    start("Figure_5D_zinc_plsda_scores", 156, png)
    label("D", 0, 8, 10, bold = TRUE, color = "#231F20")
    # Axis positions and limits of the assembled manuscript panel.
    px <- function(x) 85.6236 + x * 4.6
    py <- function(y) 150.9353 - y * 7.497 - 103
    stopifnot(all(px(scores$T1) >= 26.6394 & px(scores$T1) <= 115.5454),
              all(py(scores$T2) >= 1.9074 & py(scores$T2) <= 96.2504))
    line(c(26.6394, 115.5454, 115.5454, 26.6394, 26.6394),
         c(1.9074, 1.9074, 96.2504, 96.2504, 1.9074), "#5F6062", .5)
    line(c(26.6394, 115.5454), rep(py(0), 2), "#5F6062", .3)
    line(rep(px(0), 2), c(1.9074, 96.2504), "#5F6062", .3)
    for (v in c(-10, -5, 0, 5)) label(v, px(v), 100, just = "centre", color = "#464648")
    for (v in c(-6, -3, 0, 3, 6)) label(v, 25.8, py(v), just = "right", color = "#464648")
    label("T1 (predictive component 1)", 75, 106.5, just = "centre")
    label("T2 (predictive component 2)", 16.5, 49, just = "centre", rot = 90)
    for (i in seq_len(nrow(scores))) {
      point(px(scores$T1[i]), py(scores$T2[i]), as.character(scores$Timepoint[i]),
            if (scores$Treatment[i] == "Control") blue else orange)
    }
    label("treatment", 119.6, 21)
    point(121.6, 28.5, "24", blue, 1.9)
    label("control", 126.3, 28.5)
    point(121.6, 39.5, "24", orange, 1.9)
    label("zinc\ndeprivation", 126.3, 39.5)
    label("timepoint", 119.6, 58.5)
    for (i in seq_along(c("24", "48", "72", "96"))) {
      tp <- c("24", "48", "72", "96")[i]
      point(122.7, 65.4 + (i - 1) * 6, tp, "#D4D4D2", 1.8)
      label(tp, 127.2, 65.4 + (i - 1) * 6)
    }
    grDevices::dev.off()

    start("Figure_5E_zinc_lomo_roc", 124, png)
    label("E", .1895, 8, 10, bold = TRUE, color = "#231F20")
    rx <- function(x) 24.0664 + x * 80.1896
    ry <- function(y) 95.2483 - y * 80.2191
    ticks <- seq(0, 1, .25)
    for (v in ticks) {
      line(c(23.2631, 105.0601), rep(ry(v), 2), "#EDEEED", .5)
      line(rep(rx(v), 2), c(14.2278, 96.0518), "#EDEEED", .5)
      txt <- if (v == 0) "0" else sprintf("%.2f", v)
      label(txt, rx(v), 100.8, just = "centre", color = "#464648")
      label(txt, 22, ry(v), just = "right", color = "#464648")
    }
    line(rx(c(0, 1)), ry(c(0, 1)), "#929292", .5, "longdash")
    for (s in names(roc_colors)) {
      r <- rocs[[s]]
      line(rx(rev(1 - r$specificities)), ry(rev(r$sensitivities)), roc_colors[[s]], 1)
    }
    label("false positive rate", 64, 107, just = "centre")
    label("true positive rate", 6.2, 56.5, just = "centre", rot = 90)
    for (i in seq_along(roc_colors)) {
      yy <- c(58.1636, 67.3987, 82.0387)[i]
      line(c(74.9453, 82.4823), rep(yy, 2), roc_colors[i], 1)
    }
    label("all timepoints", 87.4985, 57.8)
    label("extrapolation", 87.4985, 67)
    label("(early)", 95.8385, 74.2)
    label("extrapolation", 87.4985, 81.7)
    label("(late)", 97.5065, 88.9)
    grDevices::dev.off()
  }
}
