-- -----------------------------------------------------------------------------
-- 1. Drop existing tables (reset safe for lab work)
-- -----------------------------------------------------------------------------

DROP TABLE IF EXISTS students CASCADE;
DROP TABLE IF EXISTS courses CASCADE;

-- -----------------------------------------------------------------------------
-- 2. Students table
-- -----------------------------------------------------------------------------

CREATE TABLE students (
    id         BIGSERIAL PRIMARY KEY,
    name       VARCHAR(100) NOT NULL,
    programme  TEXT NOT NULL,
    year       SMALLINT NOT NULL CHECK (year BETWEEN 1 AND 4),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Index for faster searching by name
CREATE INDEX idx_students_name ON students(name);

-- -----------------------------------------------------------------------------
-- 3. Courses table
-- -----------------------------------------------------------------------------

CREATE TABLE courses (
    id         SERIAL PRIMARY KEY,
    code       VARCHAR(10) NOT NULL UNIQUE,
    title      TEXT NOT NULL,
    credits    SMALLINT NOT NULL CHECK (credits BETWEEN 1 AND 5),
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Index for faster lookup by course code
CREATE INDEX idx_courses_code ON courses(code);

-- -----------------------------------------------------------------------------
-- 4. Seed data (students)
-- -----------------------------------------------------------------------------

INSERT INTO students (name, programme, year) VALUES
    ('Eve Castillo',   'BSc Computer Science',    2),
    ('Marco Tillett',  'BSc Computer Science',    3),
    ('Aisha Gentle',   'BSc Information Systems', 1),
    ('Raj Palacio',    'BSc Computer Science',    4);

-- -----------------------------------------------------------------------------
-- 5. Seed data (courses)
-- -----------------------------------------------------------------------------

INSERT INTO courses (code, title, credits) VALUES
    ('CS101', 'Intro to Programming', 3),
    ('CS202', 'Data Structures', 4),
    ('IS101', 'Information Systems Basics', 3);

-- -----------------------------------------------------------------------------
-- 6. Verify (optional manual check)
-- -----------------------------------------------------------------------------

SELECT * FROM students;
SELECT * FROM courses;
