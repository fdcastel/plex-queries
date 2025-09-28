-- All movies
SELECT
  metadata_items.title, 
  media_items.width, 
  media_items.height, 
  media_items.size / (1024 * 1024) size_mb,
  media_items.duration / (60 * 1000) duration_min, 
  media_items.bitrate / (1000 * 1024) bitrate_mbps, 
  media_items.container, 
  media_items.video_codec, 
  media_items.audio_codec, 
  media_items.audio_channels, 
  media_parts.file
FROM
  media_items
  JOIN metadata_items
    ON metadata_items.id = media_items.metadata_item_id AND
       metadata_items.metadata_type = 1 /* Movie */
  JOIN media_parts
    ON media_parts.media_item_id = media_items.id
ORDER BY
  media_items.bitrate DESC
