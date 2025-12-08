--
-- PostgreSQL database dump
--

\restrict jlTmz5LAc4XJKsvFPF4m2gTHYzv6FoAJ2v3cns81b0B4Cigr7A35uo6YscHtoWh

-- Dumped from database version 18.0
-- Dumped by pg_dump version 18.0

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
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (user_id, username, email, password, created_at) FROM stdin;
1	user	none	\N	2025-12-07 20:04:40.505735-08
\.


--
-- Data for Name: biometrics; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.biometrics (biometric_id, user_id, record_date, weight_kg, height_cm, resting_heart_rate, notes) FROM stdin;
\.


--
-- Data for Name: exercises; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.exercises (exercise_id, name, category, default_calories_per_min) FROM stdin;
1	Decline Push-ups	Shoulders, Triceps	11.42
2	Bear Crawls	Back, Core, Shoulders	11.91
3	Dips	Quadriceps, Glutes	11.99
4	Mountain Climbers	Biceps, Forearms	11.72
5	Bicep Curls	Chest, Triceps	10.98
6	Leg Press	Core, Obliques	12.49
7	Thrusters	Core	10.96
8	Turkish Get-ups	Back, Biceps	12.12
9	Glute Bridges	Upper Chest, Triceps	11.65
10	Step-ups	Core, Lower Back	10.88
11	Plank	Lower Chest, Triceps	11.87
12	Pull-ups	Chest, Triceps	12.04
13	Lunges	Core, Shoulders, Hips	11.93
14	Plyo Squats	Shoulders, Triceps	11.89
15	Squats	Rear Deltoids, Upper Back	11.99
16	Frog Jumps	Quadriceps, Hamstrings, Glutes	11.42
17	Deadlifts	Core, Shoulders, Legs	11.67
18	Prone Cobras	Upper Chest, Triceps	11.89
19	Lat Pulldowns	Core, Shoulders, Hips	11.69
20	Russian Twists	Core	12.29
21	Shoulder Press	Chest, Triceps	11.31
22	Tricep Dips	Back, Biceps	11.14
23	Kettlebell Swings	Shoulders, Upper Back	11.80
24	Resistance Band Pull-Aparts	Full Body	11.54
25	Leg Raises	Glutes, Hamstrings	12.04
26	Tricep Extensions	Quadriceps, Glutes	12.17
27	Dead Bugs	Triceps	11.61
28	Scissors Kicks	Shoulders, Upper Back	11.93
29	Plyometric Push-ups	Lower Abs	11.02
30	Push Ups	Core, Obliques	11.98
31	Bench Press	Shoulders	11.70
32	Inverted Rows	Shoulders, Triceps	12.31
33	Seated Rows	Back, Core, Shoulders	12.30
34	Calf Raises	Rear Deltoids, Upper Back	11.11
35	Reverse Lunges	Lower Abs	11.68
36	Deadlift	Core	11.23
37	Wall Angels	Shoulders, Upper Back	11.50
38	Lateral Raises	Shoulders	12.28
39	Face Pulls	Quadriceps, Glutes	12.21
40	Burpees	Back, Hamstrings, Glutes	11.56
41	Push-ups	Lower Abs, Hip Flexors	11.18
42	Box Jumps	Full Body, Core, Shoulders	11.35
43	Rows	Upper Back, Rear Deltoids	11.36
44	Bird Dogs	Back, Core, Shoulders	11.20
45	Dragon Flags	Upper Back, Rear Deltoids	11.55
46	Bicycle Crunches	Core, Lower Back	11.07
47	Flutter Kicks	Glutes, Hamstrings, Core	11.59
48	Bulgarian Split Squats	Shoulders, Triceps	9.64
49	Superman	Glutes, Hamstrings, Core	11.03
50	Incline Push-ups	Core, Lower Back	11.68
51	Jumping Jacks	Shoulders, Triceps	12.18
52	Renegade Rows	Shoulders, Upper Back	11.40
53	Windshield Wipers	Core	11.57
54	Zottman Curls	Triceps, Chest	11.05
55	Pistol Squats	Shoulders, Upper Back	11.12
\.


--
-- Data for Name: foods; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.foods (food_id, name, serving_size_grams, calories_per_serving, protein_g_per_serving, carbs_g_per_serving, fat_g_per_serving) FROM stdin;
1	Grilled Vegan Lunch	120.47	1806.00	106.05	267.68	71.63
2	Fried Vegetarian Lunch	109.15	1577.00	85.41	214.32	56.97
3	Boiled Paleo Breakfast	399.43	1608.00	98.11	246.04	65.48
4	Fried Paleo Lunch	314.31	2657.00	80.84	203.22	54.56
5	Baked Vegan Breakfast	99.22	1470.00	133.05	332.79	88.43
6	Steamed Keto Snack	416.54	2767.00	67.92	170.86	46.06
7	Fried Low-Carb Breakfast	289.93	1867.00	112.35	280.33	74.97
8	Raw Low-Carb Snack	487.67	2191.00	105.41	262.57	70.37
9	Boiled Vegan Lunch	123.56	2587.00	69.44	173.08	45.91
10	Grilled Paleo Lunch	415.04	1247.00	76.76	191.06	50.71
11	Baked Keto Breakfast	270.38	2476.00	102.72	258.98	68.72
12	Grilled Keto Snack	393.39	2232.00	93.27	231.16	61.23
13	Baked Vegan Dinner	239.19	2569.00	71.60	181.82	48.11
14	Grilled Low-Carb Breakfast	471.47	1726.00	147.77	369.71	98.38
15	Roasted Low-Carb Lunch	306.18	2046.00	82.59	207.16	55.08
16	Raw Paleo Snack	300.06	2455.00	118.86	298.25	79.54
17	Raw Paleo Breakfast	352.42	1740.00	76.80	192.66	51.19
18	Steamed Low-Carb Breakfast	370.94	2166.00	92.99	233.62	62.41
19	Baked Vegetarian Lunch	366.68	1802.00	87.27	219.75	58.09
20	Boiled Vegan Snack	229.67	2038.00	120.63	300.30	80.22
21	Raw Balanced Breakfast	270.05	2212.00	103.91	256.65	68.88
22	Boiled Keto Lunch	124.74	2410.00	69.19	174.44	46.48
23	Steamed Keto Lunch	220.52	1510.00	71.05	177.97	47.30
24	Fried Keto Lunch	353.93	2269.00	118.40	296.87	79.38
25	Raw Balanced Lunch	466.30	3016.00	79.79	198.29	52.85
26	Baked Vegan Lunch	459.96	2624.00	111.71	282.28	74.89
27	Raw Paleo Dinner	96.89	2601.00	128.81	321.28	85.61
28	Baked Low-Carb Snack	269.54	1549.00	92.48	231.25	61.37
29	Fried Vegetarian Breakfast	161.50	1981.00	82.81	207.11	55.52
30	Baked Paleo Snack	212.06	1497.00	68.42	169.50	45.57
31	Roasted Paleo Dinner	433.04	1741.00	80.05	202.57	53.22
32	Roasted Balanced Lunch	329.67	1950.00	76.42	188.66	50.28
33	Steamed Keto Dinner	484.40	2030.00	94.49	235.62	62.77
34	Boiled Low-Carb Snack	379.38	3313.00	117.99	296.66	78.86
35	Roasted Low-Carb Dinner	284.74	1390.00	83.24	205.31	55.37
36	Roasted Paleo Breakfast	130.60	1489.00	85.55	215.24	57.33
37	Boiled Vegan Dinner	116.63	2531.00	118.19	296.47	79.21
38	Roasted Paleo Snack	392.68	2334.00	115.86	291.20	77.53
39	Baked Paleo Dinner	177.23	1353.00	112.63	282.27	74.94
40	Raw Vegetarian Snack	161.17	2728.00	122.15	306.41	82.17
41	Roasted Balanced Snack	332.16	2657.00	115.20	288.65	76.75
42	Boiled Balanced Lunch	309.10	2621.00	171.53	428.87	113.84
43	Baked Paleo Breakfast	211.58	2174.00	63.98	162.37	42.89
44	Fried Paleo Snack	240.22	1839.00	85.89	217.65	58.01
45	Steamed Balanced Lunch	315.25	1549.00	109.75	274.39	73.35
46	Baked Vegetarian Dinner	143.15	1446.00	98.22	247.09	66.16
47	Grilled Paleo Breakfast	146.05	2285.00	100.12	251.88	66.98
48	Steamed Vegan Lunch	423.53	1648.00	72.16	178.89	48.06
49	Steamed Balanced Dinner	467.17	2268.00	125.01	312.47	83.31
50	Baked Balanced Lunch	433.09	1771.00	87.44	220.02	58.56
51	Fried Vegan Breakfast	343.83	1242.00	113.61	282.80	75.84
52	Boiled Balanced Dinner	108.68	2558.00	163.87	410.38	109.15
53	Steamed Vegan Dinner	392.99	2956.00	122.84	306.96	81.67
54	Baked Balanced Snack	327.28	1861.00	119.65	298.86	80.16
55	Steamed Balanced Snack	491.62	1615.00	81.36	201.97	54.63
56	Grilled Vegan Breakfast	205.51	1995.00	101.90	254.78	68.03
57	Boiled Keto Snack	401.47	2502.00	109.74	276.79	73.73
58	Raw Keto Lunch	416.48	2466.00	99.54	250.06	66.37
59	Roasted Low-Carb Breakfast	239.06	1433.00	83.47	208.63	54.99
60	Raw Vegan Snack	273.04	1410.00	118.76	295.15	79.09
61	Baked Keto Lunch	295.27	1857.00	86.76	217.52	58.54
62	Grilled Vegan Snack	331.80	1891.00	76.31	190.36	50.80
63	Steamed Paleo Breakfast	211.02	3376.00	93.24	233.71	61.85
64	Roasted Vegetarian Snack	396.65	1760.00	119.17	296.40	79.57
65	Roasted Vegan Snack	222.77	2327.00	106.58	265.42	71.22
66	Raw Paleo Lunch	289.93	2204.00	83.89	207.92	56.62
67	Boiled Vegetarian Snack	208.38	1686.00	86.97	218.11	57.62
68	Grilled Paleo Dinner	440.52	1625.00	116.97	294.52	78.33
69	Fried Balanced Snack	299.74	2877.00	121.46	303.62	81.55
70	Roasted Keto Snack	465.82	1264.00	111.49	275.13	74.23
71	Boiled Vegetarian Breakfast	364.25	2062.00	88.29	218.96	58.24
72	Baked Balanced Breakfast	496.80	1524.00	94.96	237.92	62.69
73	Raw Keto Dinner	152.40	1946.00	92.08	231.65	61.08
74	Boiled Paleo Lunch	304.00	1252.00	79.89	201.46	53.95
75	Grilled Low-Carb Snack	370.22	1372.00	87.46	219.37	58.36
76	Baked Paleo Lunch	208.07	1688.00	82.80	208.82	55.86
77	Boiled Low-Carb Breakfast	457.51	1231.00	124.84	312.49	83.15
78	Steamed Vegan Snack	446.80	1920.00	101.94	256.16	68.39
79	Steamed Vegetarian Lunch	254.27	1807.00	122.86	308.94	82.31
80	Roasted Vegetarian Dinner	207.58	2633.00	114.39	285.22	76.12
81	Boiled Vegan Breakfast	386.82	1346.00	99.43	247.43	66.25
82	Raw Vegan Breakfast	467.87	1620.00	79.67	197.25	52.71
83	Steamed Vegetarian Breakfast	339.06	1689.00	122.10	302.69	80.96
84	Baked Low-Carb Dinner	401.23	2403.00	109.40	276.43	73.46
85	Baked Low-Carb Breakfast	223.84	2220.00	78.38	194.99	51.54
86	Boiled Paleo Dinner	151.66	3011.00	112.18	284.57	75.28
87	Roasted Low-Carb Snack	415.57	1440.00	121.29	302.12	80.75
88	Roasted Keto Dinner	456.83	2638.00	113.15	283.60	75.36
89	Steamed Low-Carb Dinner	122.61	2440.00	125.15	314.61	83.93
90	Boiled Vegetarian Dinner	420.87	2206.00	88.64	222.12	59.16
91	Steamed Low-Carb Snack	462.67	2094.00	80.50	200.77	53.30
92	Fried Keto Snack	472.09	1281.00	68.59	170.94	46.07
93	Steamed Paleo Dinner	376.28	1252.00	71.33	178.08	47.78
94	Roasted Vegan Lunch	383.47	2210.00	73.95	184.84	49.16
95	Grilled Keto Breakfast	283.24	3333.00	96.32	241.12	64.31
96	Boiled Keto Dinner	306.80	1803.00	97.66	246.03	65.39
97	Baked Balanced Dinner	318.49	1343.00	114.97	287.13	76.58
98	Grilled Balanced Lunch	429.08	1649.00	86.76	217.06	57.94
99	Fried Low-Carb Dinner	397.83	1699.00	86.30	213.56	56.79
100	Raw Vegetarian Dinner	117.66	3114.00	80.39	195.87	52.40
101	Baked Keto Dinner	371.69	1438.00	72.16	177.94	47.80
102	Roasted Vegetarian Lunch	395.62	1735.00	85.91	214.40	57.36
103	Steamed Vegetarian Snack	469.49	1179.00	110.51	276.61	73.91
104	Grilled Keto Lunch	460.13	2700.00	112.53	283.04	75.35
105	Raw Balanced Snack	185.94	2540.00	80.41	198.91	53.44
106	Steamed Vegan Breakfast	203.32	2138.00	96.75	244.54	65.33
107	Grilled Paleo Snack	358.08	2151.00	114.16	285.78	76.14
108	Raw Balanced Dinner	330.12	2433.00	81.19	201.34	54.30
109	Grilled Vegetarian Breakfast	367.81	1683.00	118.26	296.89	78.33
110	Steamed Paleo Lunch	437.43	2542.00	65.19	163.19	42.98
111	Boiled Vegetarian Lunch	454.45	2358.00	66.38	169.20	44.85
112	Roasted Balanced Dinner	385.00	2329.00	74.04	185.31	49.32
113	Grilled Vegan Dinner	430.04	2321.00	66.18	164.34	44.55
114	Fried Vegan Dinner	225.61	907.00	120.01	298.37	79.24
115	Fried Paleo Dinner	353.14	1590.00	79.92	198.45	53.19
116	Fried Low-Carb Snack	194.87	1376.00	96.76	242.42	64.39
117	Steamed Keto Breakfast	173.25	1528.00	88.10	220.66	58.41
118	Grilled Balanced Dinner	347.89	2033.00	82.15	206.93	54.78
119	Baked Vegetarian Breakfast	142.42	2858.00	71.87	180.09	48.24
120	Roasted Vegetarian Breakfast	123.99	1578.00	100.12	249.60	66.47
121	Fried Balanced Dinner	225.02	1233.00	106.52	267.02	70.60
122	Boiled Balanced Snack	275.32	1680.00	165.66	414.15	110.51
123	Grilled Balanced Snack	131.16	1759.00	92.60	232.13	61.58
124	Fried Vegetarian Dinner	409.21	2281.00	123.27	306.48	82.46
125	Baked Low-Carb Lunch	332.16	2216.00	76.53	191.14	50.57
126	Raw Vegan Lunch	467.98	1791.00	107.75	269.88	71.92
127	Raw Keto Breakfast	220.77	1823.00	97.94	244.39	65.11
128	Boiled Low-Carb Lunch	398.59	2132.00	109.21	274.63	72.76
129	Fried Keto Dinner	388.59	1696.00	140.32	350.52	93.13
130	Grilled Low-Carb Lunch	120.06	2897.00	114.94	285.00	76.89
131	Boiled Paleo Snack	336.49	2075.00	122.68	304.36	81.50
132	Baked Keto Snack	450.14	1722.00	92.24	231.29	60.96
133	Fried Vegan Snack	298.05	2658.00	62.01	153.48	41.09
134	Fried Paleo Breakfast	189.30	1934.00	82.56	203.59	54.51
135	Boiled Balanced Breakfast	479.07	1595.00	114.79	284.43	76.75
136	Roasted Keto Lunch	431.58	2154.00	101.05	253.55	68.07
137	Fried Balanced Breakfast	411.40	1773.00	162.06	406.53	108.07
138	Steamed Paleo Snack	309.07	1837.00	94.11	240.35	63.88
139	Boiled Low-Carb Dinner	315.08	1766.00	73.74	185.71	49.11
140	Boiled Keto Breakfast	369.66	1489.00	100.29	247.95	66.38
141	Raw Low-Carb Dinner	132.46	3159.00	83.78	210.05	55.66
142	Fried Low-Carb Lunch	401.97	1647.00	98.21	247.66	65.95
143	Grilled Low-Carb Dinner	492.83	2494.00	109.23	270.41	72.00
144	Grilled Vegetarian Lunch	403.13	2178.00	88.71	222.46	59.25
145	Grilled Vegetarian Dinner	338.18	1685.00	88.08	217.88	58.67
146	Grilled Keto Dinner	247.55	1531.00	133.52	332.07	88.44
147	Roasted Vegan Dinner	403.96	1536.00	98.54	247.29	66.07
148	Raw Vegetarian Breakfast	432.32	2281.00	100.95	250.15	67.23
149	Steamed Vegetarian Dinner	187.90	3027.00	96.18	240.46	64.92
150	Raw Low-Carb Lunch	225.05	1972.00	97.90	243.33	65.07
151	Fried Keto Breakfast	265.04	1842.00	77.12	195.21	51.52
152	Roasted Balanced Breakfast	152.55	1855.00	95.14	239.47	63.90
153	Baked Vegetarian Snack	386.26	2231.00	79.02	198.98	52.78
154	Raw Vegetarian Lunch	200.48	1263.00	91.66	229.07	60.72
155	Roasted Paleo Lunch	185.01	1326.00	84.39	212.45	56.46
156	Grilled Vegetarian Snack	126.46	1826.00	126.87	314.24	84.22
157	Raw Vegan Dinner	373.69	2356.00	78.72	194.13	51.17
158	Roasted Vegan Breakfast	288.51	2169.00	161.08	401.27	107.66
159	Fried Balanced Lunch	408.57	2427.00	119.00	299.23	80.25
160	Steamed Balanced Breakfast	497.19	2576.00	82.25	206.59	55.03
161	Raw Keto Snack	395.79	3044.00	158.33	395.09	105.43
162	Steamed Low-Carb Lunch	406.86	2915.00	82.34	205.60	55.34
163	Roasted Keto Breakfast	298.56	1906.00	91.55	229.57	61.65
164	Grilled Balanced Breakfast	170.68	1314.00	115.30	285.06	76.39
165	Fried Vegetarian Snack	215.30	2662.00	109.19	272.63	72.14
166	Raw Low-Carb Breakfast	502.02	1594.00	123.74	311.39	82.62
167	Fried Vegan Lunch	405.96	2130.00	125.82	315.65	83.77
168	Baked Vegan Snack	212.80	2330.00	106.02	267.04	70.61
\.


--
-- Data for Name: meals; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.meals (meal_id, user_id, food_id, meal_date, meal_type, servings, calories_consumed) FROM stdin;
1	1	72	2025-12-07 20:04:54.633941-08		1.00	1524.00
\.


--
-- Data for Name: workouts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.workouts (workout_id, user_id, exercise_id, workout_date, duration_min, calories_burned) FROM stdin;
1	1	2	2025-12-07 20:04:51.208669-08	30.00	357.30
2	1	42	2025-12-07 20:04:53.247767-08	30.00	340.50
\.


--
-- Name: biometrics_biometric_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.biometrics_biometric_id_seq', 1, false);


--
-- Name: exercises_exercise_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.exercises_exercise_id_seq', 55, true);


--
-- Name: foods_food_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.foods_food_id_seq', 168, true);


--
-- Name: meals_meal_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.meals_meal_id_seq', 1, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_user_id_seq', 1, true);


--
-- Name: workouts_workout_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.workouts_workout_id_seq', 2, true);


--
-- PostgreSQL database dump complete
--

\unrestrict jlTmz5LAc4XJKsvFPF4m2gTHYzv6FoAJ2v3cns81b0B4Cigr7A35uo6YscHtoWh

