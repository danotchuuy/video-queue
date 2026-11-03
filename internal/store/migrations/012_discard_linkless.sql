-- The poller no longer imports suggestions without a YouTube video link.
-- Discard the pending ones already imported: those with no YouTube host in the
-- text, and those whose lookup found no video ID (e.g. a channel link).
UPDATE suggestions
SET status = 'discarded', discard_reason = 'no_video', reviewed_by = '',
    reviewed_at = strftime('%Y-%m-%dT%H:%M:%fZ', 'now'), updated_at = strftime('%Y-%m-%dT%H:%M:%fZ', 'now')
WHERE status = 'pending' AND removed_at IS NULL
  AND (content NOT LIKE '%youtu%' OR (video_lookup_at IS NOT NULL AND youtube_video_id = ''));
