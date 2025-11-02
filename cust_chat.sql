create database chat_team;
use chat_team;

CREATE TABLE customer_chat (
	Transaction_Start_DateO varchar(50),
    Transaction_Start_Date varchar(50),
    Transaction_Start_Time varchar(50),
    Agent VARCHAR(50),
    Chat_Duration TIME,
    Team VARCHAR(100),
    Session_Name VARCHAR(50),
    Chat_Closed_By VARCHAR(20),
    Interactive_Chat TEXT,
    Browser VARCHAR(50),
    Operating_System VARCHAR(50),
    Geo VARCHAR(50),
    Response_Time_of_Agent TIME,
    Response_Time_of_Visitor TIME,
    Transaction_End_DateO varchar(50),
    Transaction_End_Date varchar(50),
    Transaction_End_Time varchar(50),
    Customer_Rating TINYINT,
    Customer_Comments TEXT,
    Transferred_Chat TEXT,
    Customer_Wait_Time TIME,
    Conversation TEXT
);

select * from customer_chat limit 20;

ALTER TABLE customer_chat
DROP COLUMN Transaction_End_DateO;

alter table customer_chat
add column TransactionEnd_Date date;
update customer_chat
set TransactionEnd_Date = str_to_date(Transaction_End_Date, "%d-%m-%Y");

UPDATE customer_chat
SET Transaction_Start_Time = STR_TO_DATE(Transaction_Start_Time, '%H:%i');
ALTER TABLE customer_chat
MODIFY COLUMN Transaction_Start_Time TIME;

UPDATE customer_chat
SET Transaction_End_Time = STR_TO_DATE(Transaction_End_Time, '%H:%i');
ALTER TABLE customer_chat
MODIFY COLUMN Transaction_End_Time TIME;

UPDATE customer_chat
SET
    Transaction_Start_Date = NULLIF(Transaction_Start_Date, ''),
    Transaction_Start_Time = NULLIF(Transaction_Start_Time, ''),
    Agent = NULLIF(Agent, ''),
    Chat_Duration = NULLIF(Chat_Duration, ''),
    Team = NULLIF(Team, ''),
    Session_Name = NULLIF(Session_Name, ''),
    Chat_Closed_By = NULLIF(Chat_Closed_By, ''),
    Interactive_Chat = NULLIF(Interactive_Chat, ''),
    Browser = NULLIF(Browser, ''),
    Operating_System = NULLIF(Operating_System, ''),
    Geo = NULLIF(Geo, ''),
    Response_Time_of_Agent = NULLIF(Response_Time_of_Agent, ''),
    Response_Time_of_Visitor = NULLIF(Response_Time_of_Visitor, ''),
    Transaction_End_Date = NULLIF(Transaction_End_Date, ''),
    Transaction_End_Time = NULLIF(Transaction_End_Time, ''),
    Customer_Rating = NULLIF(Customer_Rating, ''),
    Customer_Comments = NULLIF(Customer_Comments, ''),
    Transferred_Chat = NULLIF(Transferred_Chat, ''),
    Customer_Wait_Time = NULLIF(Customer_Wait_Time, ''),
    Conversation = NULLIF(Conversation, '');

UPDATE customer_chat
SET Customer_Comments = NULLIF(Customer_Comments, ' ');

select * from customer_chat;

UPDATE customer_chat
SET Interactive_Chat = 
    CASE 
        WHEN LOWER(Interactive_Chat) IN ('true', 'yes', '1') THEN '1'
        WHEN LOWER(Interactive_Chat) IN ('false', 'no', '0') THEN '0'
        ELSE NULL
    END,
    Transferred_Chat =
    CASE 
        WHEN LOWER(Transferred_Chat) IN ('true', 'yes', '1') THEN '1'
        WHEN LOWER(Transferred_Chat) IN ('false', 'no', '0') THEN '0'
        ELSE NULL
    END;

ALTER TABLE customer_chat
MODIFY COLUMN Interactive_Chat BOOLEAN,
MODIFY COLUMN Transferred_Chat BOOLEAN;

ALTER TABLE customer_chat
DROP COLUMN Transaction_Start_Date,
DROP COLUMN Transaction_Start_Time;

ALTER TABLE customer_chat
MODIFY COLUMN TransactionStart_Date DATE FIRST;

ALTER TABLE customer_chat
MODIFY COLUMN TransactionEnd_Date DATE AFTER Transaction_End_Date;