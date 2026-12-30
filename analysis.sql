-- NSPPD digital engagement, December 9, 2026. Run on ministry_analytics.sqlite.
SELECT COUNT(*) AS total_records, SUM(views) AS cumulative_video_views,
       SUM(CASE WHEN review_status <> 'included' THEN 1 ELSE 0 END) AS flagged_records
FROM uploads;

SELECT COUNT(*) AS eligible_uploads, SUM(views) AS cumulative_video_views,
       SUM(likes) AS total_likes, ROUND(AVG(views), 0) AS average_views_per_upload,
       ROUND(100.0 * SUM(likes) / NULLIF(SUM(views), 0), 2) AS likes_per_100_views
FROM eligible_uploads;

SELECT programme, COUNT(*) AS upload_count, SUM(views) AS cumulative_views,
       CAST(ROUND(AVG(views), 0) AS INTEGER) AS average_views_per_upload,
       ROUND(100.0 * SUM(likes) / NULLIF(SUM(views), 0), 2) AS likes_per_100_views
FROM eligible_uploads
GROUP BY programme
ORDER BY average_views_per_upload DESC, programme;
