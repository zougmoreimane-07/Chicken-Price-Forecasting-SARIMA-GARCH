#########################################################################
# PROJET ÉCONOMÉTRIE : ANALYSE DU PRIX DU POULET (SERIE CHICKEN)
# MASTER MIME-MISE - Février 2026
#########################################################################

# --- 0. INSTALLATION ET CHARGEMENT DES PACKAGES ---
# install.packages("rugarch") # À décocher si le package n'est pas installé
library(astsa)
library(tseries)
library(forecast)
library(rugarch)

# --- 1. DESCRIPTION ET VISUALISATION ---
data(chicken)
tsplot(chicken, col=4, lwd=2, main="Prix mensuel du poulet (2001-2016)", 
       ylab="Cents par livre", xlab="Temps")
grid()
summary(chicken)

# --- 2. EXPLORATION TECHNIQUE ---
# Saisonnalité et décomposition
monthplot(chicken, main="Effet saisonnier mensuel", col="red")
plot(decompose(chicken), col="red")

# Analyse de la stationnarité
acf2(chicken, max.lag=50) 
adf.test(chicken)

# Différenciation (Ordre d=1)
d_chicken <- diff(chicken)
tsplot(d_chicken, main="Série différenciée (Ordre d=1)", col="darkred")
adf.test(d_chicken) 
acf2(d_chicken, max.lag=50)

# --- 3. MODÉLISATION ET COMPARAISON ---
# Modèle automatique pour comparaison
mod_auto <- auto.arima(chicken)
summary(mod_auto)

# Notre modèle manuel SARIMA
print("RÉSULTATS DU MODÈLE MANUEL")
mon_mod <- sarima(chicken, p=1, d=1, q=1, P=0, D=1, Q=1, S=12)
jarque.bera.test(resid(mon_mod$fit))

# --- 4. PRÉVISIONS DE PRIX ---
print("PRÉVISIONS POUR LES 4 PROCHAINS MOIS")
pred <- sarima.for(chicken, n.ahead=4, p=1, d=1, q=1, P=0, D=1, Q=1, S=12)
print(pred$pred)

# --- 5. ÉTUDE DE LA VOLATILITÉ (GARCH) ---
print("--- ANALYSE DE LA VOLATILITÉ (MODÈLE GARCH) ---")
residus_poulet <- mon_mod$fit$residuals

spec_garch <- ugarchspec(
  variance.model = list(model = "sGARCH", garchOrder = c(1, 1)),
  mean.model = list(armaOrder = c(0, 0), include.mean = FALSE)
)
garch_fit <- ugarchfit(spec = spec_garch, data = residus_poulet)
print(garch_fit)
plot(garch_fit, which = 3)

# --- 6. PRÉVISION DE LA VOLATILITÉ (4 MOIS) ---
garch_pred <- ugarchforecast(garch_fit, n.ahead = 4)
vol_prevue <- as.numeric(sigma(garch_pred))
mois_labels <- c("Août 2016", "Sept. 2016", "Oct. 2016", "Nov. 2016")

plot(vol_prevue, type = "b", pch = 19, col = "blue", lwd = 3, xaxt = "n",
     main = "Prévision de la Volatilité (Août - Nov 2016)",
     ylab = "Volatilité estimée (Sigma)", xlab = "Horizon",
     ylim = c(min(vol_prevue)*0.95, max(vol_prevue)*1.05))

axis(1, at = 1:4, labels = mois_labels)
grid(col = "gold", lty = "dotted")
points(vol_prevue, col = "gold", pch = 21, bg = "gold", cex = 1.5)

names(vol_prevue) <- mois_labels
print(vol_prevue)