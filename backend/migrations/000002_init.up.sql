CREATE TABLE users (
    id UUID PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    role TEXT DEFAULT 'user',
    quota_used BIGINT DEFAULT 0,
    quota_limit BIGINT DEFAULT 10485760 -- 10 MB default
);

CREATE TABLE files (
    id UUID PRIMARY KEY,
    name TEXT NOT NULL,
    size BIGINT NOT NULL,
    hash TEXT NOT NULL,
    mime TEXT NOT NULL,
    owner_id UUID REFERENCES users(id),
    uploaded_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE file_refs (
    file_id UUID REFERENCES files(id),
    user_id UUID REFERENCES users(id),
    ref_count INT DEFAULT 1,
    PRIMARY KEY(file_id, user_id)
);

CREATE TABLE sharing (
    id UUID PRIMARY KEY,
    file_id UUID REFERENCES files(id),
    user_id UUID REFERENCES users(id),
    public_link TEXT,
    permission TEXT DEFAULT 'read'
);

CREATE TABLE downloads (
    file_id UUID REFERENCES files(id),
    count BIGINT DEFAULT 0,
    PRIMARY KEY(file_id)
);

-- Optional folders
CREATE TABLE folders (
    id UUID PRIMARY KEY,
    name TEXT NOT NULL,
    parent_id UUID REFERENCES folders(id),
    owner_id UUID REFERENCES users(id)
);
