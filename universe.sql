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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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

--
-- Name: comets_comet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.comets_comet_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.comets_comet_id_seq OWNER TO freecodecamp;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: comets; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.comets (
    name character varying(50) NOT NULL,
    comets_id integer DEFAULT nextval('public.comets_comet_id_seq'::regclass) NOT NULL,
    description text
);


ALTER TABLE public.comets OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    name character varying(30) NOT NULL,
    galaxy_id integer DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass) NOT NULL,
    type text,
    age_in_billion integer,
    dark_matter_perc numeric
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    name character varying(30) NOT NULL,
    moon_id integer DEFAULT nextval('public.moon_moon_id_seq'::regclass) NOT NULL,
    water boolean,
    discovery_date date,
    planet_id integer NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    name character varying(30) NOT NULL,
    planet_id integer DEFAULT nextval('public.planet_planet_id_seq'::regclass) NOT NULL,
    planet_type_gas boolean,
    there_is_life boolean,
    num_of_moons integer,
    star_id integer NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    name character varying(30) NOT NULL,
    star_id integer DEFAULT nextval('public.star_star_id_seq'::regclass) NOT NULL,
    color character varying(20),
    spectral_type character varying(1),
    temperature_k integer,
    galaxy_id integer NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Data for Name: comets; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.comets VALUES ('Halley', 1, 'Follows an elliptical path, returns to the inner Solar 
System every 75 to 76 years, has an iconic glowing tail');
INSERT INTO public.comets VALUES ('NEOWISE', 2, 'One of the brightest comets visible to the Northern Hemisphere, its oribital run was extended to 7,000 years due to the Suns heat');
INSERT INTO public.comets VALUES ('Arend-Roland', 3, 'A spiky projection that appeared to defy the typical behavior of comet tails by pointing toward the Sun');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES ('Milky Way', 1, 'Barred Spiral', 13, 85.0);
INSERT INTO public.galaxy VALUES ('Andromeda', 2, 'Barred Spiral', 5, 70.0);
INSERT INTO public.galaxy VALUES ('Triangulum', 3, 'Spiral', 7, 80.0);
INSERT INTO public.galaxy VALUES ('Dragonfly', 4, 'Ultra-diffused', 10, 99.0);
INSERT INTO public.galaxy VALUES ('Large Magellanic Cloud', 5, 'Irregular', 1, 50.0);
INSERT INTO public.galaxy VALUES ('Messier 87', 6, 'Giant Elliptical', 12, 90.0);
INSERT INTO public.galaxy VALUES ('Test Galaxy', 7, NULL, NULL, NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES ('Phobos', 2, true, '1877-08-18', 4);
INSERT INTO public.moon VALUES ('Ganymede', 3, true, '1610-01-07', 5);
INSERT INTO public.moon VALUES ('Titan', 4, true, '1655-03-25', 5);
INSERT INTO public.moon VALUES ('The Moon', 1, true, '1609-11-30', 3);
INSERT INTO public.moon VALUES ('Deimos', 5, NULL, NULL, 4);
INSERT INTO public.moon VALUES ('Io', 6, NULL, NULL, 5);
INSERT INTO public.moon VALUES ('Europa', 7, NULL, NULL, 5);
INSERT INTO public.moon VALUES ('Callisto', 8, NULL, NULL, 5);
INSERT INTO public.moon VALUES ('Rhea', 9, NULL, NULL, 6);
INSERT INTO public.moon VALUES ('Enceladus', 10, NULL, NULL, 6);
INSERT INTO public.moon VALUES ('Mimas', 11, NULL, NULL, 6);
INSERT INTO public.moon VALUES ('Dione', 12, NULL, NULL, 6);
INSERT INTO public.moon VALUES ('Iapetus', 13, NULL, NULL, 6);
INSERT INTO public.moon VALUES ('Tethys', 14, NULL, NULL, 6);
INSERT INTO public.moon VALUES ('Miranda', 15, NULL, NULL, 7);
INSERT INTO public.moon VALUES ('Ariel', 16, NULL, NULL, 7);
INSERT INTO public.moon VALUES ('Umbriel', 17, NULL, NULL, 7);
INSERT INTO public.moon VALUES ('Titania', 18, NULL, NULL, 7);
INSERT INTO public.moon VALUES ('Oberon', 19, NULL, NULL, 7);
INSERT INTO public.moon VALUES ('Triton', 20, NULL, NULL, 8);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES ('Earth', 3, false, true, 1, 1);
INSERT INTO public.planet VALUES ('Mercury', 1, false, false, 0, 1);
INSERT INTO public.planet VALUES ('Venus', 2, false, false, 0, 1);
INSERT INTO public.planet VALUES ('Mars', 4, false, false, 2, 1);
INSERT INTO public.planet VALUES ('Jupiter', 5, true, false, 95, 1);
INSERT INTO public.planet VALUES ('Saturn', 6, NULL, NULL, NULL, 1);
INSERT INTO public.planet VALUES ('Uranus', 7, NULL, NULL, NULL, 1);
INSERT INTO public.planet VALUES ('Neptune', 8, NULL, NULL, NULL, 1);
INSERT INTO public.planet VALUES ('Pluto', 9, NULL, NULL, NULL, 1);
INSERT INTO public.planet VALUES ('Ceres', 10, NULL, NULL, NULL, 1);
INSERT INTO public.planet VALUES ('Eris', 11, NULL, NULL, NULL, 1);
INSERT INTO public.planet VALUES ('Haumea', 12, NULL, NULL, NULL, 1);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES ('Sun', 1, 'Yellow', 'G', 5000, 1);
INSERT INTO public.star VALUES ('Arcturus', 2, 'Orange', 'K', 3500, 1);
INSERT INTO public.star VALUES ('Rigel', 3, 'Blue-white', 'B', 10000, 1);
INSERT INTO public.star VALUES ('Sirius', 4, 'White', 'A', 7500, 1);
INSERT INTO public.star VALUES ('Proxima Centauri', 5, 'Red-orange', 'M', 3500, 1);
INSERT INTO public.star VALUES ('Polaris', 6, 'Yellow-white', 'F', 6000, 1);


--
-- Name: comets_comet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.comets_comet_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 7, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: comets comets_comet_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comets
    ADD CONSTRAINT comets_comet_id_key UNIQUE (comets_id);


--
-- Name: comets comets_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comets
    ADD CONSTRAINT comets_pkey PRIMARY KEY (comets_id);


--
-- Name: galaxy galaxy_galaxy_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_id_key UNIQUE (galaxy_id);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_moon_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_moon_id_key UNIQUE (moon_id);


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
-- Name: planet planet_planet_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_id_key UNIQUE (planet_id);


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
-- Name: star star_star_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_star_id_key UNIQUE (star_id);


--
-- Name: star fk_galaxy; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_galaxy FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: moon fk_planet; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT fk_planet FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet fk_star; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_star FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- PostgreSQL database dump complete
--

