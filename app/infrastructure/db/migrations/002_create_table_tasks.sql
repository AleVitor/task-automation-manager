-- SQLite
CREATE TABLE tasks (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    task_type VARCHAR(30) NOT NULL,         /* ('PING_URL', 'WRITE FILE', 'READ_FILE') validate in the application*/
    interval_minutes INTEGER NOT NULL,
    is_active INTEGER NOT NULL DEFAULT 1,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);