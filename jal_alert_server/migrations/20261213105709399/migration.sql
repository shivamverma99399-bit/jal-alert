BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "water_report" (
    "id" bigserial PRIMARY KEY,
    "locality" text NOT NULL,
    "landmark" text,
    "status" text NOT NULL,
    "description" text,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "water_report_created_at_idx" ON "water_report" USING btree ("createdAt");


--
-- MIGRATION VERSION FOR jal_alert
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('jal_alert', '20261213105709399', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261213105709399', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
