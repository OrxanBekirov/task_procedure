Create database Library
use Library
Create Table Books(
Id int primary key identity,
AuthordId int ,
[Name]nvarchar(101),
 CHECK (LEN([Name]) >= 2 AND LEN([Name]) <= 100),
[PageCount] int,
CHECK (LEN([PAGECOUNT])>=10)
)
CREATE TABLE Authors(
Id int PRIMARY KEY IDENTITY,
Name nvarchar(50),
Surname nvarchar(50)
)
Alter Table Books
add constraint fk_books_authors 
foreign key (AuthordId) references Authors(Id);

select * from Books
select * from Authors

Create View _BookswithAuthors AS 
select Books.Id,Books.Name as BookName, Books.PageCount,Authors.Name as AuthorName from Books join Authors on Books.AuthordId=Authors.Id
select * from _BookswithAuthors
create Procedure  booknameadnauothorname @bookname nvarchar(25) ,@authorname nvarchar(25)
as
begin 
     select Books.Id,Books.Name as BookName, Books.PageCount,Authors.Name as AuthorName from Books
     join Authors on Books.AuthordId=Authors.Id where Books.Name=@bookname and Authors.Name=@authorname     
end
exec booknameadnauothorname 'abide','Kamal';

CREATE FUNCTION MinPageCount (@MinPageCount INT)
RETURNS INT
AS
BEGIN
      DECLARE @RESULT INT
    IF @MinPageCount IS NULL
        SET @MinPageCount = 10;
         select  @RESULT= COUNT(*)  from Books
     join Authors on Books.AuthordId=Authors.Id where Books.PageCount>@MinPageCount
    RETURN @RESULT;
END;


