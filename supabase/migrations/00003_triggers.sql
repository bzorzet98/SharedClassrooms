--- 00003_triggers.sql
--- PROFILE CREATION TRIGGER
CREATE OR REPLACE FUNCTION create_profile()
RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO users (id, display_name)
    VALUES (NEW.id, NEW.email);
    INSERT INTO user_limits (user_id)
    VALUES (NEW.id);
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER create_profile_trigger
    AFTER INSERT ON auth.users
    FOR EACH ROW
    EXECUTE FUNCTION create_profile();

--- CLASSROOMS INSERT TRIGGER
CREATE OR REPLACE FUNCTION increase_classrooms_owned()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE user_limits
    SET classrooms_owned = classrooms_owned + 1
    WHERE user_id = NEW.owner_id;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER increase_classrooms_owned_trigger
    AFTER INSERT ON classrooms
    FOR EACH ROW
    EXECUTE FUNCTION increase_classrooms_owned();

--- CLASSROOMS DELETE TRIGGER
CREATE OR REPLACE FUNCTION decrease_classrooms_owned()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE user_limits
    SET classrooms_owned = classrooms_owned - 1
    WHERE user_id = OLD.owner_id;
    RETURN OLD;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER decrease_classrooms_owned_trigger
    AFTER DELETE ON classrooms
    FOR EACH ROW
    EXECUTE FUNCTION decrease_classrooms_owned();

--- CLASSROOM_MEMBERS INSERT TRIGGER
CREATE OR REPLACE FUNCTION increase_classroom_members()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE classrooms
    SET members_count = members_count + 1
    WHERE id = NEW.classroom_id;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER increase_classroom_members_trigger
    AFTER INSERT ON classroom_members
    FOR EACH ROW
    EXECUTE FUNCTION increase_classroom_members();

--- CLASSROOM_MEMBERS DELETE TRIGGER
CREATE OR REPLACE FUNCTION decrease_classroom_members()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE classrooms
    SET members_count = members_count - 1
    WHERE id = OLD.classroom_id;
    RETURN OLD;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER decrease_classroom_members_trigger
    AFTER DELETE ON classroom_members
    FOR EACH ROW
    EXECUTE FUNCTION decrease_classroom_members();

--- ITEMS INSERT TRIGGER
CREATE OR REPLACE FUNCTION increase_classroom_items_count()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE classrooms
    SET items_count = items_count + 1
    WHERE id = NEW.classroom_id;

    UPDATE user_limits
    SET items_posted = items_posted + 1
    WHERE user_id = NEW.author_id;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER increase_classroom_items_count_trigger
    AFTER INSERT ON items
    FOR EACH ROW
    EXECUTE FUNCTION increase_classroom_items_count();

--- ITEMS DELETE TRIGGER
CREATE OR REPLACE FUNCTION decrease_classroom_items_count()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE classrooms
    SET items_count = items_count - 1
    WHERE id = OLD.classroom_id;

    UPDATE user_limits
    SET items_posted = items_posted - 1
    WHERE user_id = OLD.author_id;

    RETURN OLD;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER decrease_classroom_items_count_trigger
    AFTER DELETE ON items
    FOR EACH ROW
    EXECUTE FUNCTION decrease_classroom_items_count();