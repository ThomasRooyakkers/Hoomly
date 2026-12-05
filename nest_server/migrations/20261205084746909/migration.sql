BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "notification_preference" ADD COLUMN "taskDue" boolean NOT NULL DEFAULT true;
--
-- ACTION CREATE TABLE
--
CREATE TABLE "task_reminder" (
    "id" bigserial PRIMARY KEY,
    "taskId" bigint NOT NULL,
    "kind" text NOT NULL,
    "dueKey" text NOT NULL,
    "sentAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "task_reminder_unique_idx" ON "task_reminder" USING btree ("taskId", "kind", "dueKey");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "task_reminder"
    ADD CONSTRAINT "task_reminder_fk_0"
    FOREIGN KEY("taskId")
    REFERENCES "task"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR nest
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('nest', '20261205084746909', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261205084746909', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20260824182259319', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260824182259319', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261015164015382', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261015164015382', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20260924105232991', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260924105232991', "timestamp" = now();


COMMIT;
