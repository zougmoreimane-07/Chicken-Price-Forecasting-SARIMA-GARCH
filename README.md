# Analyse Économétrique Avancée : Prévision des Prix du Poulet (Série Chicken)

Ce projet propose une modélisation complète de la série temporelle mensuelle du prix du poulet (2001-2016). Il démontre l'application de méthodologies rigoureuses pour la prévision et la gestion de l'incertitude sur les marchés de matières premières.

## Objectifs du Projet
* **Analyse de la Moyenne** : Identification du meilleur modèle SARIMA pour capter les tendances et la saisonnalité.
* **Analyse de la Variance** : Modélisation de la volatilité via un processus GARCH(1,1) pour évaluer la stabilité du risque.
* **Aide à la Décision** : Production de prévisions fiables à un horizon de 4 mois pour le secteur avicole.

##  Stack Technique
* **Langage** : R
* **Librairies fondamentales** : 
  * `astsa` : Analyse de séries temporelles et diagnostics.
  * `forecast` : Algorithmes de prévision et modèles automatiques.
  * `rugarch` : Spécification et estimation de modèles de volatilité.
  * `tseries` : Tests statistiques de stationnarité (ADF) et de normalité (Jarque-Bera).

## Résultats & Performances
### 1. Supériorité du Modèle Manuel
L'approche analytique a permis de surpasser les algorithmes automatiques (`auto.arima`).
* **Modèle Retenu** : SARIMA(1,1,1)(0,1,1)[12]
* **Critère AIC** : **1.89** (contre 351 pour le modèle automatique).
* **Validation** : Les résidus suivent un processus de Bruit Blanc (indépendance et homoscédasticité validées).

### 2. Étude de la Volatilité (GARCH)
L'utilisation d'un modèle **GARCH(1,1)** a confirmé la stabilité du marché. 
* Absence d'effets ARCH résiduels (p-value = 0.59).
* La volatilité prévue reste constante autour de 0.55, garantissant la robustesse des intervalles de confiance de la prévision.

##  Visualisation des Prévisions

### Prévision de la Volatilité (Août - Novembre 2016)
L'analyse GARCH(1,1) a permis de projeter la stabilité du risque sur un horizon de 4 mois. Le graphique ci-dessous illustre la constance de la volatilité estimée (Sigma), confirmant la robustesse du modèle.

![Prévision de la Volatilité](hgf.jpg)



---
**Auteur :** Salamata Imane Wend-Kuni ZOUGMORE  
*Master MIME-MISE - Université Thomas Sankara*
