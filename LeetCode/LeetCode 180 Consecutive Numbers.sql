WITH TEMP AS (
    SELECT id, LAG(num, 1, 0) OVER (ORDER BY id) as prev, LEAD(num, 1, 0) OVER (ORDER BY id) as next, num
    FROM Logs
)
SELECT DISTINCT(num) as ConsecutiveNums
FROM TEMP
WHERE prev = num and num = next;
