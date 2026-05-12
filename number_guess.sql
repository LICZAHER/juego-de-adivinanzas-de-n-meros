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

ALTER TABLE ONLY public.games DROP CONSTRAINT games_user_id_fkey;
ALTER TABLE ONLY public.users DROP CONSTRAINT users_username_key;
ALTER TABLE ONLY public.users DROP CONSTRAINT users_pkey;
ALTER TABLE ONLY public.games DROP CONSTRAINT games_pkey;
ALTER TABLE public.users ALTER COLUMN user_id DROP DEFAULT;
ALTER TABLE public.games ALTER COLUMN game_id DROP DEFAULT;
DROP SEQUENCE public.users_user_id_seq;
DROP TABLE public.users;
DROP SEQUENCE public.games_game_id_seq;
DROP TABLE public.games;
SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    user_id integer,
    guesses integer NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 1, 19);
INSERT INTO public.games VALUES (2, 2, 589);
INSERT INTO public.games VALUES (3, 2, 676);
INSERT INTO public.games VALUES (4, 3, 212);
INSERT INTO public.games VALUES (5, 3, 582);
INSERT INTO public.games VALUES (6, 2, 532);
INSERT INTO public.games VALUES (7, 2, 388);
INSERT INTO public.games VALUES (8, 2, 176);
INSERT INTO public.games VALUES (9, 4, 647);
INSERT INTO public.games VALUES (10, 4, 796);
INSERT INTO public.games VALUES (11, 5, 953);
INSERT INTO public.games VALUES (12, 5, 901);
INSERT INTO public.games VALUES (13, 4, 777);
INSERT INTO public.games VALUES (14, 4, 325);
INSERT INTO public.games VALUES (15, 4, 548);
INSERT INTO public.games VALUES (16, 7, 379);
INSERT INTO public.games VALUES (17, 7, 370);
INSERT INTO public.games VALUES (18, 8, 483);
INSERT INTO public.games VALUES (19, 8, 435);
INSERT INTO public.games VALUES (20, 7, 315);
INSERT INTO public.games VALUES (21, 7, 829);
INSERT INTO public.games VALUES (22, 7, 52);
INSERT INTO public.games VALUES (23, 6, 11);
INSERT INTO public.games VALUES (24, 9, 984);
INSERT INTO public.games VALUES (25, 9, 217);
INSERT INTO public.games VALUES (26, 10, 178);
INSERT INTO public.games VALUES (27, 10, 151);
INSERT INTO public.games VALUES (28, 9, 809);
INSERT INTO public.games VALUES (29, 9, 638);
INSERT INTO public.games VALUES (30, 9, 330);
INSERT INTO public.games VALUES (31, 11, 48);
INSERT INTO public.games VALUES (32, 11, 97);
INSERT INTO public.games VALUES (33, 12, 299);
INSERT INTO public.games VALUES (34, 12, 740);
INSERT INTO public.games VALUES (35, 11, 129);
INSERT INTO public.games VALUES (36, 11, 174);
INSERT INTO public.games VALUES (37, 11, 884);
INSERT INTO public.games VALUES (38, 13, 443);
INSERT INTO public.games VALUES (39, 13, 18);
INSERT INTO public.games VALUES (40, 14, 3);
INSERT INTO public.games VALUES (41, 14, 89);
INSERT INTO public.games VALUES (42, 13, 658);
INSERT INTO public.games VALUES (43, 13, 296);
INSERT INTO public.games VALUES (44, 13, 723);
INSERT INTO public.games VALUES (45, 15, 22);
INSERT INTO public.games VALUES (46, 15, 623);
INSERT INTO public.games VALUES (47, 16, 547);
INSERT INTO public.games VALUES (48, 16, 494);
INSERT INTO public.games VALUES (49, 15, 594);
INSERT INTO public.games VALUES (50, 15, 673);
INSERT INTO public.games VALUES (51, 15, 27);
INSERT INTO public.games VALUES (52, 17, 51);
INSERT INTO public.games VALUES (53, 17, 654);
INSERT INTO public.games VALUES (54, 18, 157);
INSERT INTO public.games VALUES (55, 18, 334);
INSERT INTO public.games VALUES (56, 17, 738);
INSERT INTO public.games VALUES (57, 17, 906);
INSERT INTO public.games VALUES (58, 17, 846);
INSERT INTO public.games VALUES (59, 19, 171);
INSERT INTO public.games VALUES (60, 19, 63);
INSERT INTO public.games VALUES (61, 20, 237);
INSERT INTO public.games VALUES (62, 20, 32);
INSERT INTO public.games VALUES (63, 19, 850);
INSERT INTO public.games VALUES (64, 19, 213);
INSERT INTO public.games VALUES (65, 19, 236);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'IsmaelZarateHernandezz');
INSERT INTO public.users VALUES (2, 'user_1778607321817');
INSERT INTO public.users VALUES (3, 'user_1778607321816');
INSERT INTO public.users VALUES (4, 'user_1778608416150');
INSERT INTO public.users VALUES (5, 'user_1778608416149');
INSERT INTO public.users VALUES (6, 'abc');
INSERT INTO public.users VALUES (7, 'user_1778608562661');
INSERT INTO public.users VALUES (8, 'user_1778608562660');
INSERT INTO public.users VALUES (9, 'user_1778608821151');
INSERT INTO public.users VALUES (10, 'user_1778608821150');
INSERT INTO public.users VALUES (11, 'user_1778608918345');
INSERT INTO public.users VALUES (12, 'user_1778608918344');
INSERT INTO public.users VALUES (13, 'user_1778609213228');
INSERT INTO public.users VALUES (14, 'user_1778609213227');
INSERT INTO public.users VALUES (15, 'user_1778609381493');
INSERT INTO public.users VALUES (16, 'user_1778609381492');
INSERT INTO public.users VALUES (17, 'user_1778609484324');
INSERT INTO public.users VALUES (18, 'user_1778609484323');
INSERT INTO public.users VALUES (19, 'user_1778609609193');
INSERT INTO public.users VALUES (20, 'user_1778609609192');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 65, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 20, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

