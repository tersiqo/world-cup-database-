DROP DATABASE IF EXISTS number_guess;
CREATE DATABASE number_guess;
\c number_guess;

CREATE TABLE public.users (
    user_id SERIAL PRIMARY KEY,
    username character varying(22) NOT NULL UNIQUE
);

CREATE TABLE public.games (
    game_id SERIAL PRIMARY KEY,
    user_id integer NOT NULL REFERENCES public.users(user_id),
    guesses integer NOT NULL
);
