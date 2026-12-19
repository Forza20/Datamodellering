-- powerbi_reader gets a statement timeout (security check 2026-12-19).
-- The role is read-only with a connection limit of 10, but had no time limit, so a
-- leaked password could keep the database busy with long queries. Five minutes is
-- far above a Power BI refresh of the gold tables (about 12 MB). Applies to new
-- sessions only.

alter role powerbi_reader set statement_timeout = '5min';
