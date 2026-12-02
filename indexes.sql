-- Helps Report B find plays for the month across all listeners.
CREATE INDEX IF NOT EXISTS idx_plays_played_at ON plays (played_at);

-- Helps Report A find plays by listener and date and includes the track ID needed for Report C.
CREATE INDEX IF NOT EXISTS idx_plays_user_played_track
    ON plays (user_id, played_at) INCLUDE (track_id);