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

DROP DATABASE postgres;
--
-- Name: postgres; Type: DATABASE; Schema: -; Owner: postgres
--

CREATE DATABASE postgres WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE postgres OWNER TO postgres;

\connect postgres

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
-- Name: DATABASE postgres; Type: COMMENT; Schema: -; Owner: postgres
--

COMMENT ON DATABASE postgres IS 'default administrative connection database';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    user_id integer NOT NULL,
    number_of_guesses integer NOT NULL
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
    username character varying(22)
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

INSERT INTO public.games VALUES (24, 15, 923);
INSERT INTO public.games VALUES (25, 15, 506);
INSERT INTO public.games VALUES (26, 16, 745);
INSERT INTO public.games VALUES (27, 16, 181);
INSERT INTO public.games VALUES (28, 15, 709);
INSERT INTO public.games VALUES (29, 15, 74);
INSERT INTO public.games VALUES (30, 15, 124);
INSERT INTO public.games VALUES (31, 17, 539);
INSERT INTO public.games VALUES (32, 17, 785);
INSERT INTO public.games VALUES (33, 18, 147);
INSERT INTO public.games VALUES (34, 18, 996);
INSERT INTO public.games VALUES (35, 17, 476);
INSERT INTO public.games VALUES (36, 17, 909);
INSERT INTO public.games VALUES (37, 17, 736);
INSERT INTO public.games VALUES (38, 19, 1);
INSERT INTO public.games VALUES (39, 19, 2);
INSERT INTO public.games VALUES (40, 19, 4);
INSERT INTO public.games VALUES (41, 19, 1);
INSERT INTO public.games VALUES (42, 20, 772);
INSERT INTO public.games VALUES (43, 20, 199);
INSERT INTO public.games VALUES (44, 21, 584);
INSERT INTO public.games VALUES (45, 21, 755);
INSERT INTO public.games VALUES (46, 20, 726);
INSERT INTO public.games VALUES (47, 20, 76);
INSERT INTO public.games VALUES (48, 20, 38);
INSERT INTO public.games VALUES (49, 22, 443);
INSERT INTO public.games VALUES (50, 22, 775);
INSERT INTO public.games VALUES (51, 23, 757);
INSERT INTO public.games VALUES (52, 23, 51);
INSERT INTO public.games VALUES (53, 22, 117);
INSERT INTO public.games VALUES (54, 22, 149);
INSERT INTO public.games VALUES (55, 22, 348);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (15, 'user_1770059712606');
INSERT INTO public.users VALUES (16, 'user_1770059712605');
INSERT INTO public.users VALUES (17, 'user_1770060034531');
INSERT INTO public.users VALUES (18, 'user_1770060034530');
INSERT INTO public.users VALUES (19, 'B');
INSERT INTO public.users VALUES (20, 'user_1770060296139');
INSERT INTO public.users VALUES (21, 'user_1770060296138');
INSERT INTO public.users VALUES (22, 'user_1770060360327');
INSERT INTO public.users VALUES (23, 'user_1770060360326');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 55, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 23, true);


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

