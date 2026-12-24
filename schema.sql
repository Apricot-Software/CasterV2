CREATE TABLE IF NOT EXISTS usercred (
    username    TEXT PRIMARY KEY,
    password    TEXT NOT NULL,
    token       TEXT UNIQUE NOT NULL,
    email       TEXT UNIQUE NOT NULL,
    displayname TEXT,
    bio         TEXT,
    pfp         TEXT,
    isveri      TEXT,
    isadmin     TEXT,
    veriemail   TEXT
);

CREATE TABLE IF NOT EXISTS casterposts (
    messageid   TEXT PRIMARY KEY,
    username    TEXT,
    postcontent TEXT NOT NULL,
    timestamp   REAL NOT NULL,
    refpostid   TEXT,
    videoid     TEXT
);

CREATE TABLE IF NOT EXISTS casternoti (
    noticontent TEXT NOT NULL,
    link        TEXT NOT NULL,
    username    TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS emailtokens (
    token       TEXT PRIMARY KEY,
    email       TEXT NOT NULL
);