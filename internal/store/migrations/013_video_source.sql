-- How each video got into the queue and who added it.
-- source: 'manual' (Add video form), 'suggestion' (approved from Suggestions),
-- 'playlist' (series playlist import), or '' for videos added before this migration
-- that can't be classified.
ALTER TABLE videos ADD COLUMN source        TEXT NOT NULL DEFAULT '';
ALTER TABLE videos ADD COLUMN added_by_name TEXT NOT NULL DEFAULT ''; -- display name of created_by at add time

UPDATE videos SET source = 'suggestion'
WHERE suggested_by_id != '' OR id IN (SELECT video_id FROM suggestions WHERE video_id IS NOT NULL);

UPDATE videos SET added_by_name = COALESCE(
    (SELECT COALESCE(NULLIF(u.global_name, ''), u.username) FROM users u WHERE u.discord_id = videos.created_by), '')
WHERE created_by != '';
