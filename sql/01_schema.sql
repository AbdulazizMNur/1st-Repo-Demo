PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS satisfaction_survey;
DROP TABLE IF EXISTS invoice;
DROP TABLE IF EXISTS event_cost;
DROP TABLE IF EXISTS event_staff_assignment;
DROP TABLE IF EXISTS event;
DROP TABLE IF EXISTS staff;
DROP TABLE IF EXISTS venue;
DROP TABLE IF EXISTS event_type;
DROP TABLE IF EXISTS client_contact;
DROP TABLE IF EXISTS client;
DROP TABLE IF EXISTS client_industry;

CREATE TABLE client_industry (
    industry_id INTEGER PRIMARY KEY,
    industry_name TEXT NOT NULL UNIQUE
);

CREATE TABLE client (
    client_id INTEGER PRIMARY KEY,
    industry_id INTEGER NOT NULL,
    client_name TEXT NOT NULL UNIQUE,
    payment_terms_days INTEGER NOT NULL DEFAULT 30
        CHECK (payment_terms_days > 0),
    active_status TEXT NOT NULL DEFAULT 'Active'
        CHECK (active_status IN ('Active', 'Inactive')),
    FOREIGN KEY (industry_id) REFERENCES client_industry(industry_id)
);

CREATE TABLE client_contact (
    contact_id INTEGER PRIMARY KEY,
    client_id INTEGER NOT NULL,
    contact_name TEXT NOT NULL,
    email_address TEXT NOT NULL,
    is_primary INTEGER NOT NULL DEFAULT 0 CHECK (is_primary IN (0, 1)),
    FOREIGN KEY (client_id) REFERENCES client(client_id) ON DELETE CASCADE,
    UNIQUE (client_id, email_address)
);

CREATE TABLE event_type (
    event_type_id INTEGER PRIMARY KEY,
    event_type_name TEXT NOT NULL UNIQUE
);

CREATE TABLE venue (
    venue_id INTEGER PRIMARY KEY,
    venue_name TEXT NOT NULL UNIQUE,
    location TEXT NOT NULL,
    capacity INTEGER NOT NULL CHECK (capacity > 0),
    hourly_rate REAL NOT NULL CHECK (hourly_rate >= 0)
);

CREATE TABLE staff (
    staff_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    employment_status TEXT NOT NULL DEFAULT 'Active'
        CHECK (employment_status IN ('Active', 'Inactive')),
    UNIQUE (first_name, last_name)
);

CREATE TABLE event (
    event_id INTEGER PRIMARY KEY,
    client_id INTEGER NOT NULL,
    primary_contact_id INTEGER NOT NULL,
    event_type_id INTEGER NOT NULL,
    venue_id INTEGER NOT NULL,
    event_name TEXT NOT NULL,
    event_date TEXT NOT NULL,
    start_time TEXT NOT NULL,
    duration_hours INTEGER NOT NULL CHECK (duration_hours > 0),
    attendee_count INTEGER NOT NULL CHECK (attendee_count >= 0),
    total_event_value REAL NOT NULL CHECK (total_event_value >= 0),
    booking_date TEXT NOT NULL,
    event_status TEXT NOT NULL
        CHECK (event_status IN ('Completed', 'Confirmed', 'Pending', 'Cancelled')),
    FOREIGN KEY (client_id) REFERENCES client(client_id),
    FOREIGN KEY (primary_contact_id) REFERENCES client_contact(contact_id),
    FOREIGN KEY (event_type_id) REFERENCES event_type(event_type_id),
    FOREIGN KEY (venue_id) REFERENCES venue(venue_id),
    CHECK (booking_date <= event_date)
);

CREATE TABLE event_staff_assignment (
    assignment_id INTEGER PRIMARY KEY,
    event_id INTEGER NOT NULL,
    staff_id INTEGER NOT NULL,
    assignment_role TEXT NOT NULL,
    planned_hours REAL NOT NULL CHECK (planned_hours >= 0),
    actual_hours REAL CHECK (actual_hours IS NULL OR actual_hours >= 0),
    FOREIGN KEY (event_id) REFERENCES event(event_id) ON DELETE CASCADE,
    FOREIGN KEY (staff_id) REFERENCES staff(staff_id),
    UNIQUE (event_id, staff_id, assignment_role)
);

CREATE TABLE event_cost (
    event_cost_id INTEGER PRIMARY KEY,
    event_id INTEGER NOT NULL,
    cost_category TEXT NOT NULL,
    estimated_amount REAL NOT NULL CHECK (estimated_amount >= 0),
    actual_amount REAL CHECK (actual_amount IS NULL OR actual_amount >= 0),
    FOREIGN KEY (event_id) REFERENCES event(event_id) ON DELETE CASCADE
);

CREATE TABLE invoice (
    invoice_id INTEGER PRIMARY KEY,
    event_id INTEGER NOT NULL UNIQUE,
    invoice_date TEXT NOT NULL,
    due_date TEXT NOT NULL,
    net_amount REAL NOT NULL CHECK (net_amount >= 0),
    vat_amount REAL NOT NULL CHECK (vat_amount >= 0),
    gross_amount REAL NOT NULL CHECK (gross_amount >= 0),
    payment_status TEXT NOT NULL
        CHECK (payment_status IN ('Paid', 'Pending', 'Overdue', 'Cancelled')),
    paid_date TEXT,
    FOREIGN KEY (event_id) REFERENCES event(event_id) ON DELETE CASCADE,
    CHECK (due_date >= invoice_date),
    CHECK (ROUND(net_amount + vat_amount, 2) = ROUND(gross_amount, 2))
);

CREATE TABLE satisfaction_survey (
    survey_id INTEGER PRIMARY KEY,
    event_id INTEGER NOT NULL UNIQUE,
    response_date TEXT NOT NULL,
    satisfaction_score INTEGER NOT NULL CHECK (satisfaction_score BETWEEN 0 AND 100),
    FOREIGN KEY (event_id) REFERENCES event(event_id) ON DELETE CASCADE
);

CREATE INDEX idx_event_date ON event(event_date);
CREATE INDEX idx_event_client ON event(client_id);
CREATE INDEX idx_event_venue_date ON event(venue_id, event_date, start_time);