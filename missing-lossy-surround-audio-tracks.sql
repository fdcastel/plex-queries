/* Any movie with lossless surround ('truehd' or 'dca') audio track 
   without a corresponding lossy surround ('aac', 'ac3' or 'eac3') audio track. */
WITH
  TAudioStreams AS (
    SELECT
      media_item_id,
      "index" AS position,
      codec,
      channels,
      bitrate,
      language
    FROM
      media_streams
    WHERE
      stream_type_id = 2 /* Audio */
  ),
  TResult AS (
    SELECT
      metadata_items.title,
      media_items.*,
      secondary_audio_streams.*,
      ROW_NUMBER() OVER (PARTITION BY media_items.id ORDER BY secondary_audio_streams.position) secondary_index
    FROM
      media_items
      JOIN metadata_items
        ON metadata_items.id = media_items.metadata_item_id AND
           metadata_items.metadata_type = 1 /* Movie */
      LEFT JOIN TAudioStreams AS secondary_audio_streams
             ON secondary_audio_streams.media_item_id = media_items.id AND
                secondary_audio_streams.position > 1 AND /* Not the main audio track */
                secondary_audio_streams.channels > 2 AND /* Not stereo, commentaries */
                secondary_audio_streams.codec NOT IN ('truehd', 'dca') /* Not lossless surround */
    WHERE
      media_items.audio_codec IN ('truehd', 'dca')
  )
SELECT
  title,
  video_codec,
  audio_codec,
  audio_channels,
  codec,
  channels,
  bitrate,
  language
FROM
  TResult
WHERE 
  secondary_index = 1 AND
  (codec IS NULL OR codec NOT IN ('aac', 'ac3', 'eac3'))
ORDER BY
  title
