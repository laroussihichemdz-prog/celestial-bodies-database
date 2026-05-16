--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

ALTER TABLE IF EXISTS ONLY public.star DROP CONSTRAINT IF EXISTS star_galaxy_id_fkey;
ALTER TABLE IF EXISTS ONLY public.satellite DROP CONSTRAINT IF EXISTS satellite_planet_id_fkey;
ALTER TABLE IF EXISTS ONLY public.planet DROP CONSTRAINT IF EXISTS planet_star_id_fkey;
ALTER TABLE IF EXISTS ONLY public.moon DROP CONSTRAINT IF EXISTS moon_planet_id_fkey;
ALTER TABLE IF EXISTS ONLY public.star DROP CONSTRAINT IF EXISTS star_pkey;
ALTER TABLE IF EXISTS ONLY public.star DROP CONSTRAINT IF EXISTS star_name_key;
ALTER TABLE IF EXISTS ONLY public.satellite DROP CONSTRAINT IF EXISTS satellite_pkey;
ALTER TABLE IF EXISTS ONLY public.satellite DROP CONSTRAINT IF EXISTS satellite_name_key;
ALTER TABLE IF EXISTS ONLY public.planet DROP CONSTRAINT IF EXISTS planet_pkey;
ALTER TABLE IF EXISTS ONLY public.planet DROP CONSTRAINT IF EXISTS planet_name_key;
ALTER TABLE IF EXISTS ONLY public.moon DROP CONSTRAINT IF EXISTS moon_pkey;
ALTER TABLE IF EXISTS ONLY public.moon DROP CONSTRAINT IF EXISTS moon_name_key;
ALTER TABLE IF EXISTS ONLY public.galaxy DROP CONSTRAINT IF EXISTS galaxy_pkey;
ALTER TABLE IF EXISTS ONLY public.galaxy DROP CONSTRAINT IF EXISTS galaxy_name_key;
ALTER TABLE IF EXISTS public.star ALTER COLUMN star_id DROP DEFAULT;
ALTER TABLE IF EXISTS public.satellite ALTER COLUMN satellite_id DROP DEFAULT;
ALTER TABLE IF EXISTS public.planet ALTER COLUMN planet_id DROP DEFAULT;
ALTER TABLE IF EXISTS public.moon ALTER COLUMN moon_id DROP DEFAULT;
ALTER TABLE IF EXISTS public.galaxy ALTER COLUMN galaxy_id DROP DEFAULT;
DROP SEQUENCE IF EXISTS public.star_star_id_seq;
DROP TABLE IF EXISTS public.star;
DROP SEQUENCE IF EXISTS public.satellite_satellite_id_seq;
DROP TABLE IF EXISTS public.satellite;
DROP SEQUENCE IF EXISTS public.planet_planet_id_seq;
DROP TABLE IF EXISTS public.planet;
DROP SEQUENCE IF EXISTS public.moon_moon_id_seq;
DROP TABLE IF EXISTS public.moon;
DROP SEQUENCE IF EXISTS public.galaxy_galaxy_id_seq;
DROP TABLE IF EXISTS public.galaxy;
SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying NOT NULL,
    description text,
    age_in_millions_of_years numeric,
    distance_from_earth integer,
    planet_types character varying,
    number_of_stars bigint,
    galaxy_type character varying
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying NOT NULL,
    description text,
    age_in_millions_of_years numeric,
    distance_from_earth numeric,
    is_spherical boolean,
    planet_id integer,
    diameter_km integer,
    orbital_periode_days integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying NOT NULL,
    description text,
    has_life boolean,
    is_spherical boolean,
    age_in_millions_of_years numeric,
    distance_from_earth integer,
    star_id integer,
    planet_type character varying,
    orbital_period_days integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: satellite; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.satellite (
    satellite_id integer NOT NULL,
    name character varying NOT NULL,
    description text,
    orbital_periode_minutes integer,
    launch_year integer,
    altitude_km numeric,
    planet_id integer
);


ALTER TABLE public.satellite OWNER TO freecodecamp;

--
-- Name: satellite_satellite_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.satellite_satellite_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.satellite_satellite_id_seq OWNER TO freecodecamp;

--
-- Name: satellite_satellite_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.satellite_satellite_id_seq OWNED BY public.satellite.satellite_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying NOT NULL,
    description text,
    age_in_millions_of_years integer,
    distance_from_earth numeric,
    galaxy_id integer,
    distance_light_years integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: satellite satellite_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.satellite ALTER COLUMN satellite_id SET DEFAULT nextval('public.satellite_satellite_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Voie Lactée', 'Notre galaxie spirale', 13600, 0, NULL, 200000000000, 'Spirale');
INSERT INTO public.galaxy VALUES (2, 'Andromède', 'Galaxie spirale la plus proche', 10000, 3, NULL, 1000000000000, 'Spirale');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Membre du Groupe Local', 12000, 3, NULL, 40000000000, 'Spirale');
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Galaxie spirale avec un large bulbe', 9000, 29, NULL, 100000000000, 'Spirale');
INSERT INTO public.galaxy VALUES (5, 'Tourbillon', 'Galaxie spirale bien dessinée', 8000, 23, NULL, 150000000000, 'Spirale');
INSERT INTO public.galaxy VALUES (6, 'Grand Nuage de Magellan', 'Galaxie naine irrégulière', 11000, 0, NULL, 30000000000, 'Irrégulière');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 'Notre compagne fidèle', 4500, 0.384, true, 1, 3474, 27);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Lune irrégulière de Mars', 4200, 0.000, false, 1, 22, 0);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Petite lune de Mars', 4200, 0.000, false, 1, 12, 1);
INSERT INTO public.moon VALUES (4, 'Europe', 'Océan sous la glace', 4600, 0.628, true, 2, 3120, 4);
INSERT INTO public.moon VALUES (5, 'Ganymède', 'La plus grosse lune de Jupiter', 4600, 0.628, true, 2, 5268, 7);
INSERT INTO public.moon VALUES (6, 'Callisto', 'Ancienne surface cratérisée', 4600, 0.628, true, 2, 4820, 17);
INSERT INTO public.moon VALUES (7, 'Io', 'Volcans actifs', 4600, 0.628, false, 2, 3643, 2);
INSERT INTO public.moon VALUES (8, 'Titan', 'Atmosphère épaisse', 4400, 1.277, true, 3, 5150, 16);
INSERT INTO public.moon VALUES (9, 'Encelade', 'Geysers d’eau', 4400, 1.277, true, 3, 504, 1);
INSERT INTO public.moon VALUES (10, 'Mimas', 'Étoile de la mort', 4400, 1.277, false, 3, 396, 1);
INSERT INTO public.moon VALUES (11, 'Triton', 'Orbite rétrograde', 4300, 4.300, true, 4, 2707, 6);
INSERT INTO public.moon VALUES (12, 'Charon', 'Compagne de Pluton', 4400, 4.975, true, 4, 1212, 6);
INSERT INTO public.moon VALUES (13, 'Nix', 'Petite lune de Pluton', 4400, 4.975, false, 4, 90, 25);
INSERT INTO public.moon VALUES (14, 'Hydra', 'Irregulière', 4400, 4.975, false, 4, 80, 38);
INSERT INTO public.moon VALUES (15, 'Kerberos', 'Entre Styx et Charon', 4400, 4.975, false, 4, 20, 32);
INSERT INTO public.moon VALUES (16, 'Styx', 'La plus petite', 4400, 4.975, false, 4, 16, 20);
INSERT INTO public.moon VALUES (17, 'Ariel', 'Lune d’Uranus', 4300, 2.900, true, 5, 1158, 2);
INSERT INTO public.moon VALUES (18, 'Umbriel', 'Sombre', 4300, 2.900, false, 5, 1169, 4);
INSERT INTO public.moon VALUES (19, 'Titania', 'La plus grande d’Uranus', 4300, 2.900, true, 5, 1578, 8);
INSERT INTO public.moon VALUES (20, 'Oberon', 'Second plus grand d’Uranus', 4300, 2.900, true, 5, 1523, 13);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Arcadia', 'Planète légendaire', true, true, 4800, 16, 1, 'Terrestre', 480);
INSERT INTO public.planet VALUES (2, 'Heavy Melder', 'Monde industriel', false, true, 6500, 220, 2, 'Mécanique', 620);
INSERT INTO public.planet VALUES (3, 'Illuminated', 'Planète-lumière où le temps s''arrête', false, true, 12000, 850, 3, 'Cristalline', 1120);
INSERT INTO public.planet VALUES (4, 'Mazone', 'Berceau de l''empire végétal', true, true, 3800, 45, 4, 'Jungle', 410);
INSERT INTO public.planet VALUES (5, 'Fantôme', 'Planète errante dans un brouillard spatial', false, true, 9900, 1020, 5, 'Fantomatique', 1400);
INSERT INTO public.planet VALUES (6, 'Gamilon', 'Ancien monde ennemi aujourd''hui disparu', false, true, 7700, 340, 6, 'Radioactive', 930);
INSERT INTO public.planet VALUES (7, 'Crépuscule', 'Monde en rotation synchrone, face gelée éternelle', false, true, 4500, 120, 1, 'Glaciaire', 350);
INSERT INTO public.planet VALUES (8, 'Vulcania', 'Forges à l''origine des boucliers de vaisseaux', false, true, 6100, 640, 2, 'Volcanique', 780);
INSERT INTO public.planet VALUES (9, 'Elysia', 'Monde sanctuaire, interdit aux humains', true, true, 5300, 75, 3, 'Terrestre', 540);
INSERT INTO public.planet VALUES (10, 'Prométhée', 'Où les anciens auraient laissé une flamme éternelle', false, true, 9800, 425, 4, 'Désertique', 1210);
INSERT INTO public.planet VALUES (11, 'Medon', 'Réplique parfaite de la Terre, mais vide', false, true, 3600, 0, 5, 'Terrestre', 365);
INSERT INTO public.planet VALUES (12, 'Néant', 'Planète fantôme en voie de désintégration', false, true, 8200, 1550, 6, 'Fragmentée', 2100);


--
-- Data for Name: satellite; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.satellite VALUES (1, 'Arcadia Alpha', 'Station orbitale', 92, 2055, 420, 1);
INSERT INTO public.satellite VALUES (2, 'Melder Prime', 'Satellite industriel', 110, 2100, 600, 2);
INSERT INTO public.satellite VALUES (3, 'Lumen', 'Satellite naturel cristallin', 1440, NULL, 1200, 3);
INSERT INTO public.satellite VALUES (4, 'Floris', 'Satellite vegetal', 980, NULL, 820, 4);
INSERT INTO public.satellite VALUES (5, 'Specter', 'Satellite furtif naturel', 1180, NULL, 1500, 5);
INSERT INTO public.satellite VALUES (6, 'Gamilon Prime', 'Relais de communication', 75, 1985, 360, 6);
INSERT INTO public.satellite VALUES (7, 'Dusk', 'Satellite givre', 1350, NULL, 450, 7);
INSERT INTO public.satellite VALUES (8, 'Forge', 'Plateforme industrielle', 120, 2150, 620, 8);
INSERT INTO public.satellite VALUES (9, 'Sanctum', 'Habitats orbitaux', 98, 2090, 400, 9);
INSERT INTO public.satellite VALUES (10, 'Torch', 'Generateur energetique', 88, 2085, 370, 10);
INSERT INTO public.satellite VALUES (11, 'Medon Alpha', 'Satellite jumeau naturel', 1440, NULL, 520, 11);
INSERT INTO public.satellite VALUES (12, 'Void', 'Spectre orbital', 1800, NULL, 2100, 12);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Soleil', 'Notre étoile, source de vie sur Terre', 4600, 0.000, 1, 0);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 'Étoile la plus proche du système solaire', 4800, 4.240, 1, 4);
INSERT INTO public.star VALUES (3, 'Bételgeuse', 'Supergéante rouge, proche de la fin de sa vie', 8500, 640.000, 2, 640);
INSERT INTO public.star VALUES (4, 'Sirius', 'Étoile la plus brillante du ciel nocturne', 2400, 8.600, 1, 9);
INSERT INTO public.star VALUES (5, 'Alpha Centauri A', 'Sœur jumelle du Soleil', 5500, 4.370, 1, 4);
INSERT INTO public.star VALUES (6, 'VY Canis Majoris', 'L''une des plus grandes étoiles connues', 8200, 3900.000, 3, 3900);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: satellite_satellite_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.satellite_satellite_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: satellite satellite_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.satellite
    ADD CONSTRAINT satellite_name_key UNIQUE (name);


--
-- Name: satellite satellite_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.satellite
    ADD CONSTRAINT satellite_pkey PRIMARY KEY (satellite_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: satellite satellite_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.satellite
    ADD CONSTRAINT satellite_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

