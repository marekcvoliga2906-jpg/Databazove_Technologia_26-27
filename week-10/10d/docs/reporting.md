# Northwind reporting

Reporty sú vytvorené z reportingových view po úspešnom `dbt build`. SQL dotazy
nižšie možno spustiť v pgAdmin nad databázou `northwind_dbt`.

## Mesačné tržby

![Mesačné tržby Northwind](reporting/monthly_sales.png)

```sql
SELECT
    year,
    month,
    month_name,
    sales_amount,
    order_count,
    units_sold,
    average_order_value
FROM reporting.rpt_monthly_sales
ORDER BY year, month;
```

Najvyššie tržby boli v januári 1997: 83 400,47 pri 33 objednávkach.
Najnižšie boli vo februári 1997: 19 978,91 pri 11 objednávkach. Zdrojové
údaje pokrývajú len osem mesiacov a február má menej objednávok, preto graf
nepredstavuje úplný sezónny obraz.

## Tržby podľa kategórie

![Tržby podľa kategórie](reporting/sales_by_category.png)

```sql
SELECT
    category_name,
    sales_amount,
    units_sold,
    order_count
FROM reporting.rpt_sales_by_category
ORDER BY sales_amount DESC;
```

Najvyššie tržby dosiahla kategória Beverages (99 464,50; 2 289 kusov v 80
objednávkach). Najnižšie tržby mala kategória Grains/Cereals (22 327,75).
Porovnanie pomáha určiť, ktoré produktové kategórie prinášajú najväčší objem
tržieb.

## Desať najlepších zákazníkov

![Top 10 zákazníkov podľa tržieb](reporting/top_customers.png)

```sql
SELECT
    customer_name,
    country,
    sales_amount,
    order_count,
    average_order_value
FROM reporting.rpt_top_customers
ORDER BY sales_amount DESC;
```

Najvyššie tržby v rebríčku dosiahol zákazník Ernst Handel z Rakúska
(35 631,21 v 10 objednávkach). Graf zobrazuje iba desať zákazníkov s
najvyššími tržbami, nie celý zoznam zákazníkov.

## Spustenie projektu

Z koreňového priečinka projektu:

```text
psql -h localhost -U postgres -d northwind_dbt -f ingestion/1_ingestion.sql
dbt debug
dbt build
```

Importný skript používa cesty k CSV relatívne ku koreňovému priečinku projektu.
Prístupové údaje DBT sú uložené v lokálnom `%USERPROFILE%\.dbt\profiles.yml`,
nie v repozitári.
