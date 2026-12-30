-- 00001_create_tables.sql (DDL)

--- Create the users tables
CREATE TABLE IF NOT EXISTS users(
    id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
    display_name VARCHAR(50) UNIQUE NOT NULL,
    birthdate DATE DEFAULT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

--- Create the classrooms tables
CREATE TABLE IF NOT EXISTS classrooms(
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    owner_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    classroom_name VARCHAR(100) NOT NULL DEFAULT 'unnamed classroom',
    description TEXT NOT NULL DEFAULT 'no description',
    created_at TIMESTAMPTZ   NOT NULL DEFAULT NOW(),
    theme TEXT NOT NULL DEFAULT 'chalkboard',
    read_mode TEXT NOT NULL DEFAULT 'registered_only',
    members_count INT NOT NULL DEFAULT 0 CHECK (members_count >= 0),
    items_count INT NOT NULL DEFAULT 0 CHECK (items_count >= 0)
);

--- Create the items tables
CREATE TABLE IF NOT EXISTS items(
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    classroom_id UUID NOT NULL REFERENCES classrooms(id) ON DELETE CASCADE,
    author_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    type TEXT NOT NULL DEFAULT 'board_text',
    content TEXT NOT NULL,
    x  INT NOT NULL,
    y  INT NOT NULL,
    size_preset TEXT NOT NULL DEFAULT 'medium',
    style_preset TEXT NOT NULL DEFAULT 'chalk',
    created_at TIMESTAMPTZ   NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ   NOT NULL DEFAULT NOW());

--- Create the classroom_members tables
CREATE TABLE IF NOT EXISTS classroom_members(
    classroom_id UUID NOT NULL REFERENCES classrooms(id) ON DELETE CASCADE,
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    can_write BOOLEAN NOT NULL DEFAULT FALSE,
    invited_at TIMESTAMPTZ   NOT NULL DEFAULT NOW(),
    PRIMARY KEY (classroom_id, user_id)
);

--- Create the app_config table. It is use to stablish the maximun number of classrooms and also items/images per user. 
CREATE TABLE IF NOT EXISTS app_config(
    id SERIAL PRIMARY KEY,
    key TEXT NOT NULL UNIQUE,
    value TEXT NOT NULL
);

--- Create the user_limit table
CREATE TABLE IF NOT EXISTS user_limits(
    user_id UUID PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
    classrooms_owned     INTEGER NOT NULL DEFAULT 0,
    images_uploaded     INTEGER NOT NULL DEFAULT 0,
    updated_at    TIMESTAMPTZ DEFAULT now(),
    items_posted    INTEGER NOT NULL DEFAULT 0 CHECK (items_posted >= 0)
);

