USE smartcampus;
GO
IF OBJECT_ID('sp_student_grades') IS NOT NULL DROP PROCEDURE sp_student_grades;
GO
CREATE PROCEDURE sp_student_grades
    @studentEmail NVARCHAR(150)
AS
BEGIN
    SET NOCOUNT ON;
    SELECT c.code, c.title, g.grade
    FROM users u
    JOIN grades g ON g.student_id = u.id
    JOIN courses c ON c.id = g.course_id
    WHERE u.email = @studentEmail;
END;
GO