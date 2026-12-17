## ----setup, include = FALSE---------------------------------------------------
knitr::opts_chunk$set(
  collapse = TRUE,
  comment = "#>",
  fig.width = 7,
  fig.height = 4.6,
  fig.align = "center",
  dpi = 96
)

## ----libs, message = FALSE----------------------------------------------------
library(ggplot2)
library(ggtaichi)

## ----first--------------------------------------------------------------------
p <- ggplot(cafes_tg, aes(week, neighbourhood)) +
  geom_taichi(yin = matcha, yang = espresso) +
  theme_taichi()

## ----first-plot, echo = FALSE, fig.alt = taichi_alt(p)------------------------
p

## ----describe-----------------------------------------------------------------
taichi_describe(p)

## ----alt, eval = FALSE--------------------------------------------------------
# p + labs(alt = taichi_alt)

## ----caption, fig.height = 5.4, fig.alt = "The same taichi grid with a caption underneath explaining which fish shows which source."----
p + labs(caption = taichi_describe(p, level = 1, width = 100)) +
  theme(plot.caption = element_text(hjust = 0))

## ----check--------------------------------------------------------------------
taichi_check(p)

## ----check-fixed--------------------------------------------------------------
p2 <- ggplot(cafes_tg, aes(week, neighbourhood)) +
  geom_taichi(yin = matcha, yang = espresso, palette = "balanced",
              shared_limits = TRUE) +
  theme_taichi()
f <- taichi_check(p2)$findings
f$message[grepl("colour ramps", f$message)]

## ----seriate------------------------------------------------------------------
cafes_sorted <- taichi_seriate(cafes_tg, x = week, y = neighbourhood,
                               yin = matcha, yang = espresso)

## ----seriate-plot, fig.alt = "The grid with its neighbourhoods reordered so that matcha-leaning ones sit together at one end and espresso-leaning ones at the other."----
ggplot(cafes_sorted, aes(week, neighbourhood)) +
  geom_taichi(yin = matcha, yang = espresso, palette = "balanced",
              shared_limits = TRUE) +
  theme_taichi()

## ----lineup, fig.height = 4.4, fig.alt = "Six small taichi grids side by side; one of them is the real data and five have their espresso rows re-paired at random."----
set.seed(12)
lu <- taichi_lineup(cafes_tg, x = week, y = neighbourhood,
                    yin = matcha, yang = espresso, n = 6)

ggplot(lu, aes(week, neighbourhood)) +
  geom_taichi(yin = matcha, yang = espresso, shared_legend = TRUE,
              show.legend = FALSE) +
  facet_wrap(~ .sample) +
  theme_void()

## ----reveal-------------------------------------------------------------------
taichi_reveal(lu)

## ----rorschach, fig.height = 4.4, fig.alt = "Six small taichi grids of shuffled null data, each reordered by seriation."----
ror <- taichi_rorschach(cafes_tg, week, neighbourhood, matcha, espresso,
                        n = 6, null = "cells", seriate = TRUE)

ggplot(ror, aes(week, neighbourhood)) +
  geom_taichi(yin = matcha, yang = espresso, shared_legend = TRUE,
              show.legend = FALSE) +
  facet_wrap(~ .sample) +
  theme_void()

## ----missing, fig.alt = "The grid with some values removed; where a source is missing its fish is left out, leaving half-glyphs."----
gappy <- cafes_tg
set.seed(1)
gappy$espresso[sample(96, 12)] <- NA
gappy$matcha[sample(96, 5)] <- NA

ggplot(gappy, aes(week, neighbourhood)) +
  geom_taichi(yin = matcha, yang = espresso, palette = "balanced",
              shared_limits = TRUE, na_style = "omit") +
  theme_taichi()

## ----observed-----------------------------------------------------------------
table(taichi_summary(gappy, yin = matcha, yang = espresso)$observed)

