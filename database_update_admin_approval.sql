USE mecmate_db;

ALTER TABLE materials
  ADD COLUMN status ENUM('pending','approved','rejected') NOT NULL DEFAULT 'pending' AFTER course_id,
  ADD COLUMN rejection_reason TEXT NULL AFTER status,
  ADD COLUMN reviewed_by INT NULL AFTER rejection_reason,
  ADD COLUMN reviewed_at DATETIME NULL AFTER reviewed_by;

ALTER TABLE materials
  ADD CONSTRAINT fk_materials_reviewed_by FOREIGN KEY (reviewed_by) REFERENCES users(user_id) ON DELETE SET NULL;

-- Existing materials from the old version can be approved so they remain visible.
UPDATE materials SET status='approved' WHERE status='pending';

-- Default admin account for testing
-- Email: admin@mecmate.local
-- Password: Admin@12345
INSERT INTO users (first_name, last_name, email, password_hash, role) VALUES
('MECMate', 'Admin', 'admin@mecmate.local', '$2y$12$uX4UkQwM.FPW7d1vevbowOMinJWtEPOgbj1dYkQkw7iFic082wkqq', 'admin')
ON DUPLICATE KEY UPDATE role='admin';
