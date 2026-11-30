--
-- PostgreSQL database dump
--

DROP DATABASE IF EXISTS universe;
CREATE DATABASE universe;
\c universe;

SET statement_timeout = 0;
SET lock_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SET check_function_bodies = false;
SET client_min_messages = warning;
SET row_security = off;

CREATE TABLE public.galaxy (
    galaxy_id SERIAL PRIMARY KEY,
    name character varying(30) NOT NULL UNIQUE,
    description text,
    galaxy_type character varying(30),
    distance_from_earth numeric(10,2),
    age_in_millions_of_years integer,
    is_spherical boolean NOT NULL
);

CREATE TABLE public.star (
    star_id SERIAL PRIMARY KEY,
    galaxy_id integer NOT NULL REFERENCES public.galaxy(galaxy_id),
    name character varying(30) NOT NULL UNIQUE,
    description text,
    spectral_type character varying(10),
    temperature_kelvin integer,
    has_planets boolean NOT NULL
);

CREATE TABLE public.planet (
    planet_id SERIAL PRIMARY KEY,
    star_id integer NOT NULL REFERENCES public.star(star_id),
    name character varying(30) NOT NULL UNIQUE,
    planet_type text,
    radius_km integer,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL
);

CREATE TABLE public.moon (
    moon_id SERIAL PRIMARY KEY,
    planet_id integer NOT NULL REFERENCES public.planet(planet_id),
    name character varying(30) NOT NULL UNIQUE,
    description text,
    radius_km integer,
    orbital_period_days numeric(8,2),
    is_spherical boolean NOT NULL
);

CREATE TABLE public.comet (
    comet_id SERIAL PRIMARY KEY,
    name character varying(30) NOT NULL UNIQUE,
    description text,
    orbital_period_years numeric(8,2),
    is_periodic boolean NOT NULL
);

INSERT INTO public.galaxy (name, description, galaxy_type, distance_from_earth, age_in_millions_of_years, is_spherical) VALUES
('Milky Way', 'Our home galaxy', 'Spiral', 0.00, 13600, false),
('Andromeda', 'Nearest major galaxy', 'Spiral', 2.54, 10000, false),
('Triangulum', 'Third largest in Local Group', 'Spiral', 2.73, 10000, false),
('Messier 87', 'Supergiant elliptical galaxy', 'Elliptical', 53.50, 13000, true),
('Whirlpool', 'Interacting grand-design spiral', 'Spiral', 23.00, 400, false),
('Sombrero', 'Unbarred spiral galaxy', 'Spiral', 29.35, 13000, false);

INSERT INTO public.star (galaxy_id, name, description, spectral_type, temperature_kelvin, has_planets) VALUES
(1, 'Sun', 'Yellow dwarf star', 'G2V', 5778, true),
(1, 'Proxima Centauri', 'Red dwarf nearest to Sun', 'M5.5Ve', 3042, true),
(1, 'Sirius', 'Brightest star in night sky', 'A1V', 9940, false),
(1, 'Betelgeuse', 'Red supergiant', 'M1-2', 3600, false),
(2, 'Alpheratz', 'Brightest star in Andromeda', 'B8IVpMnHg', 13800, false),
(2, 'Mirach', 'Red giant in Andromeda', 'M0III', 3800, false);

INSERT INTO public.planet (star_id, name, planet_type, radius_km, has_life, is_spherical) VALUES
(1, 'Mercury', 'Terrestrial', 2440, false, true),
(1, 'Venus', 'Terrestrial', 6052, false, true),
(1, 'Earth', 'Terrestrial', 6371, true, true),
(1, 'Mars', 'Terrestrial', 3390, false, true),
(1, 'Jupiter', 'Gas giant', 69911, false, true),
(1, 'Saturn', 'Gas giant', 58232, false, true),
(1, 'Uranus', 'Ice giant', 25362, false, true),
(1, 'Neptune', 'Ice giant', 24622, false, true),
(2, 'Proxima b', 'Terrestrial exoplanet', 7100, false, true),
(2, 'Proxima c', 'Super-Earth exoplanet', 15000, false, true),
(2, 'Proxima d', 'Sub-Earth exoplanet', 3300, false, true),
(1, 'Pluto', 'Dwarf planet', 1188, false, true);

INSERT INTO public.moon (planet_id, name, description, radius_km, orbital_period_days, is_spherical) VALUES
(3, 'Moon', 'Earth only natural satellite', 1737, 27.32, true),
(4, 'Phobos', 'Innermost moon of Mars', 11, 0.32, false),
(4, 'Deimos', 'Outermost moon of Mars', 6, 1.26, false),
(5, 'Io', 'Most volcanically active body', 1821, 1.77, true),
(5, 'Europa', 'Subsurface water ocean', 1560, 3.55, true),
(5, 'Ganymede', 'Largest moon in Solar System', 2634, 7.15, true),
(5, 'Callisto', 'Heavily cratered moon', 2410, 16.69, true),
(5, 'Amalthea', 'Irregular inner moon', 83, 0.50, false),
(5, 'Himalia', 'Largest irregular Jupiter satellite', 85, 250.56, false),
(6, 'Titan', 'Only moon with dense atmosphere', 2574, 15.95, true),
(6, 'Rhea', 'Second-largest moon of Saturn', 763, 4.52, true),
(6, 'Iapetus', 'Two-tone coloration moon', 734, 79.32, true),
(6, 'Dione', 'Heavily cratered terrain', 561, 2.74, true),
(6, 'Tethys', 'Low density icy moon', 531, 1.89, true),
(6, 'Enceladus', 'Cryovolcanic plumes', 252, 1.37, true),
(6, 'Mimas', 'Looks like Death Star', 198, 0.94, true),
(7, 'Titania', 'Largest moon of Uranus', 788, 8.71, true),
(7, 'Oberon', 'Second-largest moon of Uranus', 761, 13.46, true),
(7, 'Umbriel', 'Darkest large moon of Uranus', 584, 4.14, true),
(7, 'Ariel', 'Brightest large moon of Uranus', 578, 2.52, true),
(8, 'Triton', 'Retrograde orbit moon', 1353, 5.88, true);

INSERT INTO public.comet (name, description, orbital_period_years, is_periodic) VALUES
('Halley', 'Famous short-period comet', 75.32, true),
('Encke', 'Comet with shortest known period', 3.30, true),
('Hale-Bopp', 'One of the most observed of the 20th century', 2533.00, true);
