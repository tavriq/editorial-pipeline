-- Конкретный вопрос для проверки фактов показывается редактору отдельно.
-- В публикацию попадает только текст из body.
ALTER TABLE material_versions ADD COLUMN check_note TEXT;
