# Plex Media SQL Queries

Collection of useful SQL queries for analyzing and managing a Plex Media Server database.

## Files

- **all-movies.sql**: Lists all movies with details such as title, resolution, size, duration, bitrate, codecs, audio channels, and file path.
- **duplicated-media.sql**: Finds all duplicated media items across all libraries.
- **libraries-size.sql**: Calculates the total size and duration of media in each library.
- **to-analyze.sql**: Identifies media items that need (re)analysis based on analysis version.
- **to-improve.sql**: Flags movies with low bitrate, not encoded in HEVC, or not from a Bluray source for potential quality improvement.

## Usage

Simply run the queries against a _copy_ of your Plex SQLite database. 

You can easily download a copy in **Plex / Settings / Manage / Troubleshooting** using the **Download Database** button.

More information: [Plex: Troubleshooting](https://support.plex.tv/articles/226836308-help/)

---

*These scripts are for informational and maintenance purposes only. Use at your own risk.*
