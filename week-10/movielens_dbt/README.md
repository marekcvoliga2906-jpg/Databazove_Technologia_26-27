# MovieLens DBT

DBT projekt transformuje zdrojové tabuľky MovieLens zo schémy `bronze` cez
staging modely do dimenzií, faktovej tabuľky a analytických pohľadov.

## Spustenie

Pred spustením musia byť zdrojové tabuľky vrátane `bronze.ratings` načítané do
databázy nastavenej v DBT profile `movielens_dbt`.

```text
dbt build
```

`dbt build` vytvorí modely v schémach `silver`, `gold` a `reporting` a spustí
definované dátové testy.

## Reporty a lineage

Modely v `models/reporting/` poskytujú mesačné štatistiky hodnotení, najlepšie
hodnotené filmy a štatistiky podľa vekovej skupiny. Po úspešnom builde sú
dostupné v schéme `reporting`.

Dokumentáciu modelov a graf závislostí vygenerujete a zobrazíte príkazmi:

```text
dbt docs generate
dbt docs serve
```
