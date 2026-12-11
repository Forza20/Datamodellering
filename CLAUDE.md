# Datamodellering

Medallion gold-lag + semantisk model til Power BI (PBIP/TMDL). To modeller: `sales_model` (silver-Excel, Power Query) og `dwh_gold` (Supabase bronze/silver/gold).

## Arbejdsgang
- "Data modeling:" starter skillen data-modeling. Den styrer afklaring, stjerneskema og guide.
- Gem DBML i `diagrams/<model>.dbml`.

## Navngivning
@docs/naming_conventions.md

## Kort
- Silver-kilde: `data/silver/Silver_Excel.xlsx`. Åbn den først.
- PBIP: `output/<model>/`. `.pbip` åbner projektet.
- dwh_gold-databasen: `supabase/migrations/`. Kør i tidsstempel-rækkefølge.
- Fuld mappeoversigt og dbdocs-links: `README.md`.
