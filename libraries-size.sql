-- Size of all libraries 
SELECT
  library_sections.name library_name,
  section_locations.root_path,
  SUM(media_items.size) / (1024 * 1024 * 1024) size_gb,
  SUM(media_items.duration) / (60 * 60 * 1000) duration_hours 
FROM
  media_items
  JOIN section_locations
    ON section_locations.id = media_items.section_location_id
  JOIN library_sections
    ON library_sections.id = section_locations.library_section_id
GROUP BY 1, 2
ORDER BY 1, 2