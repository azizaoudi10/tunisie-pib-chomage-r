Croissance économique et chômage en Tunisie (2000-2024)
================
Aziz Aoudi

## 1. Problématique

Selon la loi d’Okun, le chômage devrait baisser quand le PIB augmente.
Est-ce le cas en Tunisie ?

- Question principale : y a-t-il une relation entre la croissance du PIB
  et le taux de chômage entre 2000 et 2024 ?
- Question secondaire : le niveau du chômage a-t-il changé après 2011 ?

## 2. Données

Les données viennent de la Banque mondiale (package R `WDI`). Les taux
de chômage sont des estimations modélisées de l’OIT.

``` r
library(dplyr)
library(ggplot2)

df_clean <- read.csv("data/tunisie_2000_2024.csv") %>%
  mutate(across(-year, ~ round(.x, 2))) %>%
  mutate(periode = factor(ifelse(year >= 2011, "Depuis 2011", "Avant 2011")))

sum(is.na(df_clean))
```

    ## [1] 0

``` r
summary(df_clean)
```

    ##       year       unemployment     gdp_growth     youth_unemployment
    ##  Min.   :2000   Min.   :12.37   Min.   :-8.980   Min.   :27.91     
    ##  1st Qu.:2006   1st Qu.:14.23   1st Qu.: 1.550   1st Qu.:30.40     
    ##  Median :2012   Median :15.11   Median : 2.970   Median :34.88     
    ##  Mean   :2012   Mean   :14.96   Mean   : 2.518   Mean   :34.10     
    ##  3rd Qu.:2018   3rd Qu.:15.56   3rd Qu.: 4.240   3rd Qu.:37.87     
    ##  Max.   :2024   Max.   :18.33   Max.   : 6.710   Max.   :42.64     
    ##    inflation            periode  
    ##  Min.   :1.980   Avant 2011 :11  
    ##  1st Qu.:3.230   Depuis 2011:14  
    ##  Median :4.350                   
    ##  Mean   :4.599                   
    ##  3rd Qu.:5.630                   
    ##  Max.   :9.330

## 3. Graphiques

``` r
ggplot(df_clean, aes(x = year, y = unemployment)) +
  geom_line(color = "blue", linewidth = 1) +
  geom_point(color = "red", size = 2) +
  labs(title = "Évolution du taux de chômage en Tunisie (2000-2024)",
       x = "Année", y = "Taux de chômage (%)") +
  theme_minimal()
```

![](rapport_files/figure-gfm/evolution-1.png)<!-- -->

``` r
ggplot(df_clean, aes(x = gdp_growth, y = unemployment, color = periode)) +
  geom_point(size = 3, alpha = 0.7) +
  geom_smooth(method = "lm", se = FALSE) +
  labs(title = "Croissance du PIB et chômage",
       x = "Croissance du PIB (%)", y = "Taux de chômage (%)", color = "Période") +
  theme_minimal()
```

![](rapport_files/figure-gfm/relation-1.png)<!-- -->

## 4. Corrélation et régression

``` r
round(cor(df_clean[, c("unemployment", "gdp_growth", "youth_unemployment", "inflation")]), 2)
```

    ##                    unemployment gdp_growth youth_unemployment inflation
    ## unemployment               1.00      -0.58               0.88      0.39
    ## gdp_growth                -0.58       1.00              -0.63     -0.30
    ## youth_unemployment         0.88      -0.63               1.00      0.64
    ## inflation                  0.39      -0.30               0.64      1.00

Modèle 1 : effet de la croissance du PIB seule.

``` r
modele1 <- lm(unemployment ~ gdp_growth, data = df_clean)
summary(modele1)
```

    ## 
    ## Call:
    ## lm(formula = unemployment ~ gdp_growth, data = df_clean)
    ## 
    ## Residuals:
    ##     Min      1Q  Median      3Q     Max 
    ## -1.9774 -0.9327  0.0939  0.5290  3.2063 
    ## 
    ## Coefficients:
    ##             Estimate Std. Error t value Pr(>|t|)    
    ## (Intercept) 15.75335    0.36062  43.684  < 2e-16 ***
    ## gdp_growth  -0.31507    0.09162  -3.439  0.00224 ** 
    ## ---
    ## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
    ## 
    ## Residual standard error: 1.386 on 23 degrees of freedom
    ## Multiple R-squared:  0.3396, Adjusted R-squared:  0.3109 
    ## F-statistic: 11.83 on 1 and 23 DF,  p-value: 0.002237

Modèle 2 : on ajoute l’inflation et la période.

``` r
modele2 <- lm(unemployment ~ gdp_growth + inflation + periode, data = df_clean)
summary(modele2)
```

    ## 
    ## Call:
    ## lm(formula = unemployment ~ gdp_growth + inflation + periode, 
    ##     data = df_clean)
    ## 
    ## Residuals:
    ##      Min       1Q   Median       3Q      Max 
    ## -1.81989 -0.81331 -0.07706  0.93407  1.69782 
    ## 
    ## Coefficients:
    ##                    Estimate Std. Error t value Pr(>|t|)    
    ## (Intercept)        14.84543    0.62975  23.573  < 2e-16 ***
    ## gdp_growth         -0.13487    0.07891  -1.709 0.102167    
    ## inflation          -0.23455    0.15372  -1.526 0.141979    
    ## periodeDepuis 2011  2.73716    0.65578   4.174 0.000429 ***
    ## ---
    ## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
    ## 
    ## Residual standard error: 1.029 on 21 degrees of freedom
    ## Multiple R-squared:  0.6677, Adjusted R-squared:  0.6202 
    ## F-statistic: 14.06 on 3 and 21 DF,  p-value: 2.993e-05

## 5. Diagnostic

``` r
shapiro.test(residuals(modele1))
```

    ## 
    ##  Shapiro-Wilk normality test
    ## 
    ## data:  residuals(modele1)
    ## W = 0.95416, p-value = 0.3105

``` r
par(mfrow = c(2, 2))
plot(modele1)
```

![](rapport_files/figure-gfm/diagnostic-1.png)<!-- -->

## 6. Conclusion

- Seule, la croissance est liée à un chômage plus faible : un point de
  croissance en plus correspond à environ 0,32 point de chômage en moins
  (p = 0,0022).
- Quand on tient compte de l’inflation et de la période, cet effet n’est
  plus significatif au seuil de 5 % (p = 0,1).
- La différence principale est la période : à croissance et inflation
  égales, le chômage est plus élevé d’environ 2,7 points depuis 2011.

Limites : il n’y a que 25 observations annuelles, deux années de choc
(2011 et 2020) pèsent sur le résultat, et une régression sur des séries
temporelles ne prouve pas une relation de cause à effet.
