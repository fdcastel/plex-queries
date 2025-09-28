-- Returns all duplicated media across all libraries.
WITH TMediaItems AS (
  SELECT
    metadata_items.title,
    media_items.*,
    COUNT(*) OVER (PARTITION BY media_items.metadata_item_id) AS media_item_count
  FROM
    media_items
    JOIN metadata_items
      ON metadata_items.id = media_items.metadata_item_id
  WHERE
    media_items.library_section_id IS NOT NULL /* Plex may be keeping old media_items. */
)
SELECT *
FROM TMediaItems
WHERE media_item_count > 1;
