# Datamodellering

Medallion gold-lag + semantisk model til Power BI (PBIP/TMDL). To modeller: `sales_model` (silver-Excel, Power Query) og `dwh_gold` (Supabase bronze/silver/gold).

## Arbejdsgang
- "Data modeling:" starter skillen data-modeling. Den styrer afklaring, stjerneskema og guide.
- Gem DBML i `diagrams/<model>.dbml`.

## Navngivning
@docs/naming_conventions.md

## Kort
- `README.md`: mappeoversigt og dbdocs-links
- `data/silver/Silver_Excel.xlsx`: silver-kildedata til sales_model. Åbn den først.
- `diagrams/`: DBML, én fil pr. model (`sales_model.dbml`, `dwh_gold.dbml`)
- `docs/`: `naming_conventions.md`, `Guide_datamodellering.pdf`/`.docx` (sales_model), `Guide_dwh_gold.md` (`_en.md` på engelsk), `Guide_brug_af_projektet.pdf`
- `output/<model>/`: PBIP, `.pbip` åbner projektet. `sales_model/docs/` har catalog og lineage, `dwh_gold/measures_forslag.md` har forslag til mål
- `output/m/`: Power Query-trin (`.m`) til sales_model, én fil pr. tabel. `output/sales_model.zip`: pakket kopi
- `supabase/migrations/`: dwh_gold-databasen. Kør dem i tidsstempel-rækkefølge
- `sql/tests/`: kvalitetstjek af silver og gold. `scripts/load_bronze.ps1`: indlæser kildedata i bronze
- Eksempel på færdig PBIP: `project_datamodel_pbip.zip`
