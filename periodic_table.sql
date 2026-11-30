DROP DATABASE IF EXISTS periodic_table;
CREATE DATABASE periodic_table;
\c periodic_table;

CREATE TABLE public.elements (
    atomic_number integer PRIMARY KEY,
    symbol character varying(2) NOT NULL UNIQUE,
    name character varying(40) NOT NULL UNIQUE
);

CREATE TABLE public.types (
    type_id integer PRIMARY KEY,
    type character varying(30) NOT NULL
);

CREATE TABLE public.properties (
    atomic_number integer PRIMARY KEY REFERENCES public.elements(atomic_number),
    type_id integer NOT NULL REFERENCES public.types(type_id),
    atomic_mass numeric NOT NULL,
    melting_point_celsius numeric NOT NULL,
    boiling_point_celsius numeric NOT NULL
);

INSERT INTO public.types VALUES (1, 'nonmetal'), (2, 'metal'), (3, 'metalloid');

INSERT INTO public.elements VALUES
(1, 'H', 'Hydrogen'),
(2, 'He', 'Helium'),
(3, 'Li', 'Lithium'),
(4, 'Be', 'Beryllium'),
(5, 'B', 'Boron'),
(6, 'C', 'Carbon'),
(7, 'N', 'Nitrogen'),
(8, 'O', 'Oxygen'),
(9, 'F', 'Fluorine'),
(10, 'Ne', 'Neon');

INSERT INTO public.properties VALUES
(1, 1, 1.008, -259.1, -252.9),
(2, 1, 4.0026, -272.2, -269),
(3, 2, 6.94, 180.54, 1342),
(4, 2, 9.0122, 1287, 2470),
(5, 3, 10.81, 2075, 4000),
(6, 1, 12.011, 3550, 4827),
(7, 1, 14.007, -210.1, -195.8),
(8, 1, 15.999, -218, -183),
(9, 1, 18.998, -220, -188.1),
(10, 1, 20.18, -248.6, -246.1);
