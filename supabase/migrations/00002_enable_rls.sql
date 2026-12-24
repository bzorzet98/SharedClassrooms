-- 00002_enable_rls.sql (RLS)

------ profiles table RLS policies -------
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;

-- My version is redundant because id = profiles.id id alone is pointing to the  profiles.id
--CREATE POLICY "profiles_select_policy" ON profiles
--    FOR SELECT
--    USING (
--        auth.uid() = id AND auth.role() = 'authenticated'
--        AND id = profiles.id
--    );

-- SELECT policy for authenticated users to access their own profile
CREATE POLICY "profiles_select" ON profiles
    FOR SELECT
    TO authenticated
    USING (auth.uid() = id);

-- INSERT policy for authenticated users that allows them to create a new profile with their own id
CREATE POLICY "profiles_insert" ON profiles
    FOR INSERT
    TO authenticated
    WITH CHECK (auth.uid() = id);

-- UPDATE policy for authenticated users to update their own profile
CREATE POLICY "profiles_update" ON profiles
    FOR UPDATE
    TO authenticated
    USING (auth.uid() = id)
    WITH CHECK (auth.uid() = id);

-- DELETE policy for authenticated users to delete their own profile
CREATE POLICY "profiles_delete" ON profiles
    FOR DELETE
    TO authenticated
    USING (auth.uid() = id);

------ classrooms table RLS policies -------
ALTER TABLE classrooms ENABLE ROW LEVEL SECURITY;

--- SELECT policy for anonymous users to access classrooms with read_mode set to 'public'
CREATE POLICY "classrooms_select_public" ON classrooms
    FOR SELECT
    TO anon
    USING (read_mode = 'public');

--- SELECT policy for authenticated users to access their own classrooms
CREATE POLICY "classrooms_select_authenticated" ON classrooms
    FOR SELECT
    TO authenticated
    USING (owner_id = auth.uid());

--- SELECT policy for users allowed by the owner to access their allowed classrooms
CREATE POLICY "classrooms_select_allowed" ON classrooms
    FOR SELECT
    TO authenticated
    USING (
        EXISTS (
            SELECT 1 FROM classroom_members
            WHERE classroom_members.classroom_id = classrooms.id
            AND classroom_members.user_id = auth.uid()
        )
    );

--- UPDATE policy for users to update their own classrooms
CREATE POLICY "classrooms_update" ON classrooms
    FOR UPDATE
    TO authenticated
    USING (owner_id = auth.uid())
    WITH CHECK (owner_id = auth.uid());

--- INSERT policy for users to create new classrooms
CREATE POLICY "classrooms_insert" ON classrooms
    FOR INSERT
    TO authenticated
    WITH CHECK (owner_id = auth.uid()
                AND
                (SELECT classrooms_owned FROM user_limits WHERE user_id = auth.uid())
                <
                (SELECT value::integer FROM app_config WHERE key = 'max_owned_classrooms')) 
    ;

--- DELETE policy for users to delete their own classrooms
CREATE POLICY "classrooms_delete" ON classrooms
    FOR DELETE
    TO authenticated
    USING (owner_id = auth.uid());


------ items table RLS policies -------
ALTER TABLE items ENABLE ROW LEVEL SECURITY;

--- SELECT policies
--- Only anon users can read items for classrooms that are public. 
CREATE POLICY "items_select_public" ON items
    FOR SELECT
    TO anon
    USING (
        EXISTS (
            SELECT 1 FROM classrooms
            WHERE classrooms.id = items.classroom_id
            AND classrooms.read_mode = 'public'
        )
    );

--- Only authenticated users can read items for classrooms that they are members of.
CREATE POLICY "items_select_authenticated" ON items
    FOR SELECT
    TO authenticated
    USING (
        EXISTS (
            SELECT 1 FROM classrooms
            WHERE id = items.classroom_id
            AND owner_id = auth.uid()
        )
        OR EXISTS (
            SELECT 1 FROM classroom_members
            WHERE classroom_id = items.classroom_id
            AND user_id = auth.uid()
    )
    );

--- INSERT policies
--- Only authenticated members of a classroom wth can write acces can insert items into that classrooms
CREATE POLICY "items_insert" ON items
    FOR INSERT
    TO authenticated
    WITH CHECK (
        auth.uid() = author_id
        AND EXISTS (
            SELECT 1 FROM classroom_members
            WHERE classroom_id = items.classroom_id
                AND user_id = auth.uid() 
                AND can_write = TRUE
        )
        AND (
            SELECT classrooms.item_count FROM classrooms 
            WHERE id = items.classroom_id
        )  < (
            SELECT value::integer FROM app_config
            WHERE key = 'max_items_per_classroom'
        ) AND (
            SELECT user_limits.items_posted FROM user_limits 
            WHERE user_id = auth.uid()
        )  < (
            SELECT value::integer FROM app_config 
            WHERE key = 'max_items_per_user')
    );

--- UPDATE policies
--- Only authenticated members of a classroom with can_write and the author of the item can update.
CREATE POLICY "items_update" ON items
    FOR UPDATE
    TO authenticated
    USING (
        (
            items.author_id = auth.uid()
            AND EXISTS (
                SELECT 1 FROM classroom_members
                WHERE classroom_id = items.classroom_id
                    AND user_id = auth.uid()
                    AND can_write = TRUE
                    )
        )
        OR EXISTS(
            SELECT 1 FROM classrooms
            WHERE id = items.classroom_id
            AND owner_id = auth.uid()
        )
    )
    WITH CHECK (
        (
                items.author_id = auth.uid()
                AND EXISTS (
                    SELECT 1 FROM classroom_members
                    WHERE classroom_id = items.classroom_id
                    AND user_id = auth.uid()
                    AND can_write = TRUE
                ) 
        ) 
        OR EXISTS (
            SELECT 1 FROM classrooms
            WHERE id = items.classroom_id
            AND owner_id = auth.uid()
        )
    );

--- DELETE policies
--- Only authenticated members of a classrooms, the owner and the author of the item can DELETE
CREATE POLICY "items_delete" ON items
    FOR DELETE
    TO authenticated
    USING (
        items.author_id = auth.uid()
        OR EXISTS(
            SELECT 1 FROM classrooms
            WHERE id = items.classroom_id
            AND owner_id = auth.uid())
        );

--- Classroom members table RLS policies
ALTER TABLE classroom_members ENABLE ROW LEVEL SECURITY;

--- SELECT policy for aunthenthicated users to access their own classroom memberships
CREATE POLICY "classroom_members_select" ON classroom_members
    FOR SELECT
    TO authenticated
    USING (
        user_id = auth.uid() -- you can see your own membership
        OR EXISTS (
            SELECT 1 FROM classrooms
            WHERE id = classroom_members.classroom_id
            AND owner_id = auth.uid() -- owner sees all members
        )
    );

-- INSERT policy for the owner of classrooms to add new members to their own  classrooms
CREATE POLICY "classroom_members_insert" ON classroom_members
    FOR INSERT
    TO authenticated
    WITH CHECK(
        EXISTS (
            SELECT 1 FROM classrooms 
            WHERE id = classroom_members.classroom_id
            AND owner_id = auth.uid() -- only owner can add members
        )
        AND (
            SELECT member_count FROM classrooms
            WHERE id = classroom_members.classroom_id
        ) < (
            SELECT value::integer FROM app_config
            WHERE key = 'max_members_per_classroom'
        )
    );

--- UPDATE policy for the owner of classrooms to update their own classroom memberships
CREATE POLICY "classroom_members_update" ON classroom_members
    FOR UPDATE
    TO authenticated
    USING (
        EXISTS (
            SELECT 1 FROM classrooms
            WHERE id = classroom_members.classroom_id
            AND owner_id = auth.uid() -- owner sees all members
        )
    )
    WITH CHECK(
        EXISTS (
            SELECT 1 FROM classrooms
            WHERE id = classroom_members.classroom_id
            AND owner_id = auth.uid() -- owner sees all members
        )
    );

--- DELETE policy for authenticated users and owner of classrooms to delete their own classroom memberships
CREATE POLICY "classroom_members_delete" ON classroom_members
    FOR DELETE
    TO authenticated
    USING (
        user_id = auth.uid() -- you can delete your own membership
        OR EXISTS (
            SELECT 1 FROM classrooms
            WHERE id = classroom_members.classroom_id
            AND owner_id = auth.uid() -- owner sees all members
        )
    );


--- app_config table RLS policies
ALTER TABLE app_config ENABLE ROW LEVEL SECURITY;

CREATE POLICY "app_config_select" ON app_config
    FOR SELECT
    TO anon, authenticated
    USING (true);

--- user_limits table RLS policies
ALTER TABLE user_limits ENABLE ROW LEVEL SECURITY;

CREATE POLICY "user_limits_select" ON user_limits
    FOR SELECT
    TO authenticated
    USING (user_id = auth.uid());