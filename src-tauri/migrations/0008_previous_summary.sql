-- 1.3: replacing a summary (Regenerate, or a save from Claude) keeps the one it replaced, so it can
-- be restored. Only one step back, and only on this computer: meeting.json carries the current one.
ALTER TABLE summaries ADD COLUMN prev_markdown TEXT;
ALTER TABLE summaries ADD COLUMN prev_template_id INTEGER;
ALTER TABLE summaries ADD COLUMN prev_template_name TEXT;
ALTER TABLE summaries ADD COLUMN prev_model_id TEXT;
ALTER TABLE summaries ADD COLUMN prev_created_at INTEGER;
ALTER TABLE summaries ADD COLUMN prev_updated_at INTEGER;
ALTER TABLE summaries ADD COLUMN prev_edited INTEGER;
