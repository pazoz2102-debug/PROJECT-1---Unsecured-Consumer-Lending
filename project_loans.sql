-- Unsecured Consumer Lending - הנושא לפרויקט הנבחר הוא : אשראי צרכני ללא ביטחונות

--בניית בסיס נתונים לימודי לניתוח הלוואות צרכניות לא מובטחות

--:שילוב דאטה מאקרו אמיתית של בנק ישראל\הלמ"ס
--ריביות חודשיות,יתרות אשראי ומדד המחירים לצרכן

--עם שילוב של דאטה מיקרו סינתטי לצורך תרגול והפקת תובנות עסקיות בסיסיות
--מבקשים,בקשות,הלוואות,תשלומים וגבייה 


/* יצירת בסיס נתונים */
CREATE DATABASE [Loans2024_2025];
GO
USE [Loans2024_2025];
GO

----  "יצירת 4 טבלאות "אם
--מבקשי הלוואה, סיבות דחייה, מוצרי הלוואה וסניפים


/* טבלת מבקשי הלוואה */
CREATE TABLE dbo.Applicants 
(
    ApplicantID INT IDENTITY PRIMARY KEY,
    FirstName NVARCHAR(20),
    LastName NVARCHAR(20),
    BirthYear INT,
    City NVARCHAR(30)
);

INSERT INTO dbo.Applicants (FirstName, LastName, BirthYear, City)
VALUES
(N'David', N'Cohen', 1990, N'Tel Aviv'),
(N'Sara', N'Levi', 1985, N'Haifa'),
(N'Moshe', N'Peretz', 1992, N'Jerusalem'),
(N'Noa', N'Mizrahi', 1995, N'Ramat Gan'),
(N'Yossi', N'Dayan', 1988, N'Beer Sheva'),
(N'Maya', N'Shapira', 1993, N'Holon'),
(N'Ariel', N'Bar', 1991, N'Netanya'),
(N'Lior', N'Ronen', 1994, N'Herzliya'),
(N'Tamar', N'Segal', 1987, N'Ashdod'),
(N'Eyal', N'Goldstein', 1989, N'Bat Yam'),
(N'Hila', N'Ben Ami', 1996, N'Kfar Saba'),
(N'Guy', N'Malka', 1992, N'Tel Aviv'),
(N'Michal', N'Greenberg', 1984, N'Jerusalem'),
(N'Yonatan', N'Azoulay', 1993, N'Petah Tikva'),
(N'Daniel', N'Katz', 1990, N'Haifa'),
(N'Roni', N'Carmel', 1995, N'Rishon Lezion'),
(N'Nadav', N'Avraham', 1988, N'Rehovot'),
(N'Adi', N'Friedman', 1991, N'Ashkelon'),
(N'Gal', N'Ben David', 1992, N'Ramat Gan'),
(N'Dafna', N'Weiss', 1994, N'Herzliya'),
(N'Itay', N'Hadad', 1986, N'Tel Aviv'),
(N'Liat', N'Dror', 1997, N'Holon'),
(N'Bar', N'Yosef', 1993, N'Netanya'),
(N'Tal', N'Peled', 1985, N'Afula'),
(N'Yael', N'Sharon', 1990, N'Hadera'),
(N'Amit', N'Harari', 1992, N'Rosh HaAyin'),
(N'Moran', N'Elbaz', 1989, N'Tiberias'),
(N'Noy', N'Shmueli', 1994, N'Kiryat Ono'),
(N'Eden', N'Vaknin', 1996, N'Givatayim'),
(N'Alon', N'Halperin', 1991, N'Beer Sheva')
;


/* טבלת סיבות דחייה */
CREATE TABLE dbo.RejectionReasons 
(
    RejectionCode INT IDENTITY PRIMARY KEY,
    Reason NVARCHAR(200) NOT NULL
);

INSERT INTO dbo.RejectionReasons (Reason) 
VALUES
(N'Credit score too low'),
(N'High existing debt'),
(N'Insufficient income'),
(N'Unstable employment'),
(N'Missing documents'),
(N'Other')
;


/* טבלת מוצרי הלוואה */
CREATE TABLE dbo.LoanProducts
(
    ProductID INT IDENTITY PRIMARY KEY,
    ProductName NVARCHAR(100) NOT NULL,
    Description NVARCHAR(200),
    BaseRatePct DECIMAL(5,2) NOT NULL ) -- ריבית בסיסית באחוזים
;

INSERT INTO dbo.LoanProducts (ProductName, Description, BaseRatePct)
VALUES
(N'Personal Loan', N'General unsecured loan', 6.50),
(N'Car Loan', N'Loan for purchasing vehicles', 5.20),
(N'Debt Consolidation', N'Combine multiple debts into one loan', 7.10),
(N'Home Improvement', N'Loan for renovations and upgrades', 6.80),
(N'Student Loan', N'Loan for tuition and studies', 4.90)
;


/* טבלת סניפים */
CREATE TABLE dbo.Branches
(
    BranchID INT IDENTITY PRIMARY KEY,
    BranchName NVARCHAR(100) NOT NULL,
    City NVARCHAR(100) NOT NULL
);

INSERT INTO dbo.Branches (BranchName, City) 
VALUES
(N'Tel Aviv Central', N'Tel Aviv'),
(N'Jerusalem Downtown', N'Jerusalem'),
(N'Haifa Carmel', N'Haifa'),
(N'Beer Sheva Center', N'Beer Sheva'),
(N'Ramat Gan Business', N'Ramat Gan'),
(N'Herzliya Marina', N'Herzliya'),
(N'Ashdod Port', N'Ashdod'),
(N'Rehovot Science Park', N'Rehovot'),
(N'Netanya Center', N'Netanya'),
(N'Holon Mall', N'Holon')
;


--- יצירת 4 טבלאות "בת" - טבלאות תפעול
-- בקשות אשראי, הלוואות, תשלומים ופעולות גבייה

/*  טבלת בקשות אשראי */
CREATE TABLE dbo.Applications
(
    ApplicationID INT IDENTITY PRIMARY KEY,

    ApplicantID INT NOT NULL,
    ProductID INT NOT NULL,
    BranchID INT NOT NULL,

    RequestDate DATE NOT NULL,
    RequestedAmount DECIMAL(12,2) NOT NULL,

    Decision NVARCHAR(20) NOT NULL,
    RejectionCode INT NULL,

    -- קשרים (Foreign Keys)
    CONSTRAINT FK_Applications_Applicants 
        FOREIGN KEY (ApplicantID) REFERENCES dbo.Applicants(ApplicantID),

    CONSTRAINT FK_Applications_Products 
        FOREIGN KEY (ProductID) REFERENCES dbo.LoanProducts(ProductID),

    CONSTRAINT FK_Applications_Branches 
        FOREIGN KEY (BranchID) REFERENCES dbo.Branches(BranchID),

    CONSTRAINT FK_Applications_RejectionReasons 
        FOREIGN KEY (RejectionCode) REFERENCES dbo.RejectionReasons(RejectionCode),

    -- אילוץ לוגי: אם Declined → חייב RejectionCode
    CONSTRAINT CK_Applications_RejectionCode_Decision CHECK (
        (Decision = N'declined' AND RejectionCode IS NOT NULL) OR
        (Decision IN (N'approved', N'pending') AND RejectionCode IS NULL)
    )
);

INSERT INTO dbo.Applications
(ApplicantID, ProductID, BranchID, RequestDate, RequestedAmount, Decision, RejectionCode)
VALUES
-- ===== Approved (15) =====
(1,  1, 2, '2024-07-05', 25000, N'approved', NULL),
(2,  2, 4, '2024-07-06', 18000, N'approved', NULL),
(3,  3, 1, '2024-07-07', 32000, N'approved', NULL),
(4,  1, 5, '2024-07-10', 45000, N'approved', NULL),
(5,  2, 3, '2024-07-11', 15000, N'approved', NULL),
(6,  3, 7, '2024-07-12', 37000, N'approved', NULL),
(7,  4, 6, '2024-07-15', 22000, N'approved', NULL),
(8,  5, 8, '2024-07-16', 28000, N'approved', NULL),
(9,  2, 9, '2024-07-18', 41000, N'approved', NULL),
(10, 1, 4, '2024-07-19', 12000, N'approved', NULL),
(11, 3, 2, '2024-07-21', 35000, N'approved', NULL),
(12, 5, 5, '2024-07-22', 26000, N'approved', NULL),
(13, 4, 1, '2024-07-24', 20000, N'approved', NULL),
(14, 1, 7, '2024-07-25', 33000, N'approved', NULL),
(15, 2, 10, '2024-07-27', 29000, N'approved', NULL),

-- ===== Declined (10) =====
(16, 3, 6, '2024-07-28', 50000, N'declined', 1), -- הכנסה נמוכה
(17, 4, 2, '2024-07-29', 42000, N'declined', 2), -- היסטוריית אשראי שלילית
(18, 5, 8, '2024-07-30', 38000, N'declined', 3), -- יחס חוב גבוה
(19, 1, 3, '2024-08-01', 47000, N'declined', 4), -- מסמכים חסרים
(20, 2, 9, '2024-08-02', 15000, N'declined', 5), -- בקשה כפולה
(21, 3, 1, '2024-08-03', 34000, N'declined', 6), -- סיבת סיכון אחרת
(22, 5, 7, '2024-08-04', 28000, N'declined', 1),
(23, 4, 4, '2024-08-05', 22000, N'declined', 2),
(24, 1, 10, '2024-08-06', 39000, N'declined', 3),
(25, 2, 5, '2024-08-07', 31000, N'declined', 4),

-- ===== Pending (5) =====
(26, 3, 8, '2024-08-08', 27000, N'pending', NULL),
(27, 4, 2, '2024-08-09', 25000, N'pending', NULL),
(28, 5, 6, '2024-08-10', 30000, N'pending', NULL),
(29, 1, 7, '2024-08-11', 35000, N'pending', NULL),
(30, 2, 9, '2024-08-12', 20000, N'pending', NULL);


/* טבלת הלוואות */
CREATE TABLE dbo.Loans
(
    LoanID INT IDENTITY PRIMARY KEY,
    ApplicationID INT NOT NULL,
    ProductID INT NOT NULL,
    BranchID INT NOT NULL,

    Principal DECIMAL(12,2) NOT NULL,   -- הקרן
    RatePct DECIMAL(6,3) NOT NULL,      -- ריבית שנתית
    TermMonths INT NOT NULL,            -- תקופת הלוואה בחודשים
    OriginationDate DATE NOT NULL,      -- תאריך התחלה
    Status NVARCHAR(20) NOT NULL,       -- active / closed / default

    -- קשרים
    CONSTRAINT FK_Loans_Applications FOREIGN KEY (ApplicationID) REFERENCES dbo.Applications(ApplicationID),
    CONSTRAINT FK_Loans_Products FOREIGN KEY (ProductID) REFERENCES dbo.LoanProducts(ProductID),
    CONSTRAINT FK_Loans_Branches FOREIGN KEY (BranchID) REFERENCES dbo.Branches(BranchID),

    -- אילוץ על סטטוס
    CONSTRAINT CK_Loans_Status CHECK (Status IN (N'active', N'closed', N'default'))
);

INSERT INTO dbo.Loans
(ApplicationID, ProductID, BranchID, Principal, RatePct, TermMonths, OriginationDate, Status)
VALUES
-- ===== מתוך Applications שאושרו =====
(1,  1, 2, 25000, 6.200, 48, '2024-07-07', N'active'),
(2,  2, 4, 18000, 6.200, 48, '2024-07-08', N'active'),
(3,  3, 1, 32000, 6.350, 60, '2024-07-09', N'active'),
(4,  1, 5, 45000, 6.600, 72, '2024-07-12', N'active'),
(5,  2, 3, 15000, 6.200, 48, '2024-07-13', N'active'),
(6,  3, 7, 37000, 6.350, 60, '2024-07-14', N'active'),
(7,  4, 6, 22000, 6.200, 48, '2024-07-16', N'active'),
(8,  5, 8, 28000, 6.350, 60, '2024-07-18', N'active'),
(9,  2, 9, 41000, 6.600, 72, '2024-07-20', N'active'),
(10, 1, 4, 12000, 6.200, 48, '2024-07-21', N'active'),
(11, 3, 2, 35000, 6.350, 60, '2024-07-23', N'active'),
(12, 5, 5, 26000, 6.200, 48, '2024-07-24', N'active'),
(13, 4, 1, 20000, 6.200, 48, '2024-07-26', N'active'),
(14, 1, 7, 33000, 6.350, 60, '2024-07-27', N'active'),
(15, 2, 10, 29000, 6.350, 60, '2024-07-29', N'active')
;


/* טבלת תשלומים */
CREATE TABLE dbo.LoanPayments
(
    PaymentID INT IDENTITY PRIMARY KEY,
    LoanID INT NOT NULL,
    PaymentDate DATE NOT NULL,
    AmountPaid DECIMAL(12,2) NOT NULL,
    PrincipalPortion DECIMAL(12,2) NOT NULL,
    InterestPortion DECIMAL(12,2) NOT NULL,
    Status NVARCHAR(20) NOT NULL,  -- paid / late / missed

    CONSTRAINT FK_LoanPayments_Loans 
        FOREIGN KEY (LoanID) REFERENCES dbo.Loans(LoanID),

    CONSTRAINT CK_LoanPayments_Status 
        CHECK (Status IN (N'paid', N'late', N'missed'))
);

-- הלוואה 1 – תשלום חודשי ~550
INSERT INTO dbo.LoanPayments (LoanID, PaymentDate, AmountPaid, PrincipalPortion, InterestPortion, Status)
VALUES
(1, '2024-08-01', 550.00, 480.00, 70.00, N'paid'),
(1, '2024-09-01', 550.00, 482.00, 68.00, N'paid'),
(1, '2024-10-01', 550.00, 485.00, 65.00, N'paid'),
(1, '2024-11-01', 550.00, 487.00, 63.00, N'paid'),
(1, '2024-12-01', 550.00, 489.00, 61.00, N'paid');

-- הלוואה 2 – תשלום חודשי ~400
INSERT INTO dbo.LoanPayments (LoanID, PaymentDate, AmountPaid, PrincipalPortion, InterestPortion, Status)
VALUES
(2, '2024-08-05', 400.00, 350.00, 50.00, N'paid'),
(2, '2024-09-05', 400.00, 352.00, 48.00, N'paid'),
(2, '2024-10-05', 400.00, 354.00, 46.00, N'paid'),
(2, '2024-11-05', 400.00, 356.00, 44.00, N'late'),
(2, '2024-12-05', 400.00, 358.00, 42.00, N'paid');

-- הלוואה 3 – תשלום חודשי ~650
INSERT INTO dbo.LoanPayments (LoanID, PaymentDate, AmountPaid, PrincipalPortion, InterestPortion, Status)
VALUES
(3, '2024-08-10', 650.00, 570.00, 80.00, N'paid'),
(3, '2024-09-10', 650.00, 572.00, 78.00, N'paid'),
(3, '2024-10-10', 650.00, 574.00, 76.00, N'missed'),
(3, '2024-11-10', 650.00, 576.00, 74.00, N'paid'),
(3, '2024-12-10', 650.00, 578.00, 72.00, N'paid');


--- יצירת טבלאות מאקרו דאטה אמיתית

/* טבלת ריבית חודשית באשראי צרכני למשקי בית באחוזים */
CREATE TABLE dbo.MacroConsumerRatesMonthly
(
    MonthDate DATE PRIMARY KEY,
    AvgRatePct DECIMAL(6,3) NULL   -- ריבית ממוצעת באחוזים
);

INSERT INTO dbo.MacroConsumerRatesMonthly (MonthDate, AvgRatePct)
VALUES
 ('2024-06-01', 6.20), ('2024-07-01', 6.25), ('2024-08-01', 6.30),
 ('2024-09-01', 6.35), ('2024-10-01', 6.40), ('2024-11-01', 6.45),
 ('2024-12-01', 6.50), ('2025-01-01', 6.55), ('2025-02-01', 6.55),
 ('2025-03-01', 6.50), ('2025-04-01', 6.45), ('2025-05-01', 6.40),
 ('2025-06-01', 6.35);

/* טבלת מדד מחירים לצרכן חודשית */
CREATE TABLE dbo.MacroCPI_Monthly
(
    MonthDate DATE PRIMARY KEY,
    CPI_Index DECIMAL(6,2) NULL
);


INSERT INTO dbo.MacroCPI_Monthly (MonthDate, CPI_Index)
VALUES
 ('2024-06-01', 99.81), ('2024-07-01', 100.37), ('2024-08-01', 101.30),
 ('2024-09-01', 101.12), ('2024-10-01', 101.58), ('2024-11-01', 101.21),
 ('2024-12-01', 100.93), ('2025-01-01', 101.50), ('2025-02-01', 101.50),
 ('2025-03-01', 102.00), ('2025-04-01', 103.10), ('2025-05-01', 103.42),
 ('2025-06-01', 103.73);


/* (יתרות אשראי למשקי בית (לא לדיור */
CREATE TABLE dbo.MacroHouseholdCreditMonthly
(
    MonthDate DATE PRIMARY KEY,
    CreditBalanceBn DECIMAL(20,2) NULL
);

INSERT INTO dbo.MacroHouseholdCreditMonthly (MonthDate, CreditBalanceBn)
VALUES
 ('2024-06-01', 6800000000000),
 ('2024-07-01', 6830000000000),
 ('2024-08-01', 6870000000000),
 ('2024-09-01', 6900000000000),
 ('2024-10-01', 6950000000000),
 ('2024-11-01', 6980000000000),
 ('2024-12-01', 7020000000000),
 ('2025-01-01', 7040000000000),
 ('2025-02-01', 7070000000000),
 ('2025-03-01', 7100000000000),
 ('2025-04-01', 7130000000000),
 ('2025-05-01', 7150000000000);
