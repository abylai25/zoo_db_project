--
-- PostgreSQL database dump
--

-- Dumped from database version 17.4
-- Dumped by pg_dump version 17.4

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: pg_stat_statements; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_stat_statements WITH SCHEMA public;


--
-- Name: EXTENSION pg_stat_statements; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pg_stat_statements IS 'track planning and execution statistics of all SQL statements executed';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: animal_diets; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.animal_diets (
    diet_id integer NOT NULL,
    animal_id integer NOT NULL,
    food_id integer NOT NULL,
    daily_amount numeric(7,2) NOT NULL,
    feeding_time time without time zone NOT NULL,
    CONSTRAINT animal_diets_daily_amount_check CHECK ((daily_amount > (0)::numeric))
);


ALTER TABLE public.animal_diets OWNER TO postgres;

--
-- Name: animal_diets_diet_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.animal_diets_diet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.animal_diets_diet_id_seq OWNER TO postgres;

--
-- Name: animal_diets_diet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.animal_diets_diet_id_seq OWNED BY public.animal_diets.diet_id;


--
-- Name: animals; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.animals (
    animal_id integer NOT NULL,
    name character varying(80) NOT NULL,
    gender character varying(10) NOT NULL,
    birth_date date NOT NULL,
    arrival_date date NOT NULL,
    status character varying(30) DEFAULT 'Active'::character varying NOT NULL,
    species_id integer NOT NULL,
    enclosure_id integer NOT NULL,
    CONSTRAINT animals_gender_check CHECK (((gender)::text = ANY ((ARRAY['Male'::character varying, 'Female'::character varying, 'Unknown'::character varying])::text[]))),
    CONSTRAINT animals_status_check CHECK (((status)::text = ANY ((ARRAY['Active'::character varying, 'Quarantine'::character varying, 'Transferred'::character varying, 'Deceased'::character varying])::text[]))),
    CONSTRAINT chk_arrival_after_birth CHECK ((arrival_date >= birth_date))
);


ALTER TABLE public.animals OWNER TO postgres;

--
-- Name: animals_animal_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.animals_animal_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.animals_animal_id_seq OWNER TO postgres;

--
-- Name: animals_animal_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.animals_animal_id_seq OWNED BY public.animals.animal_id;


--
-- Name: employees; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.employees (
    employee_id integer NOT NULL,
    first_name character varying(60) NOT NULL,
    last_name character varying(60) NOT NULL,
    phone character varying(30) NOT NULL,
    hire_date date NOT NULL,
    position_id integer NOT NULL
);


ALTER TABLE public.employees OWNER TO postgres;

--
-- Name: employees_employee_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.employees_employee_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.employees_employee_id_seq OWNER TO postgres;

--
-- Name: employees_employee_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.employees_employee_id_seq OWNED BY public.employees.employee_id;


--
-- Name: enclosure_keepers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.enclosure_keepers (
    assignment_id integer NOT NULL,
    employee_id integer NOT NULL,
    enclosure_id integer NOT NULL,
    shift_type character varying(20) NOT NULL,
    assigned_date date NOT NULL,
    CONSTRAINT enclosure_keepers_shift_type_check CHECK (((shift_type)::text = ANY ((ARRAY['Morning'::character varying, 'Afternoon'::character varying, 'Night'::character varying])::text[])))
);


ALTER TABLE public.enclosure_keepers OWNER TO postgres;

--
-- Name: enclosure_keepers_assignment_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.enclosure_keepers_assignment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.enclosure_keepers_assignment_id_seq OWNER TO postgres;

--
-- Name: enclosure_keepers_assignment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.enclosure_keepers_assignment_id_seq OWNED BY public.enclosure_keepers.assignment_id;


--
-- Name: enclosures; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.enclosures (
    enclosure_id integer NOT NULL,
    enclosure_name character varying(100) NOT NULL,
    habitat_type character varying(60) NOT NULL,
    area_sqm numeric(8,2) NOT NULL,
    max_capacity integer NOT NULL,
    zone_id integer NOT NULL,
    CONSTRAINT enclosures_area_sqm_check CHECK ((area_sqm > (0)::numeric)),
    CONSTRAINT enclosures_max_capacity_check CHECK ((max_capacity > 0))
);


ALTER TABLE public.enclosures OWNER TO postgres;

--
-- Name: enclosures_enclosure_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.enclosures_enclosure_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.enclosures_enclosure_id_seq OWNER TO postgres;

--
-- Name: enclosures_enclosure_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.enclosures_enclosure_id_seq OWNED BY public.enclosures.enclosure_id;


--
-- Name: food_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.food_items (
    food_id integer NOT NULL,
    food_name character varying(100) NOT NULL,
    category character varying(50) NOT NULL,
    unit character varying(20) NOT NULL,
    cost_per_unit numeric(8,2) NOT NULL,
    CONSTRAINT food_items_cost_per_unit_check CHECK ((cost_per_unit >= (0)::numeric)),
    CONSTRAINT food_items_unit_check CHECK (((unit)::text = ANY ((ARRAY['kg'::character varying, 'l'::character varying, 'pcs'::character varying])::text[])))
);


ALTER TABLE public.food_items OWNER TO postgres;

--
-- Name: food_items_food_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.food_items_food_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.food_items_food_id_seq OWNER TO postgres;

--
-- Name: food_items_food_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.food_items_food_id_seq OWNED BY public.food_items.food_id;


--
-- Name: medical_records; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.medical_records (
    record_id integer NOT NULL,
    animal_id integer NOT NULL,
    vet_id integer NOT NULL,
    checkup_date date NOT NULL,
    weight_kg numeric(7,2),
    diagnosis character varying(200) NOT NULL,
    treatment text,
    CONSTRAINT medical_records_weight_kg_check CHECK ((weight_kg > (0)::numeric))
);


ALTER TABLE public.medical_records OWNER TO postgres;

--
-- Name: medical_records_record_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.medical_records_record_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.medical_records_record_id_seq OWNER TO postgres;

--
-- Name: medical_records_record_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.medical_records_record_id_seq OWNED BY public.medical_records.record_id;


--
-- Name: positions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.positions (
    position_id integer NOT NULL,
    title character varying(80) NOT NULL,
    base_salary numeric(10,2) NOT NULL,
    CONSTRAINT positions_base_salary_check CHECK ((base_salary > (0)::numeric))
);


ALTER TABLE public.positions OWNER TO postgres;

--
-- Name: positions_position_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.positions_position_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.positions_position_id_seq OWNER TO postgres;

--
-- Name: positions_position_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.positions_position_id_seq OWNED BY public.positions.position_id;


--
-- Name: species; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.species (
    species_id integer NOT NULL,
    common_name character varying(100) NOT NULL,
    scientific_name character varying(120) NOT NULL,
    animal_class character varying(50) NOT NULL,
    conservation_status character varying(40) NOT NULL,
    diet_type character varying(30) NOT NULL,
    CONSTRAINT species_diet_type_check CHECK (((diet_type)::text = ANY ((ARRAY['Herbivore'::character varying, 'Carnivore'::character varying, 'Omnivore'::character varying, 'Insectivore'::character varying])::text[])))
);


ALTER TABLE public.species OWNER TO postgres;

--
-- Name: species_species_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.species_species_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.species_species_id_seq OWNER TO postgres;

--
-- Name: species_species_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.species_species_id_seq OWNED BY public.species.species_id;


--
-- Name: ticket_sales; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ticket_sales (
    sale_id integer NOT NULL,
    ticket_category character varying(40) NOT NULL,
    price numeric(8,2) NOT NULL,
    quantity integer NOT NULL,
    sale_date date NOT NULL,
    CONSTRAINT ticket_sales_price_check CHECK ((price >= (0)::numeric)),
    CONSTRAINT ticket_sales_quantity_check CHECK ((quantity > 0)),
    CONSTRAINT ticket_sales_ticket_category_check CHECK (((ticket_category)::text = ANY ((ARRAY['Adult'::character varying, 'Child'::character varying, 'Student'::character varying, 'Senior'::character varying, 'VIP'::character varying])::text[])))
);


ALTER TABLE public.ticket_sales OWNER TO postgres;

--
-- Name: ticket_sales_sale_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.ticket_sales_sale_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.ticket_sales_sale_id_seq OWNER TO postgres;

--
-- Name: ticket_sales_sale_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.ticket_sales_sale_id_seq OWNED BY public.ticket_sales.sale_id;


--
-- Name: zones; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.zones (
    zone_id integer NOT NULL,
    zone_name character varying(100) NOT NULL,
    climate_type character varying(50) NOT NULL,
    description text
);


ALTER TABLE public.zones OWNER TO postgres;

--
-- Name: v_animal_care_overview; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.v_animal_care_overview AS
 SELECT a.animal_id,
    COALESCE(a.name, 'Unknown'::character varying) AS animal_name,
    COALESCE(s.common_name, 'Unknown'::character varying) AS species_name,
    COALESCE(e.enclosure_name, 'Unassigned'::character varying) AS enclosure_name,
    COALESCE(z.zone_name, 'Unassigned'::character varying) AS zone_name,
    COALESCE(sum(ad.daily_amount), (0)::numeric) AS total_daily_food_amount
   FROM ((((public.animals a
     JOIN public.species s ON ((a.species_id = s.species_id)))
     LEFT JOIN public.enclosures e ON ((a.enclosure_id = e.enclosure_id)))
     LEFT JOIN public.zones z ON ((e.zone_id = z.zone_id)))
     LEFT JOIN public.animal_diets ad ON ((a.animal_id = ad.animal_id)))
  GROUP BY a.animal_id, a.name, s.common_name, e.enclosure_name, z.zone_name;


ALTER VIEW public.v_animal_care_overview OWNER TO postgres;

--
-- Name: v_daily_ticket_summary; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.v_daily_ticket_summary AS
 SELECT sale_date,
    count(*) AS transactions_count,
    COALESCE(sum(quantity), (0)::bigint) AS total_tickets_sold,
    COALESCE(sum((price * (quantity)::numeric)), (0)::numeric) AS total_revenue
   FROM public.ticket_sales
  GROUP BY sale_date
  ORDER BY sale_date;


ALTER VIEW public.v_daily_ticket_summary OWNER TO postgres;

--
-- Name: zones_zone_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.zones_zone_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.zones_zone_id_seq OWNER TO postgres;

--
-- Name: zones_zone_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.zones_zone_id_seq OWNED BY public.zones.zone_id;


--
-- Name: animal_diets diet_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.animal_diets ALTER COLUMN diet_id SET DEFAULT nextval('public.animal_diets_diet_id_seq'::regclass);


--
-- Name: animals animal_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.animals ALTER COLUMN animal_id SET DEFAULT nextval('public.animals_animal_id_seq'::regclass);


--
-- Name: employees employee_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employees ALTER COLUMN employee_id SET DEFAULT nextval('public.employees_employee_id_seq'::regclass);


--
-- Name: enclosure_keepers assignment_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enclosure_keepers ALTER COLUMN assignment_id SET DEFAULT nextval('public.enclosure_keepers_assignment_id_seq'::regclass);


--
-- Name: enclosures enclosure_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enclosures ALTER COLUMN enclosure_id SET DEFAULT nextval('public.enclosures_enclosure_id_seq'::regclass);


--
-- Name: food_items food_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.food_items ALTER COLUMN food_id SET DEFAULT nextval('public.food_items_food_id_seq'::regclass);


--
-- Name: medical_records record_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.medical_records ALTER COLUMN record_id SET DEFAULT nextval('public.medical_records_record_id_seq'::regclass);


--
-- Name: positions position_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.positions ALTER COLUMN position_id SET DEFAULT nextval('public.positions_position_id_seq'::regclass);


--
-- Name: species species_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.species ALTER COLUMN species_id SET DEFAULT nextval('public.species_species_id_seq'::regclass);


--
-- Name: ticket_sales sale_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_sales ALTER COLUMN sale_id SET DEFAULT nextval('public.ticket_sales_sale_id_seq'::regclass);


--
-- Name: zones zone_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.zones ALTER COLUMN zone_id SET DEFAULT nextval('public.zones_zone_id_seq'::regclass);


--
-- Data for Name: animal_diets; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.animal_diets (diet_id, animal_id, food_id, daily_amount, feeding_time) VALUES (2, 2, 1, 5.50, '09:00:00');
INSERT INTO public.animal_diets (diet_id, animal_id, food_id, daily_amount, feeding_time) VALUES (3, 3, 2, 12.00, '08:30:00');
INSERT INTO public.animal_diets (diet_id, animal_id, food_id, daily_amount, feeding_time) VALUES (4, 3, 3, 4.00, '14:00:00');
INSERT INTO public.animal_diets (diet_id, animal_id, food_id, daily_amount, feeding_time) VALUES (5, 5, 4, 6.00, '10:30:00');
INSERT INTO public.animal_diets (diet_id, animal_id, food_id, daily_amount, feeding_time) VALUES (6, 5, 3, 5.00, '15:00:00');
INSERT INTO public.animal_diets (diet_id, animal_id, food_id, daily_amount, feeding_time) VALUES (7, 6, 1, 0.80, '11:00:00');
INSERT INTO public.animal_diets (diet_id, animal_id, food_id, daily_amount, feeding_time) VALUES (1, 1, 1, 8.00, '09:00:00');


--
-- Data for Name: animals; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.animals (animal_id, name, gender, birth_date, arrival_date, status, species_id, enclosure_id) VALUES (2, 'Nala', 'Female', '2021-02-20', '2022-03-10', 'Active', 1, 1);
INSERT INTO public.animals (animal_id, name, gender, birth_date, arrival_date, status, species_id, enclosure_id) VALUES (3, 'Melman', 'Male', '2019-07-05', '2020-09-01', 'Active', 2, 2);
INSERT INTO public.animals (animal_id, name, gender, birth_date, arrival_date, status, species_id, enclosure_id) VALUES (4, 'Kaa', 'Female', '2018-11-14', '2019-05-22', 'Quarantine', 3, 3);
INSERT INTO public.animals (animal_id, name, gender, birth_date, arrival_date, status, species_id, enclosure_id) VALUES (5, 'Baloo', 'Male', '2017-05-03', '2018-10-11', 'Active', 4, 4);
INSERT INTO public.animals (animal_id, name, gender, birth_date, arrival_date, status, species_id, enclosure_id) VALUES (6, 'Berkut', 'Male', '2022-01-19', '2023-04-02', 'Active', 5, 5);
INSERT INTO public.animals (animal_id, name, gender, birth_date, arrival_date, status, species_id, enclosure_id) VALUES (1, 'Simba', 'Male', '2020-04-12', '2021-06-15', 'Active', 1, 2);


--
-- Data for Name: employees; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.employees (employee_id, first_name, last_name, phone, hire_date, position_id) VALUES (1, 'Arman', 'Serikov', '+77015550101', '2020-02-01', 1);
INSERT INTO public.employees (employee_id, first_name, last_name, phone, hire_date, position_id) VALUES (2, 'Dana', 'Tulegenova', '+77015550102', '2021-05-12', 2);
INSERT INTO public.employees (employee_id, first_name, last_name, phone, hire_date, position_id) VALUES (3, 'Dr. Timur', 'Kassymov', '+77015550103', '2019-09-01', 3);
INSERT INTO public.employees (employee_id, first_name, last_name, phone, hire_date, position_id) VALUES (4, 'Aigerim', 'Nurlanova', '+77015550104', '2022-01-15', 4);
INSERT INTO public.employees (employee_id, first_name, last_name, phone, hire_date, position_id) VALUES (5, 'Maxat', 'Ospanov', '+77015550105', '2023-03-20', 2);


--
-- Data for Name: enclosure_keepers; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.enclosure_keepers (assignment_id, employee_id, enclosure_id, shift_type, assigned_date) VALUES (1, 1, 1, 'Morning', '2024-01-10');
INSERT INTO public.enclosure_keepers (assignment_id, employee_id, enclosure_id, shift_type, assigned_date) VALUES (2, 2, 2, 'Morning', '2024-02-01');
INSERT INTO public.enclosure_keepers (assignment_id, employee_id, enclosure_id, shift_type, assigned_date) VALUES (3, 5, 4, 'Afternoon', '2024-03-05');
INSERT INTO public.enclosure_keepers (assignment_id, employee_id, enclosure_id, shift_type, assigned_date) VALUES (4, 2, 5, 'Afternoon', '2024-04-12');


--
-- Data for Name: enclosures; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.enclosures (enclosure_id, enclosure_name, habitat_type, area_sqm, max_capacity, zone_id) VALUES (1, 'Savanna Pride Rock', 'Open Savanna', 1200.00, 6, 1);
INSERT INTO public.enclosures (enclosure_id, enclosure_name, habitat_type, area_sqm, max_capacity, zone_id) VALUES (2, 'Giraffe Meadow', 'Open Savanna', 1500.00, 5, 1);
INSERT INTO public.enclosures (enclosure_id, enclosure_name, habitat_type, area_sqm, max_capacity, zone_id) VALUES (3, 'Python & Tortoise House', 'Terrarium', 180.00, 12, 2);
INSERT INTO public.enclosures (enclosure_id, enclosure_name, habitat_type, area_sqm, max_capacity, zone_id) VALUES (4, 'Bear & Wolf Forest', 'Woodland', 2100.00, 6, 3);
INSERT INTO public.enclosures (enclosure_id, enclosure_name, habitat_type, area_sqm, max_capacity, zone_id) VALUES (5, 'Eagle & Falcon Aviary', 'Aviary', 650.00, 15, 4);


--
-- Data for Name: food_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.food_items (food_id, food_name, category, unit, cost_per_unit) VALUES (1, 'Beef Meat', 'Meat', 'kg', 2800.00);
INSERT INTO public.food_items (food_id, food_name, category, unit, cost_per_unit) VALUES (2, 'Alfalfa Hay', 'Forage', 'kg', 180.00);
INSERT INTO public.food_items (food_id, food_name, category, unit, cost_per_unit) VALUES (3, 'Fresh Carrots & Apples', 'Produce', 'kg', 450.00);
INSERT INTO public.food_items (food_id, food_name, category, unit, cost_per_unit) VALUES (4, 'Whole Trout', 'Fish', 'kg', 2200.00);
INSERT INTO public.food_items (food_id, food_name, category, unit, cost_per_unit) VALUES (5, 'Mixed Grains & Seeds', 'Grain', 'kg', 350.00);
INSERT INTO public.food_items (food_id, food_name, category, unit, cost_per_unit) VALUES (6, 'Sweet Bananas', 'Produce', 'kg', 620.00);
INSERT INTO public.food_items (food_id, food_name, category, unit, cost_per_unit) VALUES (7, 'Chicken Breast', 'Meat', 'kg', 1950.00);
INSERT INTO public.food_items (food_id, food_name, category, unit, cost_per_unit) VALUES (8, 'Salmon Fillet', 'Fish', 'kg', 3400.00);
INSERT INTO public.food_items (food_id, food_name, category, unit, cost_per_unit) VALUES (9, 'Meadow Hay', 'Forage', 'kg', 140.00);
INSERT INTO public.food_items (food_id, food_name, category, unit, cost_per_unit) VALUES (10, 'Sunflower Seeds', 'Grain', 'kg', 480.00);


--
-- Data for Name: medical_records; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.medical_records (record_id, animal_id, vet_id, checkup_date, weight_kg, diagnosis, treatment) VALUES (1, 1, 3, '2026-10-10', 188.50, 'Healthy', 'Annual vaccination and deworming');
INSERT INTO public.medical_records (record_id, animal_id, vet_id, checkup_date, weight_kg, diagnosis, treatment) VALUES (2, 3, 3, '2026-10-15', 790.00, 'Hoof trim needed', 'Routine hoof care and mineral supplement');
INSERT INTO public.medical_records (record_id, animal_id, vet_id, checkup_date, weight_kg, diagnosis, treatment) VALUES (3, 4, 3, '2026-11-01', 42.30, 'Mild respiratory observation', 'Isolation in quarantine and humidity adjustment');
INSERT INTO public.medical_records (record_id, animal_id, vet_id, checkup_date, weight_kg, diagnosis, treatment) VALUES (4, 5, 3, '2026-10-20', 245.00, 'Healthy', 'Pre-winter weight and blood check');
INSERT INTO public.medical_records (record_id, animal_id, vet_id, checkup_date, weight_kg, diagnosis, treatment) VALUES (5, 4, 3, '2026-11-15', 43.80, 'Recovering', 'Continued quarantine monitoring');
INSERT INTO public.medical_records (record_id, animal_id, vet_id, checkup_date, weight_kg, diagnosis, treatment) VALUES (6, 5, 3, '2026-11-18', 252.00, 'Healthy', 'Pre-winter weight check');
INSERT INTO public.medical_records (record_id, animal_id, vet_id, checkup_date, weight_kg, diagnosis, treatment) VALUES (7, 2, 3, '2026-11-11', 142.50, 'Healthy', 'Routine checkup');
INSERT INTO public.medical_records (record_id, animal_id, vet_id, checkup_date, weight_kg, diagnosis, treatment) VALUES (8, 3, 3, '2026-11-12', 798.50, 'Healthy', 'Follow-up hoof check');
INSERT INTO public.medical_records (record_id, animal_id, vet_id, checkup_date, weight_kg, diagnosis, treatment) VALUES (9, 1, 3, '2026-11-10', 191.00, 'Healthy', 'Routine weight check');
INSERT INTO public.medical_records (record_id, animal_id, vet_id, checkup_date, weight_kg, diagnosis, treatment) VALUES (10, 1, 3, '2026-12-09', 192.00, 'Healthy', 'Transfer checkup to new enclosure');
INSERT INTO public.medical_records (record_id, animal_id, vet_id, checkup_date, weight_kg, diagnosis, treatment) VALUES (11, 1, 3, '2026-12-09', 192.50, 'Healthy', 'Daily diet adjusted after checkup');


--
-- Data for Name: positions; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.positions (position_id, title, base_salary) VALUES (1, 'Senior Zookeeper', 320000.00);
INSERT INTO public.positions (position_id, title, base_salary) VALUES (2, 'Zookeeper', 240000.00);
INSERT INTO public.positions (position_id, title, base_salary) VALUES (3, 'Veterinarian', 450000.00);
INSERT INTO public.positions (position_id, title, base_salary) VALUES (4, 'Nutritionist', 350000.00);


--
-- Data for Name: species; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.species (species_id, common_name, scientific_name, animal_class, conservation_status, diet_type) VALUES (1, 'African Lion', 'Panthera leo', 'Mammalia', 'Vulnerable', 'Carnivore');
INSERT INTO public.species (species_id, common_name, scientific_name, animal_class, conservation_status, diet_type) VALUES (2, 'Reticulated Giraffe', 'Giraffa camelopardalis', 'Mammalia', 'Vulnerable', 'Herbivore');
INSERT INTO public.species (species_id, common_name, scientific_name, animal_class, conservation_status, diet_type) VALUES (3, 'Green Anaconda', 'Eunectes murinus', 'Reptilia', 'Least Concern', 'Carnivore');
INSERT INTO public.species (species_id, common_name, scientific_name, animal_class, conservation_status, diet_type) VALUES (4, 'Brown Bear', 'Ursus arctos', 'Mammalia', 'Least Concern', 'Omnivore');
INSERT INTO public.species (species_id, common_name, scientific_name, animal_class, conservation_status, diet_type) VALUES (5, 'Steppe Eagle', 'Aquila nipalensis', 'Aves', 'Endangered', 'Carnivore');


--
-- Data for Name: ticket_sales; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.ticket_sales (sale_id, ticket_category, price, quantity, sale_date) VALUES (1, 'Adult', 2500.00, 45, '2026-11-15');
INSERT INTO public.ticket_sales (sale_id, ticket_category, price, quantity, sale_date) VALUES (2, 'Child', 1200.00, 30, '2026-11-15');
INSERT INTO public.ticket_sales (sale_id, ticket_category, price, quantity, sale_date) VALUES (3, 'Student', 1500.00, 22, '2026-11-15');
INSERT INTO public.ticket_sales (sale_id, ticket_category, price, quantity, sale_date) VALUES (4, 'Adult', 2500.00, 60, '2026-11-16');
INSERT INTO public.ticket_sales (sale_id, ticket_category, price, quantity, sale_date) VALUES (5, 'VIP', 7000.00, 8, '2026-11-16');


--
-- Data for Name: zones; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.zones (zone_id, zone_name, climate_type, description) VALUES (1, 'African Savanna', 'Warm Dry', 'Open plains and rocky outcrops for savanna species');
INSERT INTO public.zones (zone_id, zone_name, climate_type, description) VALUES (2, 'Exotarium & Reptiles', 'Tropical Humid', 'Controlled warm and humid indoor pavilions');
INSERT INTO public.zones (zone_id, zone_name, climate_type, description) VALUES (3, 'Northern Taiga', 'Temperate Cold', 'Conifer-themed enclosures for cold-climate animals');
INSERT INTO public.zones (zone_id, zone_name, climate_type, description) VALUES (4, 'Bird Sanctuary', 'Temperate', 'Large walkthrough aviaries and water ponds');


--
-- Name: animal_diets_diet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.animal_diets_diet_id_seq', 7, true);


--
-- Name: animals_animal_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.animals_animal_id_seq', 6, true);


--
-- Name: employees_employee_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.employees_employee_id_seq', 5, true);


--
-- Name: enclosure_keepers_assignment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.enclosure_keepers_assignment_id_seq', 4, true);


--
-- Name: enclosures_enclosure_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.enclosures_enclosure_id_seq', 5, true);


--
-- Name: food_items_food_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.food_items_food_id_seq', 10, true);


--
-- Name: medical_records_record_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.medical_records_record_id_seq', 11, true);


--
-- Name: positions_position_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.positions_position_id_seq', 4, true);


--
-- Name: species_species_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.species_species_id_seq', 5, true);


--
-- Name: ticket_sales_sale_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.ticket_sales_sale_id_seq', 5, true);


--
-- Name: zones_zone_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.zones_zone_id_seq', 4, true);


--
-- Name: animal_diets animal_diets_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.animal_diets
    ADD CONSTRAINT animal_diets_pkey PRIMARY KEY (diet_id);


--
-- Name: animals animals_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.animals
    ADD CONSTRAINT animals_pkey PRIMARY KEY (animal_id);


--
-- Name: employees employees_phone_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_phone_key UNIQUE (phone);


--
-- Name: employees employees_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_pkey PRIMARY KEY (employee_id);


--
-- Name: enclosure_keepers enclosure_keepers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enclosure_keepers
    ADD CONSTRAINT enclosure_keepers_pkey PRIMARY KEY (assignment_id);


--
-- Name: enclosures enclosures_enclosure_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enclosures
    ADD CONSTRAINT enclosures_enclosure_name_key UNIQUE (enclosure_name);


--
-- Name: enclosures enclosures_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enclosures
    ADD CONSTRAINT enclosures_pkey PRIMARY KEY (enclosure_id);


--
-- Name: food_items food_items_food_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.food_items
    ADD CONSTRAINT food_items_food_name_key UNIQUE (food_name);


--
-- Name: food_items food_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.food_items
    ADD CONSTRAINT food_items_pkey PRIMARY KEY (food_id);


--
-- Name: medical_records medical_records_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.medical_records
    ADD CONSTRAINT medical_records_pkey PRIMARY KEY (record_id);


--
-- Name: positions positions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.positions
    ADD CONSTRAINT positions_pkey PRIMARY KEY (position_id);


--
-- Name: positions positions_title_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.positions
    ADD CONSTRAINT positions_title_key UNIQUE (title);


--
-- Name: species species_common_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.species
    ADD CONSTRAINT species_common_name_key UNIQUE (common_name);


--
-- Name: species species_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.species
    ADD CONSTRAINT species_pkey PRIMARY KEY (species_id);


--
-- Name: species species_scientific_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.species
    ADD CONSTRAINT species_scientific_name_key UNIQUE (scientific_name);


--
-- Name: ticket_sales ticket_sales_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_sales
    ADD CONSTRAINT ticket_sales_pkey PRIMARY KEY (sale_id);


--
-- Name: animal_diets uq_animal_food_time; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.animal_diets
    ADD CONSTRAINT uq_animal_food_time UNIQUE (animal_id, food_id, feeding_time);


--
-- Name: enclosure_keepers uq_keeper_enclosure_shift; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enclosure_keepers
    ADD CONSTRAINT uq_keeper_enclosure_shift UNIQUE (employee_id, enclosure_id, shift_type);


--
-- Name: zones zones_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.zones
    ADD CONSTRAINT zones_pkey PRIMARY KEY (zone_id);


--
-- Name: zones zones_zone_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.zones
    ADD CONSTRAINT zones_zone_name_key UNIQUE (zone_name);


--
-- Name: idx_animal_diets_animal_time; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_animal_diets_animal_time ON public.animal_diets USING btree (animal_id, feeding_time);


--
-- Name: idx_animals_enclosure_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_animals_enclosure_id ON public.animals USING btree (enclosure_id);


--
-- Name: idx_medical_records_animal_date; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_medical_records_animal_date ON public.medical_records USING btree (animal_id, checkup_date);


--
-- Name: idx_ticket_sales_sale_date; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_ticket_sales_sale_date ON public.ticket_sales USING btree (sale_date);


--
-- Name: animal_diets animal_diets_animal_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.animal_diets
    ADD CONSTRAINT animal_diets_animal_id_fkey FOREIGN KEY (animal_id) REFERENCES public.animals(animal_id) ON DELETE CASCADE;


--
-- Name: animal_diets animal_diets_food_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.animal_diets
    ADD CONSTRAINT animal_diets_food_id_fkey FOREIGN KEY (food_id) REFERENCES public.food_items(food_id) ON DELETE RESTRICT;


--
-- Name: animals animals_enclosure_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.animals
    ADD CONSTRAINT animals_enclosure_id_fkey FOREIGN KEY (enclosure_id) REFERENCES public.enclosures(enclosure_id) ON DELETE RESTRICT;


--
-- Name: animals animals_species_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.animals
    ADD CONSTRAINT animals_species_id_fkey FOREIGN KEY (species_id) REFERENCES public.species(species_id) ON DELETE RESTRICT;


--
-- Name: employees employees_position_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_position_id_fkey FOREIGN KEY (position_id) REFERENCES public.positions(position_id) ON DELETE RESTRICT;


--
-- Name: enclosure_keepers enclosure_keepers_employee_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enclosure_keepers
    ADD CONSTRAINT enclosure_keepers_employee_id_fkey FOREIGN KEY (employee_id) REFERENCES public.employees(employee_id) ON DELETE CASCADE;


--
-- Name: enclosure_keepers enclosure_keepers_enclosure_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enclosure_keepers
    ADD CONSTRAINT enclosure_keepers_enclosure_id_fkey FOREIGN KEY (enclosure_id) REFERENCES public.enclosures(enclosure_id) ON DELETE CASCADE;


--
-- Name: enclosures enclosures_zone_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enclosures
    ADD CONSTRAINT enclosures_zone_id_fkey FOREIGN KEY (zone_id) REFERENCES public.zones(zone_id) ON DELETE RESTRICT;


--
-- Name: medical_records medical_records_animal_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.medical_records
    ADD CONSTRAINT medical_records_animal_id_fkey FOREIGN KEY (animal_id) REFERENCES public.animals(animal_id) ON DELETE CASCADE;


--
-- Name: medical_records medical_records_vet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.medical_records
    ADD CONSTRAINT medical_records_vet_id_fkey FOREIGN KEY (vet_id) REFERENCES public.employees(employee_id) ON DELETE RESTRICT;


--
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: pg_database_owner
--

GRANT USAGE ON SCHEMA public TO zoo_staff_group;
GRANT USAGE ON SCHEMA public TO zoo_admin_group;


--
-- Name: TABLE animal_diets; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT ON TABLE public.animal_diets TO zoo_staff_group;
GRANT SELECT,INSERT,UPDATE ON TABLE public.animal_diets TO zoo_admin_group;
GRANT SELECT,INSERT,UPDATE ON TABLE public.animal_diets TO keeper_user;
GRANT SELECT ON TABLE public.animal_diets TO zoo_analyst_user;


--
-- Name: SEQUENCE animal_diets_diet_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,USAGE ON SEQUENCE public.animal_diets_diet_id_seq TO keeper_user;


--
-- Name: TABLE animals; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT ON TABLE public.animals TO zoo_staff_group;
GRANT SELECT,INSERT,UPDATE ON TABLE public.animals TO zoo_admin_group;
GRANT SELECT ON TABLE public.animals TO vet_user;
GRANT SELECT ON TABLE public.animals TO keeper_user;
GRANT SELECT ON TABLE public.animals TO zoo_analyst_user;
GRANT SELECT,INSERT,UPDATE ON TABLE public.animals TO zoo_manager_user;


--
-- Name: SEQUENCE animals_animal_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,USAGE ON SEQUENCE public.animals_animal_id_seq TO zoo_manager_user;


--
-- Name: TABLE employees; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,UPDATE ON TABLE public.employees TO zoo_manager_user;


--
-- Name: SEQUENCE employees_employee_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,USAGE ON SEQUENCE public.employees_employee_id_seq TO zoo_manager_user;


--
-- Name: TABLE enclosures; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT ON TABLE public.enclosures TO zoo_staff_group;
GRANT SELECT,INSERT,UPDATE ON TABLE public.enclosures TO zoo_admin_group;
GRANT SELECT ON TABLE public.enclosures TO keeper_user;
GRANT SELECT,INSERT,UPDATE ON TABLE public.enclosures TO zoo_manager_user;


--
-- Name: SEQUENCE enclosures_enclosure_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,USAGE ON SEQUENCE public.enclosures_enclosure_id_seq TO zoo_manager_user;


--
-- Name: TABLE food_items; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT ON TABLE public.food_items TO zoo_staff_group;
GRANT SELECT,INSERT,UPDATE ON TABLE public.food_items TO zoo_admin_group;
GRANT SELECT ON TABLE public.food_items TO keeper_user;


--
-- Name: TABLE medical_records; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,UPDATE ON TABLE public.medical_records TO zoo_admin_group;
GRANT SELECT,INSERT,UPDATE ON TABLE public.medical_records TO vet_user;


--
-- Name: SEQUENCE medical_records_record_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,USAGE ON SEQUENCE public.medical_records_record_id_seq TO vet_user;


--
-- Name: TABLE species; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT ON TABLE public.species TO zoo_staff_group;
GRANT SELECT,INSERT,UPDATE ON TABLE public.species TO zoo_admin_group;
GRANT SELECT ON TABLE public.species TO vet_user;
GRANT SELECT ON TABLE public.species TO keeper_user;
GRANT SELECT ON TABLE public.species TO zoo_analyst_user;


--
-- Name: TABLE ticket_sales; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,UPDATE ON TABLE public.ticket_sales TO zoo_admin_group;
GRANT SELECT ON TABLE public.ticket_sales TO zoo_analyst_user;
GRANT SELECT,INSERT,UPDATE ON TABLE public.ticket_sales TO zoo_manager_user;


--
-- Name: SEQUENCE ticket_sales_sale_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,USAGE ON SEQUENCE public.ticket_sales_sale_id_seq TO zoo_manager_user;


--
-- Name: TABLE zones; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT ON TABLE public.zones TO zoo_staff_group;
GRANT SELECT,INSERT,UPDATE ON TABLE public.zones TO zoo_admin_group;


--
-- PostgreSQL database dump complete
--

