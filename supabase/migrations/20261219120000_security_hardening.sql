-- Security hardening (security audit 2026-12-19).
-- 1. RLS on the twelve bronze and silver tables that still had it off. Only the
--    owner (postgres) uses them: the daily cron job runs as postgres, and no other
--    role has a grant, so nothing changes for the load. If the bronze or silver
--    schema were ever exposed in the Data API, anon would still see nothing.
-- 2. EXECUTE on the load procedures is taken from PUBLIC, anon and authenticated.
--    They were unreachable (no schema usage), but one setting change would have let
--    anyone run a full reload. postgres (owner, cron) keeps them.

alter table bronze.crm_cust_info       enable row level security;
alter table bronze.crm_prd_info        enable row level security;
alter table bronze.crm_sales_details   enable row level security;
alter table bronze.erp_cust_az12       enable row level security;
alter table bronze.erp_loc_a101        enable row level security;
alter table bronze.erp_px_cat_g1v2     enable row level security;
alter table silver.crm_cust_info       enable row level security;
alter table silver.crm_prd_info        enable row level security;
alter table silver.crm_sales_details   enable row level security;
alter table silver.erp_cust_az12       enable row level security;
alter table silver.erp_loc_a101        enable row level security;
alter table silver.erp_px_cat_g1v2     enable row level security;

revoke execute on all functions in schema bronze from public, anon, authenticated;
revoke execute on all functions in schema silver from public, anon, authenticated;
revoke execute on all functions in schema gold   from public, anon, authenticated;
revoke execute on all procedures in schema bronze from public, anon, authenticated;
revoke execute on all procedures in schema silver from public, anon, authenticated;
revoke execute on all procedures in schema gold   from public, anon, authenticated;
