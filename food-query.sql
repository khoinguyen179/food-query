-- Câu 1:

SELECT u.user_id, u.full_name, COUNT(*) AS total_likes
FROM like_res lr
JOIN user u ON lr.user_id = u.user_id
GROUP BY u.user_id, u.full_name
ORDER BY total_likes DESC
LIMIT 5;

-- câu 2:

SELECT r.res_id, r.res_name,
COUNT(*) AS total_likes
FROM like_res lr
JOIN restaurant r ON lr.res_id = r.res_id
GROUP BY r.res_id, r.res_name
ORDER BY total_likes DESC
LIMIT 2;

-- câu 3:

SELECT u.user_id, u.full_name, COUNT(*) AS total_orders
FROM `order` o
JOIN `user` u ON o.user_id = u.user_id
GROUP BY u.user_id, u.full_name
ORDER BY total_orders DESC
LIMIT 1;

-- câu 4:

SELECT u.user_id, u.full_name, u.email
FROM  user u
LEFT JOIN `order` o ON u.user_id = o.user_id
LEFT JOIN like_res lr ON u.user_id = lr.user_id
LEFT JOIN rate_res rr ON u.user_id = rr.user_id
WHERE o.user_id IS NULL AND lr.user_id IS NULL AND rr.user_id IS NULL;