-- MyTunes schema (SQL Server).
-- Run on an empty database, then run test_songs.sql.
-- Only needed on a fresh database - do NOT run on a database that already has these tables.

CREATE TABLE dbo.Playlist (
                              Id   INT IDENTITY(1,1) PRIMARY KEY,
                              Name VARCHAR(255) NOT NULL
);

CREATE TABLE dbo.Song (
                          Id         INT IDENTITY(1,1) PRIMARY KEY,
                          Title      VARCHAR(255) NOT NULL,
                          Artist     VARCHAR(255) NOT NULL,
                          Category   VARCHAR(100) NULL,
                          SongLength INT NOT NULL,
                          FilePath   VARCHAR(500) NULL
);

-- No ON DELETE CASCADE: the program deletes the link rows itself, in a transaction.
CREATE TABLE dbo.PlaylistSong (
                                  PlaylistId INT NOT NULL REFERENCES dbo.Playlist(Id),
                                  SongId     INT NOT NULL REFERENCES dbo.Song(Id),
                                  SongOrder  INT NOT NULL DEFAULT 0,
                                  PRIMARY KEY (PlaylistId, SongId)
);