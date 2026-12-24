-- 00004_seed_app_config.sql
INSERT INTO app_config (key, value) VALUES
    ('max_owned_classrooms', '10'),
    ('max_members_per_classroom', '10'),
    ('max_items_per_classroom', '800'),
    ('max_items_per_user', '80'),
    ('max_images_per_user', '2');