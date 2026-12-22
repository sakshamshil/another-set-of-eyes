-- Adds starred documents.
--
-- Required before deploying: src/main.py runs Base.metadata.create_all, which
-- creates missing tables but never alters an existing one. Run this against the
-- production database first, or every request touching documents will fail.
--
-- Safe to run more than once.

ALTER TABLE documents
    ADD COLUMN IF NOT EXISTS starred BOOLEAN NOT NULL DEFAULT FALSE;
