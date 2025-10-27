CREATE TABLE users
(
    id         SERIAL PRIMARY KEY,
    name       TEXT,
    email      TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE posts
(
    id         SERIAL PRIMARY KEY,
    user_id    INT REFERENCES users(id),
    text       TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE comments
(
    id         SERIAL PRIMARY KEY,
    post_id    INT REFERENCES posts (id),
    user_id    INT references users (id),
    text       TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE likes
(
    user_id INT REFERENCES users (id),
    post_id INT REFERENCES posts (id),
    PRIMARY KEY (user_id, post_id)
);