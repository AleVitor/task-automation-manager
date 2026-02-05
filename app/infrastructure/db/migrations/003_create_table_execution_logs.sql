-- SQLite
CREATE TABLE execution_logs (
    id INT PRIMARY KEY,
    task_id INT NOT NULL,
    started_at DATETIME NOT NULL,
    finished_at DATETIME,
    status NOT NULL,    /* ('SUCESS', 'ERROR') validate in the application */
    message TEXT,

        CONSTRAINT fk_execution_task
            FOREIGN KEY (task_id)
            REFERENCES tasks(id)
            ON DELETE CASCADE
);