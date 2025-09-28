-- Returns all media needing (re)analysis.
WITH TMediaItems AS (
  SELECT
    metadata_items.title,
    media_items.*,
    MAX(media_analysis_version) OVER (PARTITION BY media_items.library_section_id) AS library_latest_analysis_version
  FROM
    media_items
    JOIN metadata_items
      ON metadata_items.id = media_items.metadata_item_id
  WHERE
    media_items.library_section_id IS NOT NULL /* Plex may be keeping old media_items. */
)
SELECT *
FROM TMediaItems
WHERE media_analysis_version < library_latest_analysis_version
