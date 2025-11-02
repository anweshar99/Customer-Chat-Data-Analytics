use chat_team;

select * from customer_chat limit 5;

-- 1. No. of chats handled
SELECT COUNT(*) AS total_chats
FROM customer_chat;

-- 2. Total chats handled by each agent
SELECT Agent, COUNT(*) AS total_chats
FROM customer_chat
GROUP BY Agent
ORDER BY total_chats DESC;

-- 3. Average chat duration by agent
SELECT Agent,
TIME_FORMAT(SEC_TO_TIME(ROUND(AVG(TIME_TO_SEC(Chat_Duration)))), '%H:%i:%s') AS avg_chat_duration
FROM customer_chat
GROUP BY Agent
ORDER BY AVG(TIME_TO_SEC(Chat_Duration)) DESC;

-- 4. Number of chats per team
SELECT Team, COUNT(*) AS total_chats
FROM customer_chat
GROUP BY Team
ORDER BY total_chats DESC;

-- 5. Chats closed by agent vs. customer
SELECT Chat_Closed_By, COUNT(*) AS total_closed
FROM customer_chat
WHERE Chat_Closed_By IS NOT NULL
GROUP BY Chat_Closed_By;

-- 6. Average response time (agent vs. visitor)
SELECT 
    SEC_TO_TIME(AVG(TIME_TO_SEC(Response_Time_of_Agent))) AS avg_agent_response,
    SEC_TO_TIME(AVG(TIME_TO_SEC(Response_Time_of_Visitor))) AS avg_visitor_response
FROM customer_chat;

-- 7. Average customer rating by agent
SELECT Agent, ROUND(AVG(Customer_Rating),2) AS avg_rating
FROM customer_chat
WHERE Customer_Rating IS NOT NULL
GROUP BY Agent
ORDER BY avg_rating DESC;

-- 8. Chats by country (Geo)
SELECT Geo, COUNT(*) AS total_chats
FROM customer_chat
WHERE Geo IS NOT NULL
GROUP BY Geo
ORDER BY total_chats DESC;

-- 9. Average customer wait time by team
SELECT Team, SEC_TO_TIME(AVG(TIME_TO_SEC(Customer_Wait_Time))) AS avg_wait_time
FROM customer_chat
GROUP BY Team
ORDER BY avg_wait_time;

-- 10. Percentage of transferred chats
SELECT 
    CONCAT(ROUND(SUM(Transferred_Chat)/COUNT(*)*100,2), '%') AS transferred_chat_percentage
FROM customer_chat;

-- 11. Interactive vs. non-interactive chat ratio
SELECT 
    SUM(Interactive_Chat) AS interactive_chats,
    COUNT(*) - SUM(Interactive_Chat) AS non_interactive_chats,
    ROUND(SUM(Interactive_Chat)/COUNT(*)*100,2) AS interactive_percent
FROM customer_chat;

-- 12. Average chat duration by browser
SELECT Browser, SEC_TO_TIME(AVG(TIME_TO_SEC(Chat_Duration))) AS avg_duration
FROM customer_chat
GROUP BY Browser
ORDER BY avg_duration DESC;

-- 13. Average chat duration by operating system
SELECT Operating_System, SEC_TO_TIME(AVG(TIME_TO_SEC(Chat_Duration))) AS avg_duration
FROM customer_chat
GROUP BY Operating_System
ORDER BY avg_duration DESC;

-- 14. Chat Volume Trend by Hour of the Day
SELECT 
    HOUR(Transaction_Start_Time) AS chat_hour,
    COUNT(*) AS total_chats
FROM customer_chat
WHERE Transaction_Start_Time IS NOT NULL
GROUP BY chat_hour
ORDER BY chat_hour;

-- 15. Customer sentiment approximation (based on rating)
SELECT 
    CASE 
        WHEN Customer_Rating >= 4 THEN 'Positive'
        WHEN Customer_Rating = 3 THEN 'Neutral'
        WHEN Customer_Rating BETWEEN 1 AND 2 THEN 'Negative'
        ELSE 'Unrated'
    END AS sentiment_category,
    COUNT(*) AS total
FROM customer_chat
GROUP BY sentiment_category
ORDER BY total DESC;
















