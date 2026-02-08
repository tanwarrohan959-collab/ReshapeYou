create database reshapeyou;
use reshapeyou;
CREATE TABLE MembershipType (
    MembershipTypeID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(50) NOT NULL,
    Description VARCHAR(255),
    Monthly_Fee DECIMAL(7,2) NOT NULL,
    MaxClasses_PerWeek INT,
    IncludesPTSessions BOOLEAN DEFAULT FALSE
);
INSERT INTO MembershipType (Name, Description, Monthly_Fee, MaxClasses_PerWeek, IncludesPTSessions)
VALUES
('Standard 1', 'Standard access plan 1', 30.00, 3, FALSE),
('Standard 2', 'Standard access plan 2', 30.00, 3, FALSE),
('Standard 3', 'Standard access plan 3', 30.00, 3, FALSE),
('Standard 4', 'Standard access plan 4', 30.00, 3, FALSE),
('Standard 5', 'Standard access plan 5', 30.00, 3, FALSE),
('Standard 6', 'Standard access plan 6', 30.00, 3, FALSE),
('Standard 7', 'Standard access plan 7', 30.00, 3, FALSE),
('Standard 8', 'Standard access plan 8', 30.00, 3, FALSE),
('Standard 9', 'Standard access plan 9', 30.00, 3, FALSE),
('Standard 10', 'Standard access plan 10', 30.00, 3, FALSE),
('Premium 11', 'Premium access plan 11', 50.00, 7, FALSE),
('Premium 12', 'Premium access plan 12', 50.00, 7, FALSE),
('Premium 13', 'Premium access plan 13', 50.00, 7, FALSE),
('Premium 14', 'Premium access plan 14', 50.00, 7, FALSE),
('Premium 15', 'Premium access plan 15', 50.00, 7, FALSE),
('Premium 16', 'Premium access plan 16', 50.00, 7, FALSE),
('Premium 17', 'Premium access plan 17', 50.00, 7, FALSE),
('Premium 18', 'Premium access plan 18', 50.00, 7, FALSE),
('Premium 19', 'Premium access plan 19', 50.00, 7, FALSE),
('Premium 20', 'Premium access plan 20', 50.00, 7, FALSE),
('PT Plus 21', 'PT Plus plan 21', 90.00, 7, TRUE),
('PT Plus 22', 'PT Plus plan 22', 90.00, 7, TRUE),
('PT Plus 23', 'PT Plus plan 23', 90.00, 7, TRUE),
('PT Plus 24', 'PT Plus plan 24', 90.00, 7, TRUE),
('PT Plus 25', 'PT Plus plan 25', 90.00, 7, TRUE),
('PT Plus 26', 'PT Plus plan 26', 90.00, 7, TRUE),
('PT Plus 27', 'PT Plus plan 27', 90.00, 7, TRUE),
('PT Plus 28', 'PT Plus plan 28', 90.00, 7, TRUE),
('PT Plus 29', 'PT Plus plan 29', 90.00, 7, TRUE),
('PT Plus 30', 'PT Plus plan 30', 90.00, 7, TRUE),
('Weekend 31', 'Weekend-only access 31', 25.00, 2, FALSE),
('Weekend 32', 'Weekend-only access 32', 25.00, 2, FALSE),
('Weekend 33', 'Weekend-only access 33', 25.00, 2, FALSE),
('Weekend 34', 'Weekend-only access 34', 25.00, 2, FALSE),
('Weekend 35', 'Weekend-only access 35', 25.00, 2, FALSE),
('Weekend 36', 'Weekend-only access 36', 25.00, 2, FALSE),
('Weekend 37', 'Weekend-only access 37', 25.00, 2, FALSE),
('Morning 38', 'Morning access plan 38', 28.00, 4, FALSE),
('Morning 39', 'Morning access plan 39', 28.00, 4, FALSE),
('Morning 40', 'Morning access plan 40', 28.00, 4, FALSE),
('Morning 41', 'Morning access plan 41', 28.00, 4, FALSE),
('Morning 42', 'Morning access plan 42', 28.00, 4, FALSE),
('Morning 43', 'Morning access plan 43', 28.00, 4, FALSE),
('Morning 44', 'Morning access plan 44', 28.00, 4, FALSE),
('Corporate 45', 'Corporate plan 45', 60.00, 7, FALSE),
('Corporate 46', 'Corporate plan 46', 60.00, 7, FALSE),
('Corporate 47', 'Corporate plan 47', 60.00, 7, FALSE),
('Corporate 48', 'Corporate plan 48', 60.00, 7, FALSE),
('Student 49', 'Student plan 49', 25.00, 4, FALSE),
('Student 50', 'Student plan 50', 25.00, 4, FALSE),
('Student 51', 'Student plan 51', 25.00, 4, FALSE),
('Student 52', 'Student plan 52', 25.00, 4, FALSE),
('Student 53', 'Student plan 53', 25.00, 4, FALSE),
('Student 54', 'Student plan 54', 25.00, 4, FALSE),
('Student 55', 'Student plan 55', 25.00, 4, FALSE);
select * from membershiptype;

CREATE TABLE Staff (
    StaffID INT PRIMARY KEY AUTO_INCREMENT,
    First_Name VARCHAR(50) NOT NULL,
    Last_Name VARCHAR(50) NOT NULL,
    Role ENUM('Manager','Reception','Trainer','Maintenance') NOT NULL,
    Hire_Date DATE NOT NULL,
    End_Date DATE,
    Phone VARCHAR(20),
    Email VARCHAR(100) UNIQUE,
    Specialisation VARCHAR(100),
    HourlyRate DECIMAL(7,2),
    ActiveFlag BOOLEAN DEFAULT TRUE
);
INSERT INTO Staff (First_Name, Last_Name, Role, Hire_Date, Phone, Email, Specialisation, HourlyRate)
VALUES
('Rohan','Sharma','Manager','2024-01-10','07111 100001','staff1@reshapeyou.com','Operations',25.00),
('Sara','Khan','Reception','2024-02-01','07111 100002','staff2@reshapeyou.com','Front Desk',12.50),
('Lewis','Brown','Trainer','2024-02-15','07111 100003','staff3@reshapeyou.com','Strength',20.00),
('Anita','Patel','Trainer','2024-03-01','07111 100004','staff4@reshapeyou.com','Yoga',19.00),
('Mark','Jones','Maintenance','2024-03-05','07111 100005','staff5@reshapeyou.com','Equipment',14.00),
('Emma','Clark','Trainer','2024-03-10','07111 100006','staff6@reshapeyou.com','Zumba',18.50),
('David','Wilson','Trainer','2024-03-12','07111 100007','staff7@reshapeyou.com','Boxing',19.50),
('Olivia','Hall','Reception','2024-03-15','07111 100008','staff8@reshapeyou.com','Memberships',12.75),
('Noah','Roberts','Trainer','2024-03-18','07111 100009','staff9@reshapeyou.com','HIIT',19.25),
('Mia','Edwards','Trainer','2024-03-20','07111 100010','staff10@reshapeyou.com','Pilates',18.75),
('Ethan','Walker','Maintenance','2024-03-22','07111 100011','staff11@reshapeyou.com','Cleaning',13.50),
('Ava','Thompson','Trainer','2024-03-24','07111 100012','staff12@reshapeyou.com','Spin',18.90),
('Liam','White','Trainer','2024-03-26','07111 100013','staff13@reshapeyou.com','CrossFit',20.50),
('Isla','Harris','Reception','2024-03-28','07111 100014','staff14@reshapeyou.com','Sales',12.60),
('Jacob','Martin','Trainer','2024-03-30','07111 100015','staff15@reshapeyou.com','MMA',21.00),
('Sophie','Lewis','Trainer','2024-04-01','07111 100016','staff16@reshapeyou.com','Yoga',19.25),
('Mason','Young','Maintenance','2024-04-03','07111 100017','staff17@reshapeyou.com','Repairs',14.25),
('Chloe','King','Trainer','2024-04-05','07111 100018','staff18@reshapeyou.com','Dance',18.40),
('Logan','Scott','Trainer','2024-04-07','07111 100019','staff19@reshapeyou.com','Strength',20.10),
('Lily','Green','Reception','2024-04-09','07111 100020','staff20@reshapeyou.com','Admin',12.40),
('Harry','Baker','Trainer','2024-04-11','07111 100021','staff21@reshapeyou.com','Boxing',19.80),
('Grace','Adams','Trainer','2024-04-13','07111 100022','staff22@reshapeyou.com','Cardio',18.60),
('Oscar','Nelson','Trainer','2024-04-15','07111 100023','staff23@reshapeyou.com','Strength',20.20),
('Freya','Carter','Trainer','2024-04-17','07111 100024','staff24@reshapeyou.com','Yoga',19.30),
('Leo','Mitchell','Maintenance','2024-04-19','07111 100025','staff25@reshapeyou.com','Maintenance',14.10),
('Ella','Perez','Trainer','2024-04-21','07111 100026','staff26@reshapeyou.com','Zumba',18.55),
('Joshua','Robinson','Trainer','2024-04-23','07111 100027','staff27@reshapeyou.com','Spin',18.95),
('Poppy','Turner','Reception','2024-04-25','07111 100028','staff28@reshapeyou.com','Front Desk',12.55),
('Daniel','Phillips','Trainer','2024-04-27','07111 100029','staff29@reshapeyou.com','HIIT',19.35),
('Ruby','Campbell','Trainer','2024-04-29','07111 100030','staff30@reshapeyou.com','Dance',18.70),
('Arthur','Parker','Trainer','2024-05-01','07111 100031','staff31@reshapeyou.com','CrossFit',20.40),
('Evie','Evans','Trainer','2024-05-03','07111 100032','staff32@reshapeyou.com','Pilates',18.65),
('James','Collins','Maintenance','2024-05-05','07111 100033','staff33@reshapeyou.com','Equipment',14.30),
('Harper','Stewart','Trainer','2024-05-07','07111 100034','staff34@reshapeyou.com','Yoga',19.15),
('Theo','Morris','Trainer','2024-05-09','07111 100035','staff35@reshapeyou.com','Strength',20.05),
('Millie','Rogers','Reception','2024-05-11','07111 100036','staff36@reshapeyou.com','Sales',12.45),
('Aria','Reed','Trainer','2024-05-13','07111 100037','staff37@reshapeyou.com','Cardio',18.80),
('Harrison','Cook','Trainer','2024-05-15','07111 100038','staff38@reshapeyou.com','Boxing',19.60),
('Rosie','Morgan','Trainer','2024-05-17','07111 100039','staff39@reshapeyou.com','Zumba',18.50),
('Jaxon','Bell','Trainer','2024-05-19','07111 100040','staff40@reshapeyou.com','Strength',20.30),
('Imogen','Murphy','Trainer','2024-05-21','07111 100041','staff41@reshapeyou.com','Yoga',19.05),
('Louie','Bailey','Maintenance','2024-05-23','07111 100042','staff42@reshapeyou.com','Cleaning',13.70),
('Phoebe','Rivera','Trainer','2024-05-25','07111 100043','staff43@reshapeyou.com','Spin',18.85),
('Riley','Cooper','Trainer','2024-05-27','07111 100044','staff44@reshapeyou.com','HIIT',19.45),
('Sienna','Richardson','Reception','2024-05-29','07111 100045','staff45@reshapeyou.com','Admin',12.35),
('Adam','Cox','Trainer','2024-05-31','07111 100046','staff46@reshapeyou.com','Strength',20.15),
('Matilda','Howard','Trainer','2024-06-02','07111 100047','staff47@reshapeyou.com','Dance',18.60),
('Ryan','Ward','Trainer','2024-06-04','07111 100048','staff48@reshapeyou.com','Boxing',19.70),
('Eliza','Torres','Trainer','2024-06-06','07111 100049','staff49@reshapeyou.com','Yoga',19.10),
('Finn','Peterson','Maintenance','2024-06-08','07111 100050','staff50@reshapeyou.com','Repairs',14.20),
('Nancy','Gray','Trainer','2024-06-10','07111 100051','staff51@reshapeyou.com','Zumba',18.45),
('Caleb','Ramirez','Trainer','2024-06-12','07111 100052','staff52@reshapeyou.com','Spin',18.90),
('Lottie','James','Reception','2024-06-14','07111 100053','staff53@reshapeyou.com','Front Desk',12.50),
('Jude','Watson','Trainer','2024-06-16','07111 100054','staff54@reshapeyou.com','HIIT',19.55),
('Bella','Brooks','Trainer','2024-06-18','07111 100055','staff55@reshapeyou.com','Pilates',18.70);

select * from staff;

CREATE TABLE Class (
    ClassID INT PRIMARY KEY AUTO_INCREMENT,
    Class_Name VARCHAR(50) NOT NULL,
    Difficulty_Level ENUM('Beginner','Intermediate','Advanced') NOT NULL,
    Duration_Minutes INT NOT NULL
);

INSERT INTO Class (Class_Name, Difficulty_Level, Duration_Minutes)
VALUES
('Strength Training 1','Intermediate',60),
('Strength Training 2','Intermediate',60),
('Strength Training 3','Intermediate',60),
('Zumba 1','Beginner',45),
('Zumba 2','Beginner',45),
('Zumba 3','Beginner',45),
('Yoga Flow 1','Beginner',60),
('Yoga Flow 2','Beginner',60),
('Yoga Flow 3','Beginner',60),
('HIIT Blast 1','Advanced',30),
('HIIT Blast 2','Advanced',30),
('HIIT Blast 3','Advanced',30),
('Boxing Fundamentals 1','Intermediate',60),
('Boxing Fundamentals 2','Intermediate',60),
('Boxing Fundamentals 3','Intermediate',60),
('Pilates Core 1','Beginner',55),
('Pilates Core 2','Beginner',55),
('Spin Express 1','Intermediate',40),
('Spin Express 2','Intermediate',40),
('Dance Cardio 1','Beginner',50),
('Dance Cardio 2','Beginner',50),
('CrossFit Intro 1','Advanced',45),
('CrossFit Intro 2','Advanced',45),
('Mobility & Stretch 1','Beginner',45),
('Mobility & Stretch 2','Beginner',45),
('Strength Training 4','Intermediate',60),
('Strength Training 5','Intermediate',60),
('Zumba 4','Beginner',45),
('Zumba 5','Beginner',45),
('Yoga Flow 4','Beginner',60),
('Yoga Flow 5','Beginner',60),
('HIIT Blast 4','Advanced',30),
('HIIT Blast 5','Advanced',30),
('Boxing Fundamentals 4','Intermediate',60),
('Boxing Fundamentals 5','Intermediate',60),
('Pilates Core 3','Beginner',55),
('Pilates Core 4','Beginner',55),
('Spin Express 3','Intermediate',40),
('Spin Express 4','Intermediate',40),
('Dance Cardio 3','Beginner',50),
('Dance Cardio 4','Beginner',50),
('CrossFit Intro 3','Advanced',45),
('CrossFit Intro 4','Advanced',45),
('Mobility & Stretch 3','Beginner',45),
('Mobility & Stretch 4','Beginner',45),
('Strength Training 6','Intermediate',60),
('Strength Training 7','Intermediate',60),
('Zumba 6','Beginner',45),
('Zumba 7','Beginner',45),
('Yoga Flow 6','Beginner',60),
('Yoga Flow 7','Beginner',60),
('HIIT Blast 6','Advanced',30),
('HIIT Blast 7','Advanced',30),
('Pilates Core 5','Beginner',55),
('Spin Express 5','Intermediate',40),
('CrossFit Intro 5','Advanced',45);

select * from class;

CREATE TABLE Member (
    MemberID INT PRIMARY KEY AUTO_INCREMENT,
    First_Name VARCHAR(50) NOT NULL,
    LastN_ame VARCHAR(50) NOT NULL,
    DateOfBirth DATE NOT NULL,
    Gender ENUM('Male','Female','Other'),
    Phone VARCHAR(20) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Address_Line VARCHAR(100),
    City VARCHAR(50),
    Postcode VARCHAR(10),
    MembershipTypeID INT NOT NULL,
    Join_Date DATE NOT NULL,
    Status ENUM('Active','Frozen','Cancelled') DEFAULT 'Active',
    AssignedTrainerID INT,
    CONSTRAINT fk_member_membership
        FOREIGN KEY (MembershipTypeID) REFERENCES MembershipType(MembershipTypeID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_member_trainer
        FOREIGN KEY (AssignedTrainerID) REFERENCES Staff(StaffID)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

INSERT INTO Member (First_Name, LastN_ame, DateOfBirth, Gender, Phone, Email,
                    Address_Line, City, Postcode, MembershipTypeID, Join_Date, Status, AssignedTrainerID)
VALUES
('Priya','Mehta','1995-06-12','Female','07112 200001','member1@example.com','10 Hill Street','Glasgow','G1 1AA',2,'2025-01-05','Active',3),
('James','Wilson','1990-09-23','Male','07112 200002','member2@example.com','22 River Road','Glasgow','G1 1AB',1,'2025-01-06','Active',3),
('Aisha','Ali','1998-03-08','Female','07112 200003','member3@example.com','5 Park Lane','Glasgow','G1 1AC',3,'2025-01-07','Active',4),
('Tom','Fraser','1987-11-30','Male','07112 200004','member4@example.com','8 Queen Street','Glasgow','G1 1AD',4,'2025-01-08','Active',9),
('Neha','Singh','1993-12-19','Female','07112 200005','member5@example.com','3 King Close','Glasgow','G1 1AE',5,'2025-01-09','Frozen',4),
('Rahul','Verma','1994-04-15','Male','07112 200006','member6@example.com','12 Oak Avenue','Glasgow','G1 1AF',6,'2025-01-10','Active',6),
('Emily','Johnson','1997-07-21','Female','07112 200007','member7@example.com','7 Maple Street','Glasgow','G1 1AG',7,'2025-01-11','Active',7),
('Liam','Brown','1992-01-30','Male','07112 200008','member8@example.com','19 Birch Road','Glasgow','G1 1AH',8,'2025-01-12','Active',8),
('Sofia','Garcia','1999-05-10','Female','07112 200009','member9@example.com','4 Cedar Lane','Glasgow','G1 1AJ',9,'2025-01-13','Active',10),
('Oliver','Davis','1988-08-18','Male','07112 200010','member10@example.com','6 Elm Street','Glasgow','G1 1AK',10,'2025-01-14','Active',11),
('Isabella','Miller','1996-02-14','Female','07112 200011','member11@example.com','11 Pine Close','Glasgow','G1 1AL',11,'2025-01-15','Active',12),
('Noah','Martinez','1991-10-05','Male','07112 200012','member12@example.com','21 Willow Way','Glasgow','G1 1AM',12,'2025-01-16','Active',13),
('Mia','Hernandez','1998-09-09','Female','07112 200013','member13@example.com','9 Spruce Court','Glasgow','G1 1AN',13,'2025-01-17','Active',14),
('Ethan','Lopez','1989-03-03','Male','07112 200014','member14@example.com','15 Ash Drive','Glasgow','G1 1AP',14,'2025-01-18','Active',15),
('Ava','Gonzalez','1994-11-11','Female','07112 200015','member15@example.com','2 Ivy Street','Glasgow','G1 1AQ',15,'2025-01-19','Active',16),
('Lucas','Wilson','1993-07-07','Male','07112 200016','member16@example.com','14 Rose Lane','Glasgow','G1 1AR',16,'2025-01-20','Active',17),
('Amelia','Anderson','1997-01-01','Female','07112 200017','member17@example.com','18 Lily Road','Glasgow','G1 1AS',17,'2025-01-21','Active',18),
('Logan','Thomas','1990-06-06','Male','07112 200018','member18@example.com','20 Daisy Close','Glasgow','G1 1AT',18,'2025-01-22','Active',19),
('Harper','Taylor','1995-09-19','Female','07112 200019','member19@example.com','16 Poppy Place','Glasgow','G1 1AU',19,'2025-01-23','Active',20),
('Jacob','Moore','1992-02-22','Male','07112 200020','member20@example.com','30 Orchid Way','Glasgow','G1 1AW',20,'2025-01-24','Active',21),
('Ella','Jackson','1996-04-24','Female','07112 200021','member21@example.com','32 Tulip Court','Glasgow','G1 1AX',21,'2025-01-25','Active',22),
('Michael','Martin','1987-12-12','Male','07112 200022','member22@example.com','34 Violet Road','Glasgow','G1 1AY',22,'2025-01-26','Active',23),
('Grace','Lee','1999-08-08','Female','07112 200023','member23@example.com','36 Iris Street','Glasgow','G1 1AZ',23,'2025-01-27','Active',24),
('Henry','Perez','1991-03-13','Male','07112 200024','member24@example.com','38 Fern Lane','Glasgow','G1 1BA',24,'2025-01-28','Active',25),
('Chloe','Thompson','1993-05-15','Female','07112 200025','member25@example.com','40 Palm Avenue','Glasgow','G1 1BB',25,'2025-01-29','Active',26),
('Benjamin','White','1992-09-09','Male','07112 200026','member26@example.com','42 Oak Court','Glasgow','G1 1BC',26,'2025-01-30','Active',27),
('Lily','Harris','1998-10-10','Female','07112 200027','member27@example.com','44 Maple Road','Glasgow','G1 1BD',27,'2025-01-31','Active',28),
('Daniel','Sanchez','1989-11-20','Male','07112 200028','member28@example.com','46 Birch Street','Glasgow','G1 1BE',28,'2025-02-01','Active',29),
('Sofia','Clark','1994-01-18','Female','07112 200029','member29@example.com','48 Cedar Way','Glasgow','G1 1BF',29,'2025-02-02','Active',30),
('Jack','Ramirez','1988-02-28','Male','07112 200030','member30@example.com','50 Spruce Close','Glasgow','G1 1BG',30,'2025-02-03','Active',31),
('Scarlett','Lewis','1996-03-30','Female','07112 200031','member31@example.com','52 Elm Place','Glasgow','G1 1BH',31,'2025-02-04','Active',32),
('Samuel','Walker','1991-04-04','Male','07112 200032','member32@example.com','54 Pine Lane','Glasgow','G1 1BJ',32,'2025-02-05','Active',33),
('Hannah','Young','1997-05-05','Female','07112 200033','member33@example.com','56 Willow Road','Glasgow','G1 1BK',33,'2025-02-06','Active',34),
('Matthew','Hall','1993-06-06','Male','07112 200034','member34@example.com','58 Ash Street','Glasgow','G1 1BL',34,'2025-02-07','Active',35),
('Zara','Allen','1999-07-07','Female','07112 200035','member35@example.com','60 Ivy Close','Glasgow','G1 1BM',35,'2025-02-08','Active',36),
('Joseph','King','1987-08-08','Male','07112 200036','member36@example.com','62 Rose Court','Glasgow','G1 1BN',36,'2025-02-09','Active',37),
('Maya','Wright','1994-09-09','Female','07112 200037','member37@example.com','64 Lily Way','Glasgow','G1 1BP',37,'2025-02-10','Active',38),
('Owen','Scott','1989-10-10','Male','07112 200038','member38@example.com','66 Daisy Road','Glasgow','G1 1BQ',38,'2025-02-11','Active',39),
('Layla','Torres','1995-11-11','Female','07112 200039','member39@example.com','68 Poppy Street','Glasgow','G1 1BR',39,'2025-02-12','Active',40),
('Ryan','Nguyen','1992-12-12','Male','07112 200040','member40@example.com','70 Orchid Close','Glasgow','G1 1BS',40,'2025-02-13','Active',41),
('Ellie','Hill','1996-01-01','Female','07112 200041','member41@example.com','72 Tulip Lane','Glasgow','G1 1BT',41,'2025-02-14','Active',42),
('Luke','Green','1990-02-02','Male','07112 200042','member42@example.com','74 Violet Court','Glasgow','G1 1BU',42,'2025-02-15','Active',43),
('Abigail','Adams','1998-03-03','Female','07112 200043','member43@example.com','76 Iris Road','Glasgow','G1 1BW',43,'2025-02-16','Active',44),
('Jayden','Bennett','1991-04-04','Male','07112 200044','member44@example.com','78 Fern Close','Glasgow','G1 1BX',44,'2025-02-17','Active',45),
('Rosie','Gray','1997-05-05','Female','07112 200045','member45@example.com','80 Palm Street','Glasgow','G1 1BY',45,'2025-02-18','Active',46),
('Carter','Price','1988-06-06','Male','07112 200046','member46@example.com','82 Oak Lane','Glasgow','G1 1BZ',46,'2025-02-19','Active',47),
('Erin','Ross','1993-07-07','Female','07112 200047','member47@example.com','84 Maple Close','Glasgow','G1 1CA',47,'2025-02-20','Active',48),
('Blake','Hughes','1992-08-08','Male','07112 200048','member48@example.com','86 Birch Court','Glasgow','G1 1CB',48,'2025-02-21','Active',49),
('Nina','Foster','1999-09-09','Female','07112 200049','member49@example.com','88 Cedar Road','Glasgow','G1 1CC',49,'2025-02-22','Active',50),
('Tyler','Perry','1990-10-10','Male','07112 200050','member50@example.com','90 Spruce Street','Glasgow','G1 1CD',50,'2025-02-23','Active',51),
('Heidi','Russell','1995-11-11','Female','07112 200051','member51@example.com','92 Elm Road','Glasgow','G1 1CE',51,'2025-02-24','Active',52),
('Elliot','Burns','1989-12-12','Male','07112 200052','member52@example.com','94 Pine Close','Glasgow','G1 1CF',52,'2025-02-25','Active',53),
('Paige','Stone','1994-01-15','Female','07112 200053','member53@example.com','96 Willow Street','Glasgow','G1 1CG',53,'2025-02-26','Active',54),
('Reece','Hudson','1992-02-16','Male','07112 200054','member54@example.com','98 Ash Lane','Glasgow','G1 1CH',54,'2025-02-27','Active',55),
('Alicia','Reid','1997-03-17','Female','07112 200055','member55@example.com','100 Ivy Court','Glasgow','G1 1CJ',55,'2025-02-28','Cancelled',NULL);

select * from member;

CREATE TABLE Payment (
    Payment_ID INT PRIMARY KEY AUTO_INCREMENT,
    MemberID INT NOT NULL,
    Payment_Date DATE NOT NULL,
    Amount DECIMAL(7,2) NOT NULL,
    Payment_Method ENUM('Cash','Card','Online') NOT NULL,
    Payment_Type ENUM('Membership','PT Package','Drop-in','Other') NOT NULL,
    Reference_Number VARCHAR(50),
    ProcessedByStaffID INT,
    CONSTRAINT fk_payment_member
        FOREIGN KEY (MemberID) REFERENCES Member(MemberID)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_payment_staff
        FOREIGN KEY (ProcessedByStaffID) REFERENCES Staff(StaffID)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

INSERT INTO Payment (MemberID, Payment_Date, Amount, Payment_Method, Payment_Type, Reference_Number, ProcessedByStaffID)
VALUES
(1,'2025-02-28',55.00,'Card','Membership','INV-0001',2),
(2,'2025-02-28',30.00,'Online','Membership','INV-0002',2),
(3,'2025-02-28',90.00,'Card','Membership','INV-0003',2),
(4,'2025-02-28',25.00,'Cash','Membership','INV-0004',8),
(5,'2025-02-28',28.00,'Card','Membership','INV-0005',8),
(6,'2025-03-01',30.00,'Card','Membership','INV-0006',8),
(7,'2025-03-01',50.00,'Online','Membership','INV-0007',20),
(8,'2025-03-01',90.00,'Card','Membership','INV-0008',20),
(9,'2025-03-01',25.00,'Cash','Membership','INV-0009',20),
(10,'2025-03-01',28.00,'Online','Membership','INV-0010',20),
(11,'2025-03-02',30.00,'Card','Membership','INV-0011',28),
(12,'2025-03-02',50.00,'Card','Membership','INV-0012',28),
(13,'2025-03-02',90.00,'Online','Membership','INV-0013',28),
(14,'2025-03-02',25.00,'Cash','Membership','INV-0014',28),
(15,'2025-03-02',28.00,'Card','Membership','INV-0015',28),
(16,'2025-03-03',30.00,'Card','Membership','INV-0016',36),
(17,'2025-03-03',50.00,'Online','Membership','INV-0017',36),
(18,'2025-03-03',90.00,'Card','Membership','INV-0018',36),
(19,'2025-03-03',25.00,'Cash','Membership','INV-0019',36),
(20,'2025-03-03',28.00,'Online','Membership','INV-0020',36),
(21,'2025-03-04',30.00,'Card','Membership','INV-0021',45),
(22,'2025-03-04',50.00,'Card','Membership','INV-0022',45),
(23,'2025-03-04',90.00,'Online','Membership','INV-0023',45),
(24,'2025-03-04',25.00,'Cash','Membership','INV-0024',45),
(25,'2025-03-04',28.00,'Card','Membership','INV-0025',45),
(26,'2025-03-05',30.00,'Card','Membership','INV-0026',53),
(27,'2025-03-05',50.00,'Online','Membership','INV-0027',53),
(28,'2025-03-05',90.00,'Card','Membership','INV-0028',53),
(29,'2025-03-05',25.00,'Cash','Membership','INV-0029',53),
(30,'2025-03-05',28.00,'Online','Membership','INV-0030',53),
(31,'2025-03-06',90.00,'Card','PT Package','PT-0031',2),
(32,'2025-03-06',40.00,'Card','Drop-in','DR-0032',8),
(33,'2025-03-06',15.00,'Cash','Drop-in','DR-0033',20),
(34,'2025-03-06',20.00,'Online','Other','OT-0034',28),
(35,'2025-03-06',90.00,'Card','PT Package','PT-0035',36),
(36,'2025-03-07',30.00,'Card','Membership','INV-0036',45),
(37,'2025-03-07',50.00,'Online','Membership','INV-0037',53),
(38,'2025-03-07',90.00,'Card','Membership','INV-0038',2),
(39,'2025-03-07',25.00,'Cash','Membership','INV-0039',8),
(40,'2025-03-07',28.00,'Online','Membership','INV-0040',20),
(41,'2025-03-08',30.00,'Card','Membership','INV-0041',28),
(42,'2025-03-08',50.00,'Card','Membership','INV-0042',36),
(43,'2025-03-08',90.00,'Online','Membership','INV-0043',45),
(44,'2025-03-08',25.00,'Cash','Membership','INV-0044',53),
(45,'2025-03-08',28.00,'Card','Membership','INV-0045',2),
(46,'2025-03-09',30.00,'Card','Membership','INV-0046',8),
(47,'2025-03-09',50.00,'Online','Membership','INV-0047',20),
(48,'2025-03-09',90.00,'Card','Membership','INV-0048',28),
(49,'2025-03-09',25.00,'Cash','Membership','INV-0049',36),
(50,'2025-03-09',28.00,'Online','Membership','INV-0050',45),
(51,'2025-03-10',90.00,'Card','PT Package','PT-0051',3),
(52,'2025-03-10',40.00,'Card','Drop-in','DR-0052',6),
(53,'2025-03-10',15.00,'Cash','Drop-in','DR-0053',9),
(54,'2025-03-10',20.00,'Online','Other','OT-0054',12),
(55,'2025-03-10',90.00,'Card','PT Package','PT-0055',15);

select * from payment;

CREATE TABLE ClassSchedule (
    ScheduleID INT PRIMARY KEY AUTO_INCREMENT,
    ClassID INT NOT NULL,
    RoomName VARCHAR(50) NOT NULL,
    TrainerID INT ,
    StartDateTime DATETIME NOT NULL,
    EndDateTime DATETIME NOT NULL,
    MaxAttendees INT NOT NULL,
    CONSTRAINT fk_schedule_class
        FOREIGN KEY (ClassID) REFERENCES Class(ClassID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_schedule_trainer
        FOREIGN KEY (TrainerID) REFERENCES Staff(StaffID)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

INSERT INTO ClassSchedule (ClassID, RoomName, TrainerID, StartDateTime, EndDateTime, MaxAttendees)
VALUES
(1,'Weights Area',3,'2025-03-01 07:00:00','2025-03-01 08:00:00',20),
(2,'Weights Area',3,'2025-03-02 07:00:00','2025-03-02 08:00:00',20),
(3,'Weights Area',19,'2025-03-03 07:00:00','2025-03-03 08:00:00',20),
(4,'Studio A',6,'2025-03-01 18:00:00','2025-03-01 18:45:00',25),
(5,'Studio A',6,'2025-03-02 18:00:00','2025-03-02 18:45:00',25),
(6,'Studio A',26,'2025-03-03 18:00:00','2025-03-03 18:45:00',25),
(7,'Studio B',4,'2025-03-01 07:30:00','2025-03-01 08:30:00',20),
(8,'Studio B',16,'2025-03-02 07:30:00','2025-03-02 08:30:00',20),
(9,'Studio B',24,'2025-03-03 07:30:00','2025-03-03 08:30:00',20),
(10,'Studio B',32,'2025-03-04 07:30:00','2025-03-04 08:30:00',20),
(11,'Studio A',9,'2025-03-01 19:00:00','2025-03-01 19:30:00',15),
(12,'Studio A',29,'2025-03-02 19:00:00','2025-03-02 19:30:00',15),
(13,'Studio A',44,'2025-03-03 19:00:00','2025-03-03 19:30:00',15),
(14,'Boxing Room',7,'2025-03-01 20:00:00','2025-03-01 21:00:00',15),
(15,'Boxing Room',21,'2025-03-02 20:00:00','2025-03-02 21:00:00',15),
(16,'Boxing Room',38,'2025-03-03 20:00:00','2025-03-03 21:00:00',15),
(17,'Studio A',10,'2025-03-04 18:00:00','2025-03-04 18:55:00',20),
(18,'Studio A',30,'2025-03-05 18:00:00','2025-03-05 18:55:00',20),
(19,'Studio A',47,'2025-03-06 18:00:00','2025-03-06 18:55:00',20),
(20,'Cardio Zone',12,'2025-03-01 06:30:00','2025-03-01 07:10:00',18),
(21,'Cardio Zone',22,'2025-03-02 06:30:00','2025-03-02 07:10:00',18),
(22,'Cardio Zone',37,'2025-03-03 06:30:00','2025-03-03 07:10:00',18),
(23,'Cardio Zone',43,'2025-03-04 06:30:00','2025-03-04 07:10:00',18),
(24,'Studio B',18,'2025-03-04 19:00:00','2025-03-04 19:50:00',22),
(25,'Studio B',34,'2025-03-05 19:00:00','2025-03-05 19:50:00',22),
(26,'Studio B',39,'2025-03-06 19:00:00','2025-03-06 19:50:00',22),
(27,'Studio A',13,'2025-03-07 17:00:00','2025-03-07 17:45:00',20),
(28,'Studio A',31,'2025-03-08 17:00:00','2025-03-08 17:45:00',20),
(29,'Studio A',35,'2025-03-09 17:00:00','2025-03-09 17:45:00',20),
(30,'Studio A',40,'2025-03-10 17:00:00','2025-03-10 17:45:00',20),
(31,'Studio B',4,'2025-03-07 07:30:00','2025-03-07 08:30:00',20),
(32,'Studio B',16,'2025-03-08 07:30:00','2025-03-08 08:30:00',20),
(33,'Studio B',24,'2025-03-09 07:30:00','2025-03-09 08:30:00',20),
(34,'Studio B',32,'2025-03-10 07:30:00','2025-03-10 08:30:00',20),
(35,'Boxing Room',7,'2025-03-07 20:00:00','2025-03-07 21:00:00',15),
(36,'Boxing Room',21,'2025-03-08 20:00:00','2025-03-08 21:00:00',15),
(37,'Boxing Room',38,'2025-03-09 20:00:00','2025-03-09 21:00:00',15),
(38,'Cardio Zone',9,'2025-03-07 06:30:00','2025-03-07 07:10:00',18),
(39,'Cardio Zone',29,'2025-03-08 06:30:00','2025-03-08 07:10:00',18),
(40,'Cardio Zone',44,'2025-03-09 06:30:00','2025-03-09 07:10:00',18),
(41,'Weights Area',3,'2025-03-11 07:00:00','2025-03-11 08:00:00',20),
(42,'Weights Area',19,'2025-03-12 07:00:00','2025-03-12 08:00:00',20),
(43,'Weights Area',23,'2025-03-13 07:00:00','2025-03-13 08:00:00',20),
(44,'Studio A',6,'2025-03-11 18:00:00','2025-03-11 18:45:00',25),
(45,'Studio A',26,'2025-03-12 18:00:00','2025-03-12 18:45:00',25),
(46,'Studio A',34,'2025-03-13 18:00:00','2025-03-13 18:45:00',25),
(47,'Studio B',10,'2025-03-11 19:00:00','2025-03-11 19:55:00',20),
(48,'Studio B',30,'2025-03-12 19:00:00','2025-03-12 19:55:00',20),
(49,'Studio B',47,'2025-03-13 19:00:00','2025-03-13 19:55:00',20),
(50,'Cardio Zone',12,'2025-03-11 06:30:00','2025-03-11 07:10:00',18),
(51,'Cardio Zone',22,'2025-03-12 06:30:00','2025-03-12 07:10:00',18),
(52,'Cardio Zone',37,'2025-03-13 06:30:00','2025-03-13 07:10:00',18),
(53,'Studio A',13,'2025-03-14 17:00:00','2025-03-14 17:45:00',20),
(54,'Studio B',18,'2025-03-14 19:00:00','2025-03-14 19:50:00',22),
(55,'Weights Area',35,'2025-03-14 07:00:00','2025-03-14 08:00:00',20);

select * from classschedule;

show tables;


-- Advance SQL queries


-- #1 Revenue by Membership Type --
-- Using: Joins + Aggregation + Having --
-- Business use: Most revenue generated by which Membership -- 


SELECT mt.Name AS MembershipType,
       SUM(pay.Amount) AS TotalRevenue
FROM Payment pay
JOIN Member mem
  ON pay.MemberID = mem.MemberID
JOIN MembershipType mt
  ON mem.MembershipTypeID = mt.MembershipTypeID
WHERE pay.Payment_Type = 'Membership'
GROUP BY mt.Name
HAVING SUM(pay.Amount) > 0       
ORDER BY TotalRevenue DESC limit 5;

---------------------------------------------------

-- #2 Most Spending Customers --
-- Using: Window function (Rank) + Join + Aggregation --
-- Business Use: Showing High Value Customers -- 

SELECT MemberID,
       MemberName,
       TotalSpend,
	RANK() OVER (ORDER BY TotalSpend DESC) AS SpendRank
FROM (
    SELECT mem.MemberID,
           CONCAT(mem.First_Name, ' ', mem.LastN_ame) AS MemberName,
           SUM(pay.Amount) AS TotalSpend
    FROM Member mem
    JOIN Payment pay
      ON mem.MemberID = pay.MemberID
    GROUP BY mem.MemberID, MemberName
) AS top limit 5;

---------------------------------------------------------

-- #3 Workload of Trainer by Class Schedule -- 
-- Using: Rank + Joins + Aggregtion --
-- Business Use: To see which are the most vacant and occupied trainers --

SELECT st.StaffID,
       CONCAT(st.First_Name, ' ', st.Last_Name) AS TrainerName,
       COUNT(cs.ScheduleID) AS TotalClasses,
       RANK() OVER (ORDER BY COUNT(cs.ScheduleID) DESC) AS WorkloadRank
FROM Staff st
JOIN ClassSchedule cs
  ON st.StaffID = cs.TrainerID
WHERE st.Role = 'Trainer'
GROUP BY st.StaffID, TrainerName limit 5;

--------------------------------------------------------

-- #4 Members who are paying more than average membership amount -- 
-- Using: Subquery + Aggregation + Join --
-- Business Use: Find high value members -- 

SELECT DISTINCT mem.MemberID,
       CONCAT(mem.First_Name, ' ', mem.LastN_ame) AS MemberName,
       pay.Amount AS MembershipPayment
FROM Member mem
JOIN Payment pay
  ON mem.MemberID = pay.MemberID
WHERE pay.Payment_Type = 'Membership'
  AND pay.Amount > (
        SELECT AVG(Amount)
        FROM Payment
        WHERE Payment_Type = 'Membership'   
      ) limit 5 ;
      
--------------------------------------------------------

-- #5 Revenue (Monthly) by payment type --
-- Using: Groupby + aggregation --
-- Business Use: See trends of revenue over months by payment type -- 

SELECT DATE_FORMAT(Payment_Date, '%Y-%m') AS YearMonth,
       Payment_Type,
       SUM(Amount) AS TotalRevenue
FROM Payment
GROUP BY YearMonth, Payment_Type
ORDER BY YearMonth, Payment_Type;      

------------------------------------------------------

-- # 6 Segmentation (Membership Tenure) --
-- Using: Data functions + Case logics --
-- Business Use: Segmentation (Established/ New/ Loyal) --

SELECT mem.MemberID,
       CONCAT(mem.First_Name, ' ', mem.LastN_ame) AS MemberName,
       mem.Join_Date,
       CASE
           WHEN DATEDIFF(CURDATE(), mem.Join_Date) < 90
                THEN 'New (under 3 months)'
           WHEN DATEDIFF(CURDATE(), mem.Join_Date) BETWEEN 90 AND 180
                THEN 'Established (3–6 months)'
           ELSE 'Loyal (over 6 months)'
       END AS TenureBand
FROM Member mem
WHERE mem.Status = 'Active' limit 5;


------------------------------------------------------------------

-- #7 Less used membership types --
-- Using: Having + Aggregation + Left Join --
-- Business Use: Seeing plans with less members --

SELECT memt.MembershipTypeID,
       memt.Name AS MembershipType,
       COUNT(mem.MemberID) AS MemberCount
FROM MembershipType memt
LEFT JOIN Member mem
       ON memt.MembershipTypeID = mem.MembershipTypeID
GROUP BY memt.MembershipTypeID, memt.Name
HAVING COUNT(mem.MemberID) < 3  
ORDER BY MemberCount ASC limit 5;

----------------------------------------------------------

-- #8 Recent payment per member -- 
-- Using: Window fucntion (Row_number) + Join + Order by --
-- Business Use: To see member's most recent payment --

SELECT MemberID,
       MemberName,
       Payment_Date,
       Amount,
       Payment_Type,
       Payment_Method
FROM (
    SELECT mem.MemberID,
           CONCAT(mem.First_Name, ' ', mem.LastN_ame) AS MemberName,
           pay.Payment_Date,
           pay.Amount,
           pay.Payment_Type,
           pay.Payment_Method,
           ROW_NUMBER() OVER (
               PARTITION BY mem.MemberID
               ORDER BY pay.Payment_Date DESC, pay.Payment_ID DESC
           ) AS rown 
    FROM Member mem
    JOIN Payment pay
      ON mem.MemberID = pay.MemberID
) AS t
WHERE rown = 1 limit 5;

--------------------------------------------------------------------------
-- Optimisation and Performance --
-- Baselining Execution Plan  (Before Indexes) --

EXPLAIN
SELECT mt.Name AS MembershipType,
       SUM(pay.Amount) AS TotalRevenue
FROM Payment pay ignore index (idx_payment_member_date, idx_payment_type)JOIN Member mem
ON pay.MemberID = mem.MemberID
JOIN MembershipType mt
ON mem.MembershipTypeID = mt.MembershipTypeID
WHERE pay.Payment_Type = 'Membership'
GROUP BY mt.Name
ORDER BY TotalRevenue DESC;

EXPLAIN
SELECT st.StaffID,
CONCAT(st.First_Name, ' ', st.Last_Name) AS TrainerName,
COUNT(cs.ScheduleID) AS TotalClasses
FROM Staff st
JOIN ClassSchedule cs ignore index (idx_schedule_trainer_date)
  ON st.StaffID = cs.TrainerID
WHERE st.Role = 'Trainer'
GROUP BY st.StaffID, TrainerName;

--------------------------------------------------------------------------
-- Indexes for Optimisation --

-- Composite index on (MemberID, Payment_Date)--
-- This is used for the betterment of time-based analysis and the "customer who made the most recent payment" window-function query.--
-- This index assists MySQL rapidly map payments for a particular member and it optimises ORDER BY Payment_Date operations. -- 
CREATE INDEX idx_payment_member_date
    ON Payment (MemberID, Payment_Date);
   

-- Index on Payment Type --
-- This is uses many times in filters like WHERE Payment_Type ='Membership'. --
-- This index also minimises scanning of full table for revenue analysis by payment type. --

CREATE INDEX idx_payment_type
    ON Payment (Payment_Type);

-- Composite Indexing on (TrainerID, StartDateTime)--
-- Fastens trainer workload calculations and lookups scheduling --
-- Ordering classes or queries filtering by trainer and date benefit most. -- 

CREATE INDEX idx_schedule_trainer_date
    ON ClassSchedule (TrainerID, StartDateTime);


-- Composite Index on (ClassID, StartTimeDate) -- 
-- Optimisation of attendance at class level and utilisation queries, improving ORDER BY and GROUP BY operations on ClassSchedule -- 

CREATE INDEX idx_schedule_class_date
    ON ClassSchedule (ClassID, StartDateTime);
    
-- After Indexing --
EXPLAIN
SELECT mt.Name AS MembershipType,
       SUM(pay.Amount) AS TotalRevenue
FROM Payment pay JOIN Member mem
ON pay.MemberID = mem.MemberID
JOIN MembershipType mt
ON mem.MembershipTypeID = mt.MembershipTypeID
WHERE pay.Payment_Type = 'Membership'
GROUP BY mt.Name
ORDER BY TotalRevenue DESC;

EXPLAIN
SELECT st.StaffID,
CONCAT(st.First_Name, ' ', st.Last_Name) AS TrainerName,
COUNT(cs.ScheduleID) AS TotalClasses
FROM Staff st
JOIN ClassSchedule cs 
  ON st.StaffID = cs.TrainerID
WHERE st.Role = 'Trainer'
GROUP BY st.StaffID, TrainerName;



SHOW INDEXES FROM Payment;
SHOW INDEXES FROM ClassSchedule;	


--------------------------------------------------------------------------------

-- 7. Security and Testing -- 
-- User roles and permission -- 
-- #1. Creating Read-only report user --
-- Purpose: Letting analysts to see data without altering it --

CREATE USER 'reportuser'@'localhost' IDENTIFIED BY 'Report123!';
GRANT SELECT ON reshapeyou.* TO 'reportuser'@'localhost';

-- For reception team, created` a staff user --
-- Purpose: They should only be allowed to add payment without deleting or altering tables -- 

CREATE USER 'receptionuser'@'localhost' IDENTIFIED BY 'Reception123!';
GRANT SELECT, INSERT ON reshapeyou.Payment TO 'receptionuser'@'localhost';
GRANT SELECT ON reshapeyou.Member TO 'receptionuser'@'localhost';

-- Admin role for system maintainance --
-- Purpose: To access all the data in case of debugging or in general --

CREATE USER 'adminuser'@'localhost' IDENTIFIED BY 'Admin123!';
GRANT ALL PRIVILEGES ON reshapeyou.* TO 'adminuser'@'localhost';

flush privileges;

GRANT SELECT, INSERT
ON reshapeyou.Payment
TO 'receptionuser'@'localhost';

GRANT SELECT
ON reshapeyou.Member
TO 'receptionuser'@'localhost';

FLUSH PRIVILEGES;

show privileges;


-- Sensitive Data Protection --
-- Masking sensitive information to prevent identity theft -- 

CREATE VIEW view_member_public AS
SELECT  MemberID, First_Name, LastN_ame,
    CONCAT(LEFT(Email, 3), '***@***') AS MaskedEmail,    
    CONCAT('******', RIGHT(Phone, 4)) AS MaskedPhone,   
    MembershipTypeID,
    Join_Date,
    Status
FROM Member;

GRANT SELECT ON reshapeyou.view_member_public TO 'reportuser'@'localhost';

	
-- Testing Mask --
SELECT * FROM view_member_public limit 5;


-- Testing and Security --

-- Check permissions --
SHOW GRANTS FOR 'reportuser'@'localhost';
SHOW GRANTS FOR 'receptionuser'@'localhost';
SHOW GRANTS FOR 'adminuser'@'localhost';







