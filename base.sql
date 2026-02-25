CREATE TABLE "ROLE"(
    "id" SERIAL PRIMARY KEY,
    "role_name" VARCHAR(255)
);

CREATE TABLE "USER"(
    "id" SERIAL PRIMARY KEY,
    "role_id" INT,
    "name" VARCHAR(255),
    "email" VARCHAR(255),
    "password" VARCHAR(255),

    CONSTRAINT fk_role
        FOREIGN KEY ("role_id")
        REFERENCES "ROLE"("id")
);

CREATE TABLE "LOGIN"(
    "id" SERIAL PRIMARY KEY,
    "user_id" INT,

    CONSTRAINT fk_user
        FOREIGN KEY ("user_id")
        REFERENCES "USER"("id")
);