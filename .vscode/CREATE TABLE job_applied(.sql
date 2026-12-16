CREATE TABLE job_applied(
    job_id INT,
    application_sent_date DATE,
    custom_resume BOOLEAN,
    resume_file_name VARCHAR(255),
    cover_letter_sent BOOLEAN,
    cover_letter_file_name VARCHAR(255),
    status VARCHAR(50)
);

INSERT into job_applied VALUES
(1,'2024-02-01',true,'Resume_01.pdf',true,'cover_letter_01.pdf','submitted'),
(2,'2024-02-02',false,'Resume_02.pdf',false,'null','Rejected'),
(3,'2024-02-03',true,'Resume_03.pdf',true,'cover_letter_03.pdf','submitted'),
(4,'2024-02-04',false,'Resume_04.pdf',false,'null','Rejected'),
(5,'2024-02-05',true,'Resume_05.pdf',true,'cover_letter_05.pdf','submitted');


ALTER TABLE job_applied
ADD contact VARCHAR(50);

UPDATE job_applied
SET contact = 'Nisarg'
WHERE job_id = 1;

UPDATE job_applied
SET contact = 'Harry'
WHERE job_id = 2;

UPDATE job_applied
SET contact = 'Purvesh'
WHERE job_id = 3;

UPDATE job_applied
SET contact = 'Geet'
WHERE job_id = 4;

UPDATE job_applied
SET contact = 'Kevel'
WHERE job_id = 5;

ALTER TABLE job_applied
RENAME COLUMN contact To contact_Name;

ALTER Table job_applied
ALTER COLUMN contact_name TYPE TEXT;

ALTER TABLE job_applied
DROP COLUMN contact_name;

DROP Table job_applied;