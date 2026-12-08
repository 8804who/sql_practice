WITH A AS (
    SELECT COUNT(*) as cnt, accepter_id
    FROM RequestAccepted
    GROUP BY accepter_id
), B AS (
    SELECT COUNT(*) as cnt, requester_id
    FROM RequestAccepted
    GROUP BY requester_id
), TOTAL AS (
    SELECT COALESCE(A.cnt,0)+COALESCE(B.cnt,0) as cnt, COALESCE(A.accepter_id, B.requester_id) as id
    FROM A
    FULL JOIN B ON A.accepter_id = B.requester_id
)
SELECT id, cnt as num
FROM TOTAL
WHERE cnt = (SELECT MAX(cnt) FROM TOTAL)