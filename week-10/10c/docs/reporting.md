# Reporting – grafy a interpretácia

Grafy sú vytvorené z reportingových view po úspešnom `dbt build`.

## Počet hodnotení podľa mesiaca

![Počet hodnotení podľa mesiaca](reporting/rating_count_by_month.png)

Najvyšší počet hodnotení bol v novembri 2000, keď používatelia ohodnotili
filmy 290 267-krát. Mesačné počty sa výrazne menia, preto je v grafe použitý
čiarový graf.

## Najlepšie hodnotené filmy

![Top 10 najlepšie hodnotených filmov](reporting/top10_movie_ratings.png)

Do porovnania vstupujú iba filmy s minimálne 100 hodnoteniami. Najvyšší
priemer dosiahol film *Seven Samurai* s hodnotením 4,56 pri 628 hodnoteniach.

## Hodnotenia podľa vekovej skupiny

![Priemerné hodnotenie podľa vekovej skupiny](reporting/avg_rating_by_age_group.png)

Najvyššie priemerné hodnotenie má skupina 56+ (3,77) a najnižšie skupina
18–24 (3,51). Rozdiel medzi skupinami je pomerne malý.
