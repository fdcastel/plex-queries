/* Any movie with 
   - low bitrate
   - not in hevc; or
   - without Bluray source */
SELECT
  media_parts.file, 
  media_items.size / (1024 * 1024) size_mb,
  media_items.bitrate / (1000 * 1024) bitrate_mbps, 
  media_items.video_codec, 
  media_items.audio_codec, 
  media_items.audio_channels,
  
  media_items.bitrate / (1000 * 1024) < 2 is_low_bitrate,
  
  media_items.video_codec <> 'hevc' is_not_hevc,
  
  media_parts.file NOT LIKE '%blu-ray%' AND 
  media_parts.file NOT LIKE '%bluray%' AND 
  media_parts.file NOT LIKE '%brrip%' AND 
  media_parts.file NOT LIKE '%bd-rip%' AND 
  media_parts.file NOT LIKE '%bdrip%' is_not_bluray
FROM
  media_items
  JOIN metadata_items
    ON metadata_items.id = media_items.metadata_item_id AND
       metadata_items.metadata_type = 1 /* Movie */
  JOIN media_parts
    ON media_parts.media_item_id = media_items.id
WHERE
  is_low_bitrate OR
  is_not_hevc OR
  is_not_bluray
ORDER BY
  media_items.bitrate DESC
