-- Roles
CREATE TYPE user_role AS ENUM ('admin', 'brigadir', 'worker');
CREATE TYPE shift_status AS ENUM ('started', 'finished', 'cancelled');
CREATE TYPE attendance_status AS ENUM ('present', 'absent', 'late', 'excused');

-- Users
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    phone_number VARCHAR(20) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255),
    role user_role DEFAULT 'worker',
    avatar_url TEXT,
    job_title VARCHAR(100),
    id_number VARCHAR(50) UNIQUE,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Brigades
CREATE TABLE brigades (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    brigadir_id INTEGER REFERENCES users(id),
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Brigade Members
CREATE TABLE brigade_members (
    id SERIAL PRIMARY KEY,
    brigade_id INTEGER REFERENCES brigades(id) ON DELETE CASCADE,
    worker_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
    is_active BOOLEAN DEFAULT true,
    UNIQUE(brigade_id, worker_id)
);

-- Work Shifts
CREATE TABLE work_shifts (
    id SERIAL PRIMARY KEY,
    worker_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
    brigade_id INTEGER REFERENCES brigades(id),
    start_time TIMESTAMP NOT NULL,
    end_time TIMESTAMP,
    status shift_status DEFAULT 'started',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Attendance
CREATE TABLE attendance (
    id SERIAL PRIMARY KEY,
    brigade_id INTEGER REFERENCES brigades(id) ON DELETE CASCADE,
    worker_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
    check_date DATE NOT NULL,
    status attendance_status DEFAULT 'absent',
    confirmed_at TIMESTAMP,
    UNIQUE(brigade_id, worker_id, check_date)
);

-- Indexes
CREATE INDEX idx_users_phone ON users(phone_number);
CREATE INDEX idx_brigade_members_brigade ON brigade_members(brigade_id);
CREATE INDEX idx_work_shifts_worker ON work_shifts(worker_id);
CREATE INDEX idx_attendance_date ON attendance(check_date);
