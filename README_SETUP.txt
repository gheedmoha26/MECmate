MEC Mate - PHP + MySQL Version

1. Copy this folder to:
   C:\xampp\htdocs\MECMate_Full_PHP_SQL

2. Start XAMPP:
   - Apache
   - MySQL

3. Open phpMyAdmin:
   http://localhost/phpmyadmin

4. For a fresh installation:
   Import database.sql

5. If you already imported the old database before this admin approval update:
   Import database_update_admin_approval.sql instead of deleting your data.

6. Open the website:
   http://localhost/MECMate_Full_PHP_SQL/

Default Admin Account:
Email: admin@mecmate.local
Password: Admin@12345

Student Flow:
- Student signs up or logs in.
- Student uploads material from Upload page.
- New upload status is Pending.
- Pending uploads are hidden from Home, Courses, Course Detail, ratings, and comments.
- Student can track status from My Uploads.
- If rejected, the rejection reason appears in My Uploads.

Admin Flow:
- Admin logs in using the admin account.
- Admin opens Review Materials from the sidebar.
- Admin can open uploaded file, approve it, or reject it with a reason.
- Approved materials become visible to all students.
- Rejected materials stay hidden and are shown only to the uploader with the reason.

Password Reset Update:
- New_password.php no longer asks for email.
- It now asks for New Password and Confirm Password.
- Client-side validation checks lowercase, uppercase, number, special character, and minimum length.
- api/actions.php updates the password.

Important:
This password reset is simplified for semester demonstration. A production system should use a secure reset token or email verification.
