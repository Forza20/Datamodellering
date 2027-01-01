-- Genindlæsning af silver og gold én gang om ugen i stedet for hver dag.
-- Tidspunkt: mandag 05:00 UTC = kl. 06 dansk vintertid / kl. 07 sommertid.
-- Bronze fyldes manuelt, så daglige kørsler gav de samme tal. Kør jobbets kommando i hånden efter nye CSV-data.
-- Samme navn igen opdaterer jobbet i stedet for at lave et nyt.

select cron.schedule(
    'daily_load_silver_gold',
    '0 5 * * 1',
    $$call silver.load_silver(); call gold.load_gold();$$
);
