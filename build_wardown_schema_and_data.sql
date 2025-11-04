-- Rebuild entire "Wardown Park Insurance" schema v23.11
-- This script can be run at any time to rebuild the schemas, tables and data so long as 
-- it is run when you are inside the wardownpark database 


DROP TABLE IF EXISTS policy_system.policy_contact_detail;
DROP TABLE IF EXISTS claims_system.transaction;
DROP TABLE IF EXISTS claims_system.handler;
DROP TABLE IF EXISTS claims_system.financial_exposure;
DROP TABLE IF EXISTS claims_system.contact;
DROP TABLE IF EXISTS claims_system.claim_event;
DROP TABLE IF EXISTS claims_system.claim;
DROP TABLE IF EXISTS claims_system.address;

DROP SCHEMA IF EXISTS policy_system;
DROP SCHEMA IF EXISTS claims_system;



CREATE SCHEMA claims_system;


ALTER SCHEMA claims_system OWNER TO postgres;

--
-- TOC entry 3637 (class 0 OID 0)
-- Dependencies: 6
-- Name: SCHEMA claims_system; Type: COMMENT; Schema: -; Owner: postgres
--

COMMENT ON SCHEMA claims_system IS 'the schema handling claims data for Wardown Park Insurance';


--
-- TOC entry 4 (class 2615 OID 83281)
-- Name: policy_system; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA policy_system;


ALTER SCHEMA policy_system OWNER TO postgres;

--
-- TOC entry 3638 (class 0 OID 0)
-- Dependencies: 4
-- Name: SCHEMA policy_system; Type: COMMENT; Schema: -; Owner: postgres
--

COMMENT ON SCHEMA policy_system IS 'Wardown Park Policy System';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 211 (class 1259 OID 58697)
-- Name: address; Type: TABLE; Schema: claims_system; Owner: postgres
--

CREATE TABLE claims_system.address (
    id integer NOT NULL,
    address character varying(50),
    city character varying(30),
    postcode character varying(30),
    landline character varying(30)
);


ALTER TABLE claims_system.address OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 83277)
-- Name: claim; Type: TABLE; Schema: claims_system; Owner: postgres
--

CREATE TABLE claims_system.claim (
    id integer NOT NULL,
    channel_used character varying(10),
    claim_status character varying(10) NOT NULL,
    claim_opened date,
    claim_closed date,
    loss_date timestamp without time zone,
    peril character varying(30),
    handler_id integer,
    CONSTRAINT claim_channel_used_check CHECK (((channel_used)::text = ANY (ARRAY[('PHONE'::character varying)::text, ('WEBSITE'::character varying)::text, ('APP'::character varying)::text])))
);


ALTER TABLE claims_system.claim OWNER TO postgres;

--
-- TOC entry 212 (class 1259 OID 58709)
-- Name: claim_event; Type: TABLE; Schema: claims_system; Owner: postgres
--

CREATE TABLE claims_system.claim_event (
    id integer NOT NULL,
    driver integer,
    claimant integer,
    policy_holder integer,
    vehicle_reg character varying(20),
    description character varying(50),
    claim_id integer NOT NULL,
    glass_damage_ind character(1),
    hire_car_required_ind character(1),
    salvage_company_instructed_ind character(1),
    repair_company_instructed_ind character(1),
    CONSTRAINT claim_event_glass_damage_ind_check CHECK ((glass_damage_ind = ANY (ARRAY['Y'::bpchar, 'N'::bpchar]))),
    CONSTRAINT claim_event_hire_car_required_ind_check CHECK ((hire_car_required_ind = ANY (ARRAY['Y'::bpchar, 'N'::bpchar]))),
    CONSTRAINT claim_event_repair_company_instructed_ind_check CHECK ((repair_company_instructed_ind = ANY (ARRAY['Y'::bpchar, 'N'::bpchar]))),
    CONSTRAINT claim_event_salvage_company_instructed_ind_check CHECK ((salvage_company_instructed_ind = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])))
);


ALTER TABLE claims_system.claim_event OWNER TO postgres;

--
-- TOC entry 215 (class 1259 OID 66893)
-- Name: contact; Type: TABLE; Schema: claims_system; Owner: postgres
--

CREATE TABLE claims_system.contact (
    id integer NOT NULL,
    first_name character varying(50) NOT NULL,
    last_name character varying(30),
    dob date,
    mobile_num character varying(30),
    address_id integer,
    active_ind character(1),
    email_addr character varying(50),
    contact_type character varying(10),
    CONSTRAINT new_contact_active_ind_check CHECK ((active_ind = ANY (ARRAY['Y'::bpchar, 'N'::bpchar]))),
    CONSTRAINT new_contact_contact_type_check CHECK (((contact_type)::text = ANY (ARRAY[('PRIVATE'::character varying)::text, ('COMMERCIAL'::character varying)::text])))
);


ALTER TABLE claims_system.contact OWNER TO postgres;

--
-- TOC entry 213 (class 1259 OID 58725)
-- Name: financial_exposure; Type: TABLE; Schema: claims_system; Owner: postgres
--

CREATE TABLE claims_system.financial_exposure (
    id integer NOT NULL,
    claim_event_id integer NOT NULL,
    claim_id integer NOT NULL,
    exposure_type character varying(20)
);


ALTER TABLE claims_system.financial_exposure OWNER TO postgres;

--
-- TOC entry 216 (class 1259 OID 75105)
-- Name: handler; Type: TABLE; Schema: claims_system; Owner: postgres
--

CREATE TABLE claims_system.handler (
    id integer NOT NULL,
    first_name character varying(30) NOT NULL,
    last_name character varying(30) NOT NULL,
    phone character varying(30),
    email_addr character varying(100),
    manager_id integer,
    office_location character varying(30)
);


ALTER TABLE claims_system.handler OWNER TO postgres;

--
-- TOC entry 214 (class 1259 OID 58735)
-- Name: transaction; Type: TABLE; Schema: claims_system; Owner: postgres
--

CREATE TABLE claims_system.transaction (
    id integer NOT NULL,
    financial_exposure_id integer NOT NULL,
    cheq_payee integer,
    cheq_date date,
    cheq_description character varying(50),
    cheq_amount numeric
);


ALTER TABLE claims_system.transaction OWNER TO postgres;

--
-- TOC entry 218 (class 1259 OID 83300)
-- Name: policy_contact_detail; Type: TABLE; Schema: policy_system; Owner: postgres
--

CREATE TABLE policy_system.policy_contact_detail (
    id integer NOT NULL,
    firstname character varying(50) NOT NULL,
    lastname character varying(30),
    dob date,
    mobile_num character varying(30),
    address_id integer,
    email_addr character varying(50),
    contact_type character varying(10),
    CONSTRAINT new_contact_contact_type_check CHECK (((contact_type)::text = ANY (ARRAY[('PRIVATE'::character varying)::text, ('COMMERCIAL'::character varying)::text])))
);


ALTER TABLE policy_system.policy_contact_detail OWNER TO postgres;

--
-- TOC entry 3622 (class 0 OID 58697)
-- Dependencies: 211
-- Data for Name: address; Type: TABLE DATA; Schema: claims_system; Owner: postgres
--

INSERT INTO claims_system.address VALUES (400, '889-8187 Varius Road', 'Menai Bridge', '693477', '1-247-831-6285');
INSERT INTO claims_system.address VALUES (401, '7861 Metus. Av.', 'Banchory', '445708', '(118) 875-6215');
INSERT INTO claims_system.address VALUES (402, 'Ap #418-4963 Quis Rd.', 'Ambleside', '604254', '(547) 639-5671');
INSERT INTO claims_system.address VALUES (403, '712-7847 Eget Av.', 'Walsall', '415213', '(554) 875-1684');
INSERT INTO claims_system.address VALUES (404, '807-639 Non, Ave', 'Macduff', '181882', '1-241-244-5184');
INSERT INTO claims_system.address VALUES (405, '989-9132 Rutrum Ave', 'Barry', '613371', '(130) 821-5321');
INSERT INTO claims_system.address VALUES (406, 'Ap #778-4118 Diam. Av.', 'Warrington', '693338', '1-781-255-6988');
INSERT INTO claims_system.address VALUES (407, 'Ap #506-250 Non Ave', 'Chester', '666808', '(753) 612-3922');
INSERT INTO claims_system.address VALUES (408, '465-4171 Praesent Avenue', 'Aylesbury', '635453', '1-853-586-4201');
INSERT INTO claims_system.address VALUES (409, '1818 Sapien St.', 'Kirkintilloch', '636916', '1-281-110-4541');
INSERT INTO claims_system.address VALUES (410, '249-7874 Vitae, Road', 'Dolgellau', '242225', '1-998-623-5329');
INSERT INTO claims_system.address VALUES (411, 'Ap #801-3299 Placerat Street', 'Campbeltown', '654321', '(457) 637-6732');
INSERT INTO claims_system.address VALUES (412, '276-7272 Enim Av.', 'Cheltenham', '172020', '1-189-205-1254');
INSERT INTO claims_system.address VALUES (413, 'Ap #222-667 Metus. Street', 'Cromer', '636826', '(804) 538-6583');
INSERT INTO claims_system.address VALUES (414, 'P.O. Box 376, 5053 Nascetur Avenue', 'Helensburgh', '238472', '(517) 296-5368');
INSERT INTO claims_system.address VALUES (415, 'P.O. Box 483, 5396 Et Rd.', 'Lancaster', '171650', '(387) 347-1460');
INSERT INTO claims_system.address VALUES (416, '266-509 Egestas Avenue', 'Wick', '393557', '1-135-564-2695');
INSERT INTO claims_system.address VALUES (417, '426-5386 Ut Road', 'Nairn', '634215', '(646) 878-6878');
INSERT INTO claims_system.address VALUES (418, 'P.O. Box 462, 8344 In Street', 'Banbury', '248203', '1-983-281-4472');
INSERT INTO claims_system.address VALUES (419, '412-6362 Cras Road', 'Newtown', '455723', '(468) 790-7853');
INSERT INTO claims_system.address VALUES (420, '255 At, Ave', 'Henley-on-Thames', '641830', '(265) 859-5387');
INSERT INTO claims_system.address VALUES (421, '291-6853 Eget Rd.', 'Worthing', '154207', '1-506-203-4303');
INSERT INTO claims_system.address VALUES (422, 'Ap #140-9692 Convallis Rd.', 'Bolton', '196681', '(437) 867-0687');
INSERT INTO claims_system.address VALUES (423, '983-5749 Sem Rd.', 'Paignton', '627497', '(221) 231-3282');
INSERT INTO claims_system.address VALUES (424, '690-7111 At, Street', 'Pembroke', '303896', '1-363-692-1408');
INSERT INTO claims_system.address VALUES (425, 'Ap #552-7007 Phasellus Av.', 'Selkirk', '154718', '1-423-759-4553');
INSERT INTO claims_system.address VALUES (426, '1959 Nibh St.', 'Newcastle-upon-Tyne', '432502', '1-557-648-3760');
INSERT INTO claims_system.address VALUES (427, '279-318 Felis Avenue', 'Carmarthen', '605272', '(277) 794-7897');
INSERT INTO claims_system.address VALUES (428, '1492 Tincidunt Av.', 'Windermere', '3951881', '1-804-523-6398');
INSERT INTO claims_system.address VALUES (429, '624-8827 In Street', 'Loughborough', '392128', '1-489-426-3301');
INSERT INTO claims_system.address VALUES (430, 'P.O. Box 337, 6783 In St.', 'Mansfield', '686984', '1-554-378-0334');
INSERT INTO claims_system.address VALUES (431, '157-7543 Nulla Avenue', 'Southend', '161462', '(656) 867-0965');
INSERT INTO claims_system.address VALUES (432, '241-1062 Odio Ave', 'Dornoch', '414067', '1-302-585-7357');
INSERT INTO claims_system.address VALUES (433, 'P.O. Box 840, 5518 Nunc Ave', 'Uppingham. Cottesmore', '440547', '(204) 725-7507');
INSERT INTO claims_system.address VALUES (434, '7933 Nec Rd.', 'Kinross', '398947', '(604) 338-0552');
INSERT INTO claims_system.address VALUES (435, '736-5145 Nunc Rd.', 'Chepstow', '399787', '(675) 143-0537');
INSERT INTO claims_system.address VALUES (436, 'Ap #112-5003 A Avenue', 'Sherborne', '188806', '(491) 256-0091');
INSERT INTO claims_system.address VALUES (437, '883 Sit Avenue', 'Gretna', '641685', '(227) 264-6305');
INSERT INTO claims_system.address VALUES (438, 'Ap #282-6288 Cras Ave', 'Lanark', '101462', '(255) 501-5261');
INSERT INTO claims_system.address VALUES (439, '5095 Arcu Ave', 'Clackmannan', '456778', '1-651-745-6423');
INSERT INTO claims_system.address VALUES (440, 'Ap #161-1265 Laoreet Avenue', 'Haddington', '3971343', '(475) 532-7873');
INSERT INTO claims_system.address VALUES (441, 'Ap #155-8118 Egestas St.', 'Peterhead', '183326', '(636) 751-3730');
INSERT INTO claims_system.address VALUES (442, 'Ap #914-4199 Ultrices Ave', 'Tullibody', '193214', '(293) 599-0678');
INSERT INTO claims_system.address VALUES (443, 'P.O. Box 346, 6926 Hendrerit St.', 'Kettering', '665919', '(344) 642-7672');
INSERT INTO claims_system.address VALUES (444, '156-3290 Phasellus Rd.', 'Wrexham', '665975', '(631) 794-8417');
INSERT INTO claims_system.address VALUES (445, '602 Lacus Ave', 'Ferness', '632562', '(369) 766-6854');
INSERT INTO claims_system.address VALUES (446, 'P.O. Box 530, 3413 Integer Rd.', 'Cardigan', '187989', '1-901-577-5213');
INSERT INTO claims_system.address VALUES (447, 'Ap #725-1701 Nonummy. Avenue', 'Rattray', '645735', '(586) 346-6484');
INSERT INTO claims_system.address VALUES (448, 'Ap #484-7423 Tellus, St.', 'Galashiels', '154667', '(631) 776-6634');
INSERT INTO claims_system.address VALUES (449, 'Ap #981-4401 Maecenas Ave', 'Baltasound', '237311', '1-891-462-2805');
INSERT INTO claims_system.address VALUES (450, 'Ap #822-379 Justo St.', 'Haverhill', '300792', '(916) 255-1416');
INSERT INTO claims_system.address VALUES (451, 'Ap #925-5250 Laoreet Ave', 'Cupar', '120789', '1-202-598-5871');
INSERT INTO claims_system.address VALUES (452, '281-4213 Metus. Ave', 'Oakham', '241725', '(286) 264-8707');
INSERT INTO claims_system.address VALUES (453, 'P.O. Box 174, 3645 Leo. St.', 'Aylesbury', '165387', '(484) 461-1841');
INSERT INTO claims_system.address VALUES (454, 'Ap #263-5302 Nulla. St.', 'Workington', '460838', '1-867-251-4217');
INSERT INTO claims_system.address VALUES (455, 'Ap #262-4465 Lectus Street', 'Poole', '455383', '(644) 968-6385');
INSERT INTO claims_system.address VALUES (456, 'Ap #273-6254 Libero Road', 'Glastonbury', '626488', '1-990-848-3352');
INSERT INTO claims_system.address VALUES (457, 'Ap #810-572 Risus Ave', 'Milnathort', '600943', '(638) 613-2036');
INSERT INTO claims_system.address VALUES (458, 'Ap #289-7882 Faucibus. Rd.', 'Stornaway', '301012', '1-456-730-3662');
INSERT INTO claims_system.address VALUES (459, 'Ap #223-3426 In Av.', 'Bournemouth', '188231', '(876) 261-6933');
INSERT INTO claims_system.address VALUES (460, 'Ap #233-7773 Suscipit, St.', 'Cupar', '155565', '(614) 524-3717');
INSERT INTO claims_system.address VALUES (461, 'P.O. Box 627, 5308 Et, Road', 'Thame', '653655', '(329) 335-4536');
INSERT INTO claims_system.address VALUES (462, 'Ap #532-6387 Egestas. Street', 'Stafford', '636618', '1-209-663-3684');
INSERT INTO claims_system.address VALUES (463, '706-7543 Mollis Ave', 'Ludlow', '171168', '1-887-740-8023');
INSERT INTO claims_system.address VALUES (464, 'Ap #892-9008 Semper Road', 'Huntley', '392328', '1-253-188-2804');
INSERT INTO claims_system.address VALUES (465, '3590 Ut, Av.', 'Runcorn', '170421', '(388) 786-7807');
INSERT INTO claims_system.address VALUES (466, 'Ap #530-9481 Ut Av.', 'Kilsyth', '3966936', '1-711-753-5211');
INSERT INTO claims_system.address VALUES (467, 'Ap #589-755 Euismod Rd.', 'Bridgend', '390755', '1-225-795-3571');
INSERT INTO claims_system.address VALUES (468, 'Ap #436-2642 Sagittis St.', 'Newport', '694617', '(536) 687-9395');
INSERT INTO claims_system.address VALUES (469, 'Ap #953-2909 Integer Ave', 'Swansea', '675664', '(248) 716-4811');
INSERT INTO claims_system.address VALUES (470, '377-8466 Amet, Street', 'Torquay', '411833', '(895) 970-6668');
INSERT INTO claims_system.address VALUES (471, 'P.O. Box 771, 4011 Cum Road', 'Devizes', '443413', '(646) 925-7815');
INSERT INTO claims_system.address VALUES (472, 'P.O. Box 267, 2238 Praesent Road', 'Wolverhampton', '693297', '1-423-498-1312');
INSERT INTO claims_system.address VALUES (473, 'Ap #180-2517 Nisl. Road', 'Alloa', '393988', '1-927-693-1839');
INSERT INTO claims_system.address VALUES (474, '786-8833 Orci, St.', 'Keith', '188010', '(124) 159-3877');
INSERT INTO claims_system.address VALUES (475, 'Ap #115-3000 Luctus Av.', 'Driffield', '402918', '1-342-631-2802');
INSERT INTO claims_system.address VALUES (476, '964-9803 Proin Street', 'Keswick', '194612', '(367) 676-5352');
INSERT INTO claims_system.address VALUES (477, '934-9722 Cum Avenue', 'Clackmannan', '676340', '1-436-118-2121');
INSERT INTO claims_system.address VALUES (478, 'P.O. Box 683, 6406 Diam Ave', 'Kelso', '664256', '1-385-937-2168');
INSERT INTO claims_system.address VALUES (479, 'Ap #259-3964 Turpis Street', 'Kidderminster', '392944', '1-117-466-7036');
INSERT INTO claims_system.address VALUES (480, 'P.O. Box 936, 6887 Amet Street', 'Hatfield', '172671', '1-724-345-4317');
INSERT INTO claims_system.address VALUES (481, '1180 Donec Rd.', 'Rhyl', '141589', '1-231-748-1759');
INSERT INTO claims_system.address VALUES (482, 'P.O. Box 198, 6126 Vulputate Avenue', 'Coldstream', '416688', '1-935-211-5312');
INSERT INTO claims_system.address VALUES (483, 'Ap #857-8547 Inceptos St.', 'Penzance', '652330', '(346) 181-7361');
INSERT INTO claims_system.address VALUES (484, 'Ap #376-6940 Sed Avenue', 'Sherborne', '345393', '1-679-884-7583');
INSERT INTO claims_system.address VALUES (485, 'P.O. Box 693, 9533 Est, St.', 'Birmingham', '3950145', '1-311-464-4685');
INSERT INTO claims_system.address VALUES (486, '419-7241 Tempor St.', 'Cupar', '164359', '1-263-287-5149');
INSERT INTO claims_system.address VALUES (487, '685-1056 Placerat St.', 'Peterhead', '665448', '(244) 932-6101');
INSERT INTO claims_system.address VALUES (488, 'P.O. Box 761, 6279 Est, Ave', 'Helensburgh', '306471', '1-550-644-3327');
INSERT INTO claims_system.address VALUES (489, '303 Vel Rd.', 'Devizes', '172557', '(831) 626-5124');
INSERT INTO claims_system.address VALUES (490, 'Ap #653-9766 Tempus Av.', 'Lerwick', '142739', '(771) 789-5371');
INSERT INTO claims_system.address VALUES (491, 'Ap #971-9388 Accumsan Avenue', 'Amlwch', '144282', '1-934-620-4547');
INSERT INTO claims_system.address VALUES (492, 'P.O. Box 159, 1917 Mauris St.', 'Eastbourne', '605262', '1-311-749-7541');
INSERT INTO claims_system.address VALUES (493, '1763 Curabitur Rd.', 'Aylesbury', '3951135', '(235) 617-5507');
INSERT INTO claims_system.address VALUES (494, 'Ap #347-6302 Auctor Avenue', 'Whithorn', '214557', '1-500-430-5732');
INSERT INTO claims_system.address VALUES (495, 'P.O. Box 877, 3744 Fusce Ave', 'Hawick', '242217', '1-476-534-6815');
INSERT INTO claims_system.address VALUES (496, '355 Feugiat St.', 'Stourbridge', '174776', '(489) 322-2465');
INSERT INTO claims_system.address VALUES (497, '163-7145 Conubia Road', 'Wick', '190478', '(853) 371-4074');
INSERT INTO claims_system.address VALUES (498, 'P.O. Box 248, 2586 Egestas St.', 'Fochabers', '626124', '1-264-727-5559');
INSERT INTO claims_system.address VALUES (499, 'P.O. Box 651, 2884 Ipsum Av.', 'King''s Lynn', '432663', '(658) 646-7850');
INSERT INTO claims_system.address VALUES (500, '814-9906 Aliquet Avenue', 'Knighton', '214668', '1-841-674-1620');
INSERT INTO claims_system.address VALUES (501, 'Ap #198-8373 Penatibus Rd.', 'Whitby', '641908', '1-408-850-9271');
INSERT INTO claims_system.address VALUES (502, '9409 Felis Street', 'Cheltenham', '601182', '(883) 765-1158');
INSERT INTO claims_system.address VALUES (503, 'Ap #841-3061 Tincidunt St.', 'Lampeter', '461611', '(534) 436-9048');
INSERT INTO claims_system.address VALUES (504, 'P.O. Box 676, 1014 Amet St.', 'Halesowen', '443682', NULL);
INSERT INTO claims_system.address VALUES (505, 'P.O. Box 473, 1298 Velit Rd.', 'Wallasey', '216823', '1-891-351-0526');
INSERT INTO claims_system.address VALUES (506, 'Ap #481-8644 Felis, Rd.', 'Selkirk', '151753', '(806) 235-2364');
INSERT INTO claims_system.address VALUES (507, 'Ap #828-3358 Nunc St.', 'Cumbernauld', '154313', '1-529-237-5557');
INSERT INTO claims_system.address VALUES (508, '377-1035 Mattis Ave', 'Newbury', '171353', '(745) 768-0014');
INSERT INTO claims_system.address VALUES (509, 'Ap #437-4793 Lorem, Street', 'Whithorn', '154276', '1-334-936-3176');
INSERT INTO claims_system.address VALUES (510, '378-1074 Lectus Road', 'Selkirk', '3966644', '1-357-798-4338');
INSERT INTO claims_system.address VALUES (511, 'Ap #808-2027 Senectus Road', 'Clackmannan', '188312', '(266) 894-8114');
INSERT INTO claims_system.address VALUES (512, 'Ap #575-8986 Eget Ave', 'Newport', '154873', '(957) 554-2762');
INSERT INTO claims_system.address VALUES (513, '3878 Est, Rd.', 'Leicester', '606687', '1-648-624-5588');
INSERT INTO claims_system.address VALUES (514, 'Ap #219-2118 Tellus Road', 'Wigtown', '699654', '(522) 372-2124');
INSERT INTO claims_system.address VALUES (515, 'Ap #293-336 Dolor Av.', 'Coldstream', '432666', '1-674-202-5928');
INSERT INTO claims_system.address VALUES (516, '561-3024 Elit. St.', 'Alexandria', '182436', '1-560-795-2275');
INSERT INTO claims_system.address VALUES (517, '108-2856 Vel, Road', 'Cardigan', '666040', '1-328-831-5776');
INSERT INTO claims_system.address VALUES (518, 'Ap #436-7367 Non, St.', 'Bodmin', '181281', '1-217-442-2314');
INSERT INTO claims_system.address VALUES (519, 'Ap #381-3449 Id Av.', 'Horsham', '140250', '1-683-735-9192');
INSERT INTO claims_system.address VALUES (520, '613-5183 Laoreet Rd.', 'Tranent', '150401', '(577) 153-3585');
INSERT INTO claims_system.address VALUES (521, 'Ap #737-8892 Duis St.', 'Swadlincote', '666311', '1-796-465-9362');
INSERT INTO claims_system.address VALUES (522, '120-6196 Scelerisque Ave', 'Kilwinning', '686342', '(721) 547-1164');
INSERT INTO claims_system.address VALUES (523, '888-9539 Sem Ave', 'Brighton', '215084', '1-922-111-2378');
INSERT INTO claims_system.address VALUES (524, 'Ap #186-2770 Duis St.', 'St. Ives', '601254', '(352) 324-5403');
INSERT INTO claims_system.address VALUES (525, '898-2182 Penatibus St.', 'Warwick', '188087', '(740) 884-6821');
INSERT INTO claims_system.address VALUES (526, 'P.O. Box 964, 1220 Neque Rd.', 'Carmarthen', '214824', '1-389-492-7248');
INSERT INTO claims_system.address VALUES (527, '6009 Suspendisse Avenue', 'Hertford', '443595', '(421) 256-4623');
INSERT INTO claims_system.address VALUES (528, '971-1031 Enim, St.', 'Carmarthen', '457117', '1-654-492-5641');
INSERT INTO claims_system.address VALUES (529, 'Ap #702-7402 Lectus. Avenue', 'Linlithgow', '416583', '(717) 286-1539');
INSERT INTO claims_system.address VALUES (530, 'Ap #253-8898 In Ave', 'Yaxley', '675961', '1-455-862-3442');
INSERT INTO claims_system.address VALUES (531, '373-5310 Vel Road', 'Weymouth', '300202', '1-274-562-7814');
INSERT INTO claims_system.address VALUES (532, '945-6493 A St.', 'Kirkwall', '693641', '1-722-532-7820');
INSERT INTO claims_system.address VALUES (533, '880-2062 Fermentum Av.', 'Thurso', '161806', '(863) 130-9965');
INSERT INTO claims_system.address VALUES (534, 'Ap #534-8721 Ullamcorper Rd.', 'Stratford-upon-Avon', '3946031', NULL);
INSERT INTO claims_system.address VALUES (535, '825-9996 Amet, Street', 'Melrose', '444777', '1-935-852-2470');
INSERT INTO claims_system.address VALUES (536, '870-3755 Magna Road', 'Halesowen', '626025', '1-681-255-6013');
INSERT INTO claims_system.address VALUES (537, 'Ap #987-5002 Ultricies Street', 'Llangollen', '216521', '(529) 796-2738');
INSERT INTO claims_system.address VALUES (538, 'Ap #646-8929 Eget Rd.', 'Caerphilly', '874942', '1-726-655-8156');
INSERT INTO claims_system.address VALUES (539, '4857 Ultricies Street', 'Derby', '238752', '1-604-545-5623');
INSERT INTO claims_system.address VALUES (540, 'P.O. Box 399, 1977 Lacinia Street', 'Selkirk', '307467', '(558) 542-8321');
INSERT INTO claims_system.address VALUES (541, '4174 Feugiat Road', 'Marlborough', '237221', '1-615-189-3732');
INSERT INTO claims_system.address VALUES (542, '982-8617 Mauris Rd.', 'Marlborough', '188378', '1-894-876-3668');
INSERT INTO claims_system.address VALUES (543, '1303 Convallis St.', 'Llandovery', '160781', '1-800-905-4006');
INSERT INTO claims_system.address VALUES (544, '6438 Porttitor Road', 'New Radnor', '605391', '1-851-138-8435');
INSERT INTO claims_system.address VALUES (545, '144-2877 Pellentesque. Av.', 'Talgarth', '195611', '1-968-755-9877');
INSERT INTO claims_system.address VALUES (546, 'Ap #806-8630 Non Rd.', 'Pitlochry', '391517', '1-238-663-5337');
INSERT INTO claims_system.address VALUES (547, '393-4345 Sodales Avenue', 'Clackmannan', '441552', '(530) 591-4131');
INSERT INTO claims_system.address VALUES (548, 'P.O. Box 423, 2853 Mauris St.', 'Winchester', '188712', '1-875-511-3559');
INSERT INTO claims_system.address VALUES (549, '2097 Aliquam Road', 'Tavistock', '611401', '1-698-674-7252');
INSERT INTO claims_system.address VALUES (550, '299 Rabiam Road', 'Manchester', '06032006', '1-676-678-3624');
INSERT INTO claims_system.address VALUES (551, '565 Hamsha Ave', 'Northampton', '06032776', '1-676-6323-3624');
INSERT INTO claims_system.address VALUES (552, '2020 Window Ave', 'Luton', '06032776', NULL);
INSERT INTO claims_system.address VALUES (553, '4563 Acton Ave', 'Act Town', '29347644', '1-676-234-3624');
INSERT INTO claims_system.address VALUES (554, '5633 Vroom Lane', 'Smoketown', '48392', '1-676-432-5645');


--
-- TOC entry 3628 (class 0 OID 83277)
-- Dependencies: 217
-- Data for Name: claim; Type: TABLE DATA; Schema: claims_system; Owner: postgres
--

INSERT INTO claims_system.claim VALUES (1051, 'PHONE', 'CLOSED', '2022-01-02', '2022-03-01', '2022-02-07 08:42:04.832087', 'THEFT', 921);
INSERT INTO claims_system.claim VALUES (1037, 'APP', 'OPEN', '2022-01-09', NULL, '2021-08-21 11:13:08.117815', 'COLLISION', 906);
INSERT INTO claims_system.claim VALUES (1034, 'WEBSITE', 'OPEN', '2022-02-02', NULL, '2022-02-02 05:18:47.152174', 'COLLISION', 930);
INSERT INTO claims_system.claim VALUES (1035, 'WEBSITE', 'OPEN', '2022-02-03', NULL, '2022-02-01 07:28:50.451581', 'COLLISION', 921);
INSERT INTO claims_system.claim VALUES (1036, 'WEBSITE', 'OPEN', '2022-02-04', NULL, '2022-02-04 08:25:07.071999', 'COLLISION', 916);
INSERT INTO claims_system.claim VALUES (1001, 'PHONE', 'CLOSED', '2022-01-01', '2022-01-19', '2022-01-01 09:54:12.811703', 'COLLISION', 912);
INSERT INTO claims_system.claim VALUES (1002, 'PHONE', 'CLOSED', '2022-01-02', '2022-04-11', '2022-01-02 04:11:43.068161', 'COLLISION', 917);
INSERT INTO claims_system.claim VALUES (1003, 'PHONE', 'CLOSED', '2022-01-03', '2022-03-01', '2022-01-01 06:01:12.945126', 'COLLISION', 923);
INSERT INTO claims_system.claim VALUES (1004, 'WEBSITE', 'CLOSED', '2022-01-04', '2022-01-23', '2022-01-03 12:07:37.376932', 'COLLISION', 930);
INSERT INTO claims_system.claim VALUES (1005, 'WEBSITE', 'CLOSED', '2022-01-05', '2022-01-26', '2022-01-05 02:22:27.735491', 'COLLISION', 921);
INSERT INTO claims_system.claim VALUES (1006, 'WEBSITE', 'CLOSED', '2022-01-06', '2022-03-24', '2022-01-05 13:27:39.034654', 'COLLISION', 916);
INSERT INTO claims_system.claim VALUES (1007, 'APP', 'CLOSED', '2022-01-07', '2022-04-02', '2022-01-07 12:49:10.908057', 'COLLISION', 906);
INSERT INTO claims_system.claim VALUES (1008, 'APP', 'CLOSED', '2022-01-08', '2022-01-28', '2022-01-06 01:34:15.151134', 'COLLISION', 918);
INSERT INTO claims_system.claim VALUES (1009, 'APP', 'CLOSED', '2022-01-09', '2022-02-03', '2022-01-08 11:18:56.011877', 'COLLISION', 903);
INSERT INTO claims_system.claim VALUES (1010, 'PHONE', 'CLOSED', '2022-01-10', '2022-01-18', '2022-01-08 03:13:38.205012', 'COLLISION', 924);
INSERT INTO claims_system.claim VALUES (1011, 'PHONE', 'CLOSED', '2022-01-11', '2022-02-11', '2022-01-10 13:02:20.215034', 'COLLISION', 907);
INSERT INTO claims_system.claim VALUES (1012, 'PHONE', 'CLOSED', '2022-01-12', '2022-03-04', '2022-01-11 09:44:59.754842', 'COLLISION', 919);
INSERT INTO claims_system.claim VALUES (1013, 'WEBSITE', 'CLOSED', '2022-01-13', '2022-03-21', '2022-01-11 03:40:34.970757', 'THEFT', 901);
INSERT INTO claims_system.claim VALUES (1014, 'WEBSITE', 'CLOSED', '2022-01-14', '2022-03-08', '2022-01-14 08:33:30.576949', 'THEFT', 915);
INSERT INTO claims_system.claim VALUES (1015, 'WEBSITE', 'CLOSED', '2022-01-15', '2022-03-17', '2022-01-14 10:29:55.820639', 'THEFT', 918);
INSERT INTO claims_system.claim VALUES (1016, 'APP', 'CLOSED', '2022-01-16', '2022-04-22', '2022-01-16 02:20:22.26306', 'THEFT', 908);
INSERT INTO claims_system.claim VALUES (1017, 'APP', 'CLOSED', '2022-01-17', '2022-02-05', '2022-01-15 06:22:13.855618', 'THEFT', 905);
INSERT INTO claims_system.claim VALUES (1018, 'APP', 'CLOSED', '2022-01-18', '2022-02-05', '2022-01-17 01:02:23.912353', 'THEFT', 913);
INSERT INTO claims_system.claim VALUES (1019, 'PHONE', 'CLOSED', '2022-01-19', '2022-02-13', '2022-01-19 08:41:24.610419', 'THEFT', 914);
INSERT INTO claims_system.claim VALUES (1020, 'PHONE', 'CLOSED', '2022-01-20', '2022-02-03', '2022-01-18 00:18:45.832263', 'THEFT', 905);
INSERT INTO claims_system.claim VALUES (1021, 'PHONE', 'CLOSED', '2022-01-21', '2022-04-11', '2022-01-20 01:19:59.672509', 'THEFT', 921);
INSERT INTO claims_system.claim VALUES (1022, 'WEBSITE', 'CLOSED', '2022-01-22', '2022-02-21', '2022-01-21 04:44:42.569955', 'THEFT', 919);
INSERT INTO claims_system.claim VALUES (1023, 'WEBSITE', 'CLOSED', '2022-01-23', '2022-03-17', '2022-01-23 02:40:43.211199', 'THEFT', 905);
INSERT INTO claims_system.claim VALUES (1025, 'APP', 'CLOSED', '2022-01-24', '2022-03-11', '2022-01-24 10:52:18.845137', 'VANDALISM', 909);
INSERT INTO claims_system.claim VALUES (1026, 'APP', 'CLOSED', '2022-01-25', '2022-02-23', '2022-01-23 08:45:24.483389', 'VANDALISM', 927);
INSERT INTO claims_system.claim VALUES (1027, 'APP', 'CLOSED', '2022-01-26', '2022-04-03', '2022-01-25 12:31:44.792828', 'VANDALISM', 907);
INSERT INTO claims_system.claim VALUES (1028, 'PHONE', 'CLOSED', '2022-01-27', '2022-04-23', '2022-01-27 01:10:10.087556', 'VANDALISM', 919);
INSERT INTO claims_system.claim VALUES (1029, 'PHONE', 'CLOSED', '2022-01-28', '2022-03-25', '2022-01-28 01:49:35.140866', 'VANDALISM', 912);
INSERT INTO claims_system.claim VALUES (1030, 'PHONE', 'CLOSED', '2022-01-29', '2022-04-04', '2022-01-27 01:16:10.323488', 'VANDALISM', 901);
INSERT INTO claims_system.claim VALUES (1032, 'PHONE', 'CLOSED', '2022-01-31', '2022-03-22', '2022-01-29 00:04:10.608654', 'COLLISION', 917);
INSERT INTO claims_system.claim VALUES (1033, 'PHONE', 'CLOSED', '2022-02-01', '2022-03-26', '2022-02-01 04:11:53.396662', 'COLLISION', 923);
INSERT INTO claims_system.claim VALUES (1043, 'WEBSITE', 'CLOSED', '2022-02-05', '2022-02-24', '2022-02-04 09:13:25.126259', 'THEFT', 901);
INSERT INTO claims_system.claim VALUES (1044, 'WEBSITE', 'CLOSED', '2022-02-06', '2022-02-20', '2022-02-06 01:53:57.067183', 'THEFT', 915);
INSERT INTO claims_system.claim VALUES (1045, 'WEBSITE', 'CLOSED', '2022-02-07', '2022-03-20', '2022-02-07 11:49:02.37498', 'THEFT', 918);
INSERT INTO claims_system.claim VALUES (1046, 'APP', 'CLOSED', '2022-01-06', '2022-01-26', '2022-01-05 11:31:28.521537', 'THEFT', 908);
INSERT INTO claims_system.claim VALUES (1047, 'APP', 'CLOSED', '2022-01-07', '2022-01-27', '2022-01-07 08:09:16.288446', 'THEFT', 905);
INSERT INTO claims_system.claim VALUES (1048, 'APP', 'CLOSED', '2022-01-08', '2022-01-28', '2022-01-08 07:00:50.411395', 'THEFT', 913);
INSERT INTO claims_system.claim VALUES (1055, 'APP', 'CLOSED', '2022-01-09', '2022-01-29', '2022-01-09 02:14:56.416667', 'VANDALISM', 909);
INSERT INTO claims_system.claim VALUES (1056, 'APP', 'CLOSED', '2022-01-10', '2022-01-30', '2022-01-08 02:11:42.849422', 'VANDALISM', 927);
INSERT INTO claims_system.claim VALUES (1057, 'APP', 'CLOSED', '2022-01-11', '2022-01-31', '2022-01-11 09:08:07.020312', 'VANDALISM', 907);
INSERT INTO claims_system.claim VALUES (1058, 'PHONE', 'CLOSED', '2022-01-12', '2022-02-01', '2022-01-11 10:49:36.103144', 'VANDALISM', 919);
INSERT INTO claims_system.claim VALUES (1059, 'PHONE', 'CLOSED', '2022-01-13', '2022-02-02', '2022-01-12 04:32:05.882791', 'VANDALISM', 912);
INSERT INTO claims_system.claim VALUES (1060, 'PHONE', 'CLOSED', '2022-01-14', '2022-02-03', '2022-01-12 01:55:22.569559', 'VANDALISM', 901);
INSERT INTO claims_system.claim VALUES (1052, 'WEBSITE', 'CLOSED', '2022-01-01', '2022-01-23', '2021-12-25 06:47:17.369906', 'THEFT', 919);
INSERT INTO claims_system.claim VALUES (1053, 'WEBSITE', 'CLOSED', '2022-01-08', '2022-02-11', '2022-01-01 03:47:32.492009', 'THEFT', 905);
INSERT INTO claims_system.claim VALUES (1054, 'WEBSITE', 'CLOSED', '2022-01-09', '2022-01-18', '2021-12-19 08:16:03.713332', 'THEFT', 918);
INSERT INTO claims_system.claim VALUES (1031, 'PHONE', 'CLOSED', '2022-01-30', '2022-02-21', '2022-01-27 04:34:27.986177', 'COLLISION', 912);
INSERT INTO claims_system.claim VALUES (1024, 'WEBSITE', 'CLOSED', '2022-01-09', '2022-03-04', '2021-12-26 11:18:23.009493', 'THEFT', 918);
INSERT INTO claims_system.claim VALUES (1049, 'PHONE', 'CLOSED', '2022-01-02', '2022-04-11', '2021-12-31 07:41:57.568698', 'THEFT', 914);
INSERT INTO claims_system.claim VALUES (1042, 'PHONE', 'OPEN', '2021-12-26', NULL, '2021-12-16 07:47:04.588567', 'COLLISION', 919);
INSERT INTO claims_system.claim VALUES (1050, 'PHONE', 'CLOSED', '2022-01-02', '2022-01-26', '2021-09-11 02:52:43.854917', 'THEFT', 905);
INSERT INTO claims_system.claim VALUES (1041, 'PHONE', 'OPEN', '2022-01-01', NULL, '2021-11-11 02:49:53.658503', 'COLLISION', 907);
INSERT INTO claims_system.claim VALUES (1040, 'PHONE', 'OPEN', '2022-01-02', NULL, '2021-12-05 06:55:38.811269', 'COLLISION', 924);
INSERT INTO claims_system.claim VALUES (1039, 'APP', 'OPEN', '2022-01-09', NULL, '2021-11-21 07:33:24.643086', 'COLLISION', 903);
INSERT INTO claims_system.claim VALUES (1038, 'APP', 'OPEN', '2022-01-02', NULL, '2021-10-03 05:04:24.272439', 'COLLISION', 918);


--
-- TOC entry 3623 (class 0 OID 58709)
-- Dependencies: 212
-- Data for Name: claim_event; Type: TABLE DATA; Schema: claims_system; Owner: postgres
--

INSERT INTO claims_system.claim_event VALUES (5001, 1, 1, 19, 'FQC44LDI', 'Rear bumper and lights', 1001, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5002, 2, 2, 20, 'KUF61PMK', 'number plate and boot damaged', 1002, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5003, 3, 3, 21, 'XRD55IEW', 'tailgate damage', 1003, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5004, 4, 4, 22, 'YTX87LOL', 'exhaust crush; lights smashed', 1004, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5005, 5, 5, 23, 'BVO85XPM', 'rear wing damaged, paint cracked', 1005, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5006, 6, 6, 24, 'GVO76YOY', 'Rear bumper and lights', 1006, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5007, 7, 7, 25, 'UGD68NDL', 'number plate and boot damaged', 1007, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5008, 8, 8, 26, 'YOJ24FIW', 'tailgate damage', 1008, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5009, 9, 9, 27, 'OQG56XSJ', 'exhaust crush; lights smashed', 1009, NULL, 'Y', NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5010, 10, 10, 28, 'XYT48FJY', 'rear wing damaged, paint cracked', 1010, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5011, 11, 11, 29, 'IKZ76PLE', 'Rear bumper and lights', 1011, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5012, 12, 12, 30, 'UML78WGQ', 'number plate and boot damaged', 1012, NULL, 'Y', NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5013, 13, 13, 31, 'LAC57NWP', 'tailgate damage', 1031, NULL, 'Y', NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5014, 14, 14, 32, 'NMO96RRT', 'exhaust crush; lights smashed', 1032, NULL, 'Y', NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5015, 15, 15, 33, 'TFH87WDX', 'rear wing damaged, paint cracked', 1033, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5016, 16, 16, 34, 'QNG77HOB', 'tailgate damage', 1034, NULL, 'Y', NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5017, 17, 17, 35, 'LYH28YPC', 'exhaust crush; lights smashed', 1035, NULL, 'Y', 'Y', 'Y');
INSERT INTO claims_system.claim_event VALUES (5018, 18, 18, 36, 'BSI91WIO', 'rear wing damaged, paint cracked', 1036, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5019, 19, 19, 19, 'WTR78GRJ', 'front bumper and lights', 1001, NULL, 'Y', NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5020, 20, 20, 20, 'QWR85NNS', 'number plate and bonnet damaged', 1002, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5021, 21, 21, 21, 'PUQ14HGL', 'bonnet wont close. Heavily dented', 1003, NULL, 'Y', NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5022, 22, 22, 22, 'SII76ROA', 'front bumper crushed ; lights smashed', 1004, NULL, NULL, 'Y', 'Y');
INSERT INTO claims_system.claim_event VALUES (5023, 23, 23, 23, 'WPZ67GSU', 'front wing damage; light crushed', 1005, NULL, 'Y', NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5024, 24, 24, 24, 'MIB98BLV', 'front bumper and lights', 1006, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5025, 25, 25, 25, 'IYI40EWY', 'number plate and bonnet damaged', 1007, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5026, 26, 26, 26, 'GJU26GHX', 'bonnet wont close. Heavily dented', 1008, NULL, 'Y', 'Y', 'Y');
INSERT INTO claims_system.claim_event VALUES (5027, 27, 27, 27, 'KCW21XNA', 'front bumper crushed ; lights smashed', 1009, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5028, 28, 28, 28, 'WDS87UWF', 'front wing damage; light crushed', 1010, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5029, 29, 29, 29, 'SIY68WAW', 'front bumper and lights', 1011, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5030, 30, 30, 30, 'FIY77GBP', 'number plate and bonnet damaged', 1012, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5031, 31, 31, 31, 'SIF48KJY', 'bonnet wont close. Heavily dented', 1031, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5032, 32, 32, 32, 'YIM96XVE', 'front bumper crushed ; lights smashed', 1032, NULL, 'Y', 'Y', 'Y');
INSERT INTO claims_system.claim_event VALUES (5033, 33, 33, 33, 'QIJ96JHG', 'front wing damage; light crushed', 1033, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5034, 34, 34, 34, 'MDP98RFZ', 'number plate and bonnet damaged', 1034, NULL, 'Y', NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5035, 35, 35, 35, 'YXP48NTV', 'bonnet wont close. Heavily dented', 1035, NULL, 'Y', NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5036, 36, 36, 36, 'JNX40WEM', 'front bumper crushed ; lights smashed', 1036, NULL, 'Y', NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5037, 1, 37, 19, 'FQC44LDI', 'whiplash', 1001, NULL, NULL, NULL, NULL);
INSERT INTO claims_system.claim_event VALUES (5038, 2, 38, 20, 'KUF61PMK', 'shoulder pain', 1002, NULL, NULL, NULL, NULL);
INSERT INTO claims_system.claim_event VALUES (5039, 3, 39, 21, 'XRD55IEW', 'neck sprain', 1003, NULL, NULL, NULL, NULL);
INSERT INTO claims_system.claim_event VALUES (5040, 22, 40, 22, 'SII76ROA', 'knee smashed', 1004, NULL, NULL, NULL, NULL);
INSERT INTO claims_system.claim_event VALUES (5041, 23, 41, 23, 'WPZ67GSU', 'whiplash', 1005, NULL, NULL, NULL, NULL);
INSERT INTO claims_system.claim_event VALUES (5042, 24, 42, 24, 'MIB98BLV', 'wrist fracture', 1006, NULL, NULL, NULL, NULL);
INSERT INTO claims_system.claim_event VALUES (5043, NULL, 19, 19, 'WTR78GRJ', 'rear window smashed', 1025, 'Y', NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5044, NULL, 23, 23, 'WPZ67GSU', 'NSF wing dented', 1026, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5045, NULL, 24, 24, 'MIB98BLV', 'Driver door key scratch', 1027, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5046, NULL, 33, 33, 'QIJ96JHG', 'Drivers window smashed', 1028, 'Y', NULL, NULL, NULL);
INSERT INTO claims_system.claim_event VALUES (5047, NULL, 27, 27, 'KCW21XNA', 'tail light smashed', 1029, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5048, NULL, 43, 43, 'FDK94LZU', 'key scratch on bonnet', 1030, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5049, NULL, 44, 44, 'RJM79YJQ', 'brick on roof', 1055, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5050, NULL, 45, 45, 'VRV30UWC', 'Driver door key scratch', 1056, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5051, NULL, 46, 46, 'URR18JIP', 'Drivers window smashed', 1057, 'Y', NULL, NULL, NULL);
INSERT INTO claims_system.claim_event VALUES (5052, NULL, 47, 47, 'DHG12TJF', 'tail light smashed', 1058, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5053, NULL, 48, 48, 'QDT47BKH', 'wiper arm bent, motor damaged', 1059, 'Y', NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5054, NULL, 49, 49, 'FON75HYS', 'acid on bonnet', 1060, NULL, 'Y', NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5055, NULL, 50, 50, 'GWC51PJW', 'stereo stolen', 1013, NULL, NULL, NULL, NULL);
INSERT INTO claims_system.claim_event VALUES (5056, NULL, 51, 51, 'GMB22QKH', 'phone stolen', 1014, NULL, NULL, NULL, NULL);
INSERT INTO claims_system.claim_event VALUES (5057, NULL, 52, 52, 'PNF87EUT', 'wheels stolen', 1015, NULL, NULL, NULL, NULL);
INSERT INTO claims_system.claim_event VALUES (5058, NULL, 53, 53, 'BWT26NCI', 'hub caps removed', 1016, NULL, NULL, NULL, NULL);
INSERT INTO claims_system.claim_event VALUES (5059, NULL, 54, 54, 'NWL52LCX', 'dashcam stolen', 1017, NULL, NULL, NULL, NULL);
INSERT INTO claims_system.claim_event VALUES (5060, NULL, 55, 55, 'KGE73NBT', 'wing mirror stolen', 1018, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5061, NULL, 56, 56, 'RAU95TOC', 'phone stolen', 1019, NULL, NULL, NULL, NULL);
INSERT INTO claims_system.claim_event VALUES (5062, NULL, 57, 57, 'GAQ17OYO', 'wheels stolen', 1020, NULL, NULL, NULL, NULL);
INSERT INTO claims_system.claim_event VALUES (5063, NULL, 58, 58, 'MPK61NXQ', 'sideboard removed', 1021, NULL, NULL, NULL, NULL);
INSERT INTO claims_system.claim_event VALUES (5064, NULL, 59, 59, 'HUP37UGV', 'catalytic converter stolen', 1022, NULL, 'Y', NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5065, NULL, 60, 60, 'GCU64TCI', 'catalytic converter stolen', 1023, NULL, 'Y', NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5066, NULL, 37, 37, 'FXN93TNN', 'cat theft', 1043, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5067, NULL, 38, 38, 'IUQ08OKR', 'wheels stolen', 1044, NULL, NULL, NULL, NULL);
INSERT INTO claims_system.claim_event VALUES (5068, NULL, 39, 39, 'QOF41JVA', 'hub caps removed', 1045, NULL, NULL, NULL, NULL);
INSERT INTO claims_system.claim_event VALUES (5069, NULL, 40, 40, 'OTK68NCG', 'dashcam stolen', 1046, NULL, NULL, NULL, NULL);
INSERT INTO claims_system.claim_event VALUES (5070, NULL, 41, 41, 'YJT78AOC', 'wing mirror stolen', 1047, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5071, NULL, 42, 42, 'OSL75PLJ', 'phone stolen', 1048, NULL, NULL, NULL, NULL);
INSERT INTO claims_system.claim_event VALUES (5100, 101, 101, 119, 'F2QC44LDI', 'Rear bumper and lights', 1042, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5101, 119, 119, 119, 'WTR72GRJ', 'front bumper and lights', 1042, NULL, 'Y', NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5103, 102, 102, 120, 'KU361PMK', 'number plate and boot damaged', 1049, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5104, 120, 120, 120, 'QWR85N3S', 'number plate and bonnet damaged', 1049, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5106, 103, 103, 121, 'XRD55IED', 'tailgate damage', 1051, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5108, 121, 121, 121, 'P22Q14HGL', 'bonnet wont close. Heavily dented', 1051, NULL, 'Y', NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5109, 122, 122, 122, 'S2276ROA', 'front bumper crushed ; lights smashed', 1052, NULL, NULL, 'Y', 'Y');
INSERT INTO claims_system.claim_event VALUES (5111, 104, 104, 122, 'YTX833LOL', 'exhaust crush; lights smashed', 1052, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5112, 123, 123, 123, 'WPZ337GSU', 'front wing damage; light crushed', 1050, NULL, 'Y', NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5114, 105, 105, 123, 'BVO85XSM', 'rear wing damaged, paint cracked', 1050, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5115, 124, 142, 124, 'MIQQ98BLV', 'wrist fracture', 1040, NULL, NULL, NULL, NULL);
INSERT INTO claims_system.claim_event VALUES (5105, 102, 138, 120, 'KU361PMK', 'shoulder pain', 1049, NULL, NULL, NULL, NULL);
INSERT INTO claims_system.claim_event VALUES (5110, 122, 140, 122, 'S2276ROA', 'knee smashed', 1052, NULL, NULL, NULL, NULL);
INSERT INTO claims_system.claim_event VALUES (5113, 123, 141, 123, 'WPZ337GSU', 'whiplash', 1050, NULL, NULL, NULL, NULL);
INSERT INTO claims_system.claim_event VALUES (5116, 106, 106, 124, 'G1O76YOY', 'Rear bumper and lights', 1040, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5118, 107, 107, 125, 'SS68NDL', 'number plate and boot damaged', 1041, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5119, 125, 125, 125, 'IYI40ESSY', 'number plate and bonnet damaged', 1041, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5120, 126, 126, 126, 'CCU26GHX', 'bonnet wont close. Heavily dented', 1038, NULL, 'Y', 'Y', 'Y');
INSERT INTO claims_system.claim_event VALUES (5121, 108, 108, 126, 'Y224FIW', 'tailgate damage', 1038, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5122, 109, 109, 127, 'OQG5EESJ', 'exhaust crush; lights smashed', 1039, NULL, 'Y', NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5123, 127, 127, 127, 'KCW21CCA', 'front bumper crushed ; lights smashed', 1039, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5124, 128, 128, 128, 'WWDS87UWF', 'front wing damage; light crushed', 1054, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5125, 110, 110, 128, 'XYT48DDJY', 'rear wing damaged, paint cracked', 1054, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5126, 129, 129, 129, '1168WAW', 'front bumper and lights', 1053, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5127, 111, 111, 129, 'IKZ76WWLE', 'Rear bumper and lights', 1053, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5128, 130, 130, 130, 'FIY447GBP', 'number plate and bonnet damaged', 1024, NULL, NULL, NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5129, 112, 112, 130, 'UML782GQ', 'number plate and boot damaged', 1024, NULL, 'Y', NULL, 'Y');
INSERT INTO claims_system.claim_event VALUES (5130, NULL, 150, 150, 'GXX51PJW', 'stereo stolen', 1037, NULL, NULL, NULL, NULL);
INSERT INTO claims_system.claim_event VALUES (5102, 101, 137, 119, 'F2QC44LDI', 'whiplash', 1042, NULL, NULL, NULL, NULL);
INSERT INTO claims_system.claim_event VALUES (5107, 103, 139, 121, 'XRD55IED', 'neck sprain', 1051, NULL, NULL, NULL, NULL);
INSERT INTO claims_system.claim_event VALUES (5117, 124, 124, 124, 'MIQQ98BLV', 'front bumper and lights', 1040, NULL, NULL, NULL, 'Y');


--
-- TOC entry 3626 (class 0 OID 66893)
-- Dependencies: 215
-- Data for Name: contact; Type: TABLE DATA; Schema: claims_system; Owner: postgres
--

INSERT INTO claims_system.contact VALUES (1, 'Benjamin', 'Jolene Booth', '1993-05-14', '(08884) 5736626', 433, 'Y', 'j.benjamin162@outlook.ca', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (2, 'Chantale', 'Cain Gomez', '1961-04-01', '(08103) 4433267', 419, 'Y', 'caingomez_chantale142@hotmail.couk', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (3, 'Jerry', 'Harding Park', '2000-12-14', '(05720) 0216751', 452, 'Y', 'jhardingpark@icloud.com', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (4, 'William', 'Cheryl Reyes', '1998-04-21', '(032837) 154272', 486, 'Y', 'william.cherylreyes@aol.couk', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (6, 'Stacy', 'David Padilla', '2001-02-01', '(03628) 7392482', 460, 'Y', 'd-stacy@yahoo.org', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (62, 'India Paints Int', 'n/a', NULL, '(08103) 44332567', 501, 'Y', 'info@india-paints-acc.com', 'COMMERCIAL');
INSERT INTO claims_system.contact VALUES (5, 'Seth', 'Nehru Howard', '1961-11-11', '(08650) 2150134', 472, 'Y', 'seth-nehruhoward@google.couk', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (7, 'Oprah', 'Nicole House', '1990-05-25', '(08548) 5214888', 459, 'Y', 'oprah.nicolehouse@hotmail.edu', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (8, 'Doris', 'Nomlanga Mccoy', '1987-11-25', '(038546) 154327', 429, 'Y', 'doris-nomlangamccoy5163@outlook.couk', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (9, 'Ivy', 'Walker Maddox', '1966-10-03', '(032255) 594480', 401, 'Y', 'w_ivy7467@icloud.com', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (10, 'Jemima', 'Brennan Madden', '2000-10-20', '(03351) 1121943', 406, 'Y', 'brennanmadden.jemima@aol.ca', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (11, 'Sonya', 'Gay Sykes', '1974-04-19', '(03576) 2595049', 424, 'Y', 's.gaysykes3350@google.edu', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (12, 'Gareth', 'Cooper Hendrix', '1961-04-05', '(03193) 4715412', 417, 'Y', 'g_cooperhendrix5380@aol.net', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (13, 'Jaquelyn', 'Alexa George', '1989-07-21', '(03246) 1067112', 449, 'Y', 'j.alexageorge@aol.couk', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (14, 'Vivian', 'Ezekiel Mcconnell', '2000-10-10', '(04110) 4977718', 497, 'Y', 'ezekielmcconnell-vivian3860@protonmail.org', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (15, 'Lacy', 'Uma Hernandez', '1986-10-04', '(039358) 409146', 480, 'Y', 'l.umahernandez@hotmail.net', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (16, 'Eaton', 'Aimee Adams', '1966-06-19', '(05784) 4154489', 414, 'Y', 'aimeeadamseaton6181@icloud.edu', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (17, 'Xyla', 'Ira Ruiz', '1981-09-02', '(035811) 478573', 415, 'Y', 'iraruizxyla2511@outlook.net', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (18, 'Idona', 'Heather Boone', '1997-03-25', '(039783) 776224', 419, 'Y', 'iheatherboone@protonmail.ca', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (19, 'Austin', 'Walter Reilly', '1982-10-10', '(03427) 3613416', 461, 'Y', 'walterreillyaustin@google.edu', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (20, 'Octavia', 'Abra Velez', '1993-04-23', '(037851) 222261', 465, 'Y', 'abravelez_octavia@outlook.org', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (21, 'Aphrodite', 'Karleigh Head', '1962-05-04', '(08174) 9836285', 439, 'Y', 'a.karleighhead@google.edu', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (22, 'Tiger', 'Lucas Love', '1964-12-21', '(09281) 9704052', 402, 'Y', 'ltiger@icloud.edu', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (23, 'Hayley', 'Laura Barton', '1978-11-20', '(031667) 918722', 464, 'Y', 'lhayley@outlook.ca', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (24, 'Tobias', 'Yvette Buckley', '1967-08-08', '(05710) 1413687', 455, 'Y', 't-yvettebuckley@hotmail.ca', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (25, 'Samuel', 'Lesley Larson', '1993-09-02', '(037018) 707749', 407, 'Y', 's_lesleylarson@protonmail.org', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (26, 'Denise', 'Yetta Jackson', '2000-03-10', '(05110) 8963510', 410, 'Y', 'd-yettajackson@aol.edu', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (27, 'Tarik', 'Orlando Edwards', '1991-01-17', '(037846) 402816', 435, 'Y', 'otarik2134@icloud.com', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (28, 'Evelyn', 'Tate Lara', '1981-03-01', '(02984) 0899944', 488, 'Y', 'etatelara7920@icloud.ca', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (29, 'Colorado', 'Quintessa Cook', '2002-01-13', '(038325) 863570', 417, 'Y', 'quintessacook.colorado6230@outlook.com', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (30, 'Susan', 'Rina Harrington', '1978-12-31', '(031724) 552407', 402, 'Y', 'rinaharrington.susan@icloud.com', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (31, 'Carl', 'Avram Jefferson', '1967-12-10', '(031711) 286703', 482, 'Y', 'carl_avramjefferson@yahoo.couk', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (32, 'Adena', 'Magee Anderson', '1975-11-19', '(06118) 3435238', 472, 'Y', 'madena410@protonmail.net', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (33, 'Aileen', 'Yoshio Christian', '1981-03-12', '(03813) 3844254', 445, 'Y', 'aileen-yoshiochristian@outlook.edu', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (34, 'Basia', 'Mohammad Kerr', '2000-10-20', '(034414) 536852', 435, 'Y', 'm.basia3297@hotmail.com', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (35, 'Raymond', 'Forrest Torres', '1993-01-07', '(05329) 8332229', 409, 'Y', 'rforresttorres2608@protonmail.com', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (36, 'Ezra', 'Wesley Conley', '1974-04-04', '(038309) 846767', 418, 'Y', 'ewesleyconley@google.edu', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (37, 'Kuame', 'Davis Maynard', '1970-09-20', '(08435) 8838670', 410, 'Y', 'davismaynard.kuame5044@aol.com', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (38, 'Catherine', 'Hamilton Raymond', '1983-11-13', '(03242) 1311776', 488, 'Y', 'hcatherine217@aol.net', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (39, 'Illiana', 'Dolan Swanson', '1974-12-18', '(034753) 434393', 443, 'Y', 'illianadolanswanson3301@yahoo.ca', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (40, 'Timon', 'Brandon Espinoza', '1967-01-09', '(08414) 2314579', 461, 'Y', 'tbrandonespinoza8604@google.org', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (41, 'Denise', 'Reece Donaldson', '1974-08-28', '(031153) 658568', 420, 'Y', 'd_reecedonaldson@aol.ca', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (42, 'Lydia', 'Nasim Combs', '1983-02-15', '(07325) 3215309', 416, 'Y', 'l_nasimcombs4970@icloud.net', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (43, 'Stewart', 'Charissa Jordan', '1965-03-09', '(07140) 5673766', 473, 'Y', 'charissajordan_stewart4762@google.ca', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (44, 'Myra', 'Imelda Francis', '1985-08-01', '(07568) 2651164', 465, 'Y', 'imeldafrancis_myra@yahoo.org', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (45, 'Aurelia', 'Gary Crane', '1972-06-17', '(035831) 651609', 437, 'Y', 'a.garycrane2025@google.net', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (46, 'Ciara', 'Denton Franco', '1995-09-27', '(034866) 757965', 472, 'Y', 'c_dentonfranco@outlook.net', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (47, 'Kuame', 'Wyatt Hawkins', '1988-07-20', '(036232) 527452', 460, 'Y', 'k_wyatthawkins192@protonmail.ca', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (48, 'Cairo', 'Hall Chavez', '1963-11-25', '(034697) 924137', 410, 'Y', 'h_cairo5295@outlook.edu', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (49, 'Ira', 'Marah Pena', '1984-02-20', '(03690) 8566656', 450, 'Y', 'ira.marahpena2080@icloud.edu', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (50, 'Sawyer', 'Victoria Bean', '1967-07-23', '(07521) 0962788', 476, 'Y', 'victoriabean-sawyer5157@yahoo.edu', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (51, 'Aurelia', 'Kylan Woodward', '1993-12-16', '(04423) 7623888', 406, 'Y', 'kylanwoodwardaurelia1664@hotmail.com', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (52, 'Wade', 'Slade Bryant', '1986-03-29', '(033613) 358280', 465, 'Y', 'wadesladebryant8682@hotmail.org', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (53, 'Zahir', 'Brennan Velez', '1986-03-02', '(036674) 546783', 485, 'Y', 'z-brennanvelez2040@outlook.ca', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (54, 'Odette', 'Palmer Ellison', '1993-07-16', '(038091) 183841', 430, 'Y', 'palmerellison-odette8650@google.edu', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (55, 'Brynn', 'Louis Howell', '1971-02-10', '(034238) 014575', 449, 'Y', 'b.louishowell5984@yahoo.net', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (56, 'Gannon', 'Fulton Talley', '1983-03-09', '(03515) 0106386', 488, 'Y', 'fultontalleygannon998@icloud.net', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (57, 'Elvis', 'Cedric Russell', '1979-05-09', '(032456) 528153', 450, 'Y', 'cedricrussell.elvis850@yahoo.org', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (58, 'Ferdinand', 'Jennifer Oneal', '1992-04-26', '(03325) 8906868', 417, 'Y', 'jenniferonealferdinand@hotmail.com', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (59, 'Emery', 'Rooney Acevedo', '1982-01-25', '(04286) 3943766', 411, 'Y', 'rooneyacevedo.emery@google.org', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (60, 'Aminah', 'Zahra', '1996-03-12', '(033675) 574065', 466, 'Y', 'a.zahra@b-yusuf.com', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (61, 'Hayes Salvage Ltd', 'n/a', NULL, '(08834) 5736626', 500, 'Y', 'chayes9919@outlook.ca', 'COMMERCIAL');
INSERT INTO claims_system.contact VALUES (68, 'Farm Mech ', 'n/a', NULL, '(0387546) 154327', 507, 'Y', 'farmer_althea@icloud.edu', 'COMMERCIAL');
INSERT INTO claims_system.contact VALUES (63, 'Naida Body Shop', 'n/a', NULL, '(05720) 02167513', 502, 'Y', 'saundersnaida2657@icloud.com', 'COMMERCIAL');
INSERT INTO claims_system.contact VALUES (64, 'Nasim Vehicl Salvaging', 'n/a', NULL, '(032837) 1542726', 503, 'Y', 'jimenez_nasim@aol.com', 'COMMERCIAL');
INSERT INTO claims_system.contact VALUES (65, 'Vehicle Recycling Ltd', 'n/a', NULL, '(08650) 21560134', 504, 'Y', 'rosalesmacaulay@outlook.org', 'COMMERCIAL');
INSERT INTO claims_system.contact VALUES (66, 'Auto Fix Fast', 'n/a', NULL, '(036628) 7392482', 505, 'Y', 'sellers.quinn@yahoo.org', 'COMMERCIAL');
INSERT INTO claims_system.contact VALUES (67, 'Tire Supplies Ltd', 'n/a', NULL, '(087548) 52146888', 506, 'Y', 'drakejoan@protonmail.couk', 'COMMERCIAL');
INSERT INTO claims_system.contact VALUES (69, 'Mobile Fuel Supplies', 'n/a', NULL, '(032255) 59447780', 508, 'Y', 'alvarez-sophia@hotmail.ca', 'COMMERCIAL');
INSERT INTO claims_system.contact VALUES (70, 'EnterWide Car Hire', 'n/a', NULL, '(03351) 11721943', 509, 'Y', 'foremantyler@google.couk', 'COMMERCIAL');
INSERT INTO claims_system.contact VALUES (71, 'Auto Assessor', 'n/a', NULL, '(036576) 2595049', 510, 'Y', 'm-madeson@yahoo.couk', 'COMMERCIAL');
INSERT INTO claims_system.contact VALUES (72, 'Motor Legal Int', 'n/a', NULL, '(035776) 2595049', 511, 'Y', 'ronan.jennings@icloud.edu', 'COMMERCIAL');
INSERT INTO claims_system.contact VALUES (73, 'Motor Lock Co', 'n/a', NULL, '(075746) 2545549', 550, 'Y', 'Emma.Pelas@icloud.edu', 'COMMERCIAL');
INSERT INTO claims_system.contact VALUES (74, 'Hally Nationwide', 'n/a', NULL, '(075556) 2225549', 551, 'Y', 'jake.simples@icloud.edu', 'COMMERCIAL');
INSERT INTO claims_system.contact VALUES (75, 'Elliot Glazing', 'n/a', NULL, '(042356) 19801983', 552, 'Y', 'Elliot.Goldings@icloud.mod', 'COMMERCIAL');
INSERT INTO claims_system.contact VALUES (76, 'Dixy Phones', 'n/a', NULL, '(01553) 196719867', 553, 'Y', 'tahir.priory@icloud.mod', 'COMMERCIAL');
INSERT INTO claims_system.contact VALUES (77, 'QuickFix', 'n/a', NULL, '(0133) 16753197', 554, 'Y', 'v.smokey@quicks.net', 'COMMERCIAL');
INSERT INTO claims_system.contact VALUES (101, 'Plato', 'Kyra', '1990-02-26', '(0681) 24425796', 500, 'Y', 'pkyra@outlook.org', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (102, 'Jerry', 'Forrest', '1977-10-28', '(032) 39875716', 501, 'Y', 'forrestjerry@outlook.com', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (103, 'Carson', 'Oliver', '1993-08-24', '(07444) 1319591', 502, 'Y', 'c-oliver@aol.org', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (104, 'Zelda', 'Rhoda', '1980-10-03', '(086) 65627332', 503, 'Y', 'zrhoda@icloud.ca', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (106, 'Raven', 'Brenna', '1987-02-13', '(037388) 726288', 504, 'Y', 'raven.brenna9050@icloud.org', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (105, 'Herman', 'Hyacinth', '1977-06-03', '(0836) 87169876', 505, 'Y', 'h-hyacinth1444@google.edu', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (107, 'Helen', 'Christopher', '1994-08-12', '(035) 57384824', 506, 'Y', 'c-helen@hotmail.org', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (108, 'Gage', 'Liberty', '1996-05-02', '(032457) 869975', 507, 'Y', 'liberty-gage@outlook.net', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (109, 'Eagan', 'Isabella', '1974-07-21', '(036357) 365646', 508, 'Y', 'e_isabella@aol.net', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (110, 'Wynne', 'Winter', '1978-04-19', '(0842) 81307748', 509, 'Y', 'winterwynne@protonmail.org', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (111, 'Igor', 'Lynn', '1984-09-28', '(0662) 95443520', 510, 'Y', 'lynnigor@outlook.org', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (112, 'Jin', 'Brody', '1990-01-22', '(032720) 363804', 511, 'Y', 'brody_jin9298@hotmail.couk', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (119, 'Wilma', 'Eve', '1984-07-07', '(049) 41233377', 512, 'Y', 'e-wilma3555@hotmail.edu', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (120, 'Price', 'Victoria', '1978-02-24', '(037921) 166631', 513, 'Y', 'victoria_price1676@google.edu', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (121, 'Haviva', 'Barclay', '1997-10-17', '(03151) 1222156', 514, 'Y', 'havivabarclay@aol.ca', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (122, 'Clementine', 'Jonas', '1974-09-08', '(00973) 7243360', 515, 'Y', 'j.clementine@hotmail.com', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (123, 'Laurel', 'Josephine', '1982-02-19', '(038834) 474123', 516, 'Y', 'josephine.laurel9138@outlook.com', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (124, 'Maris', 'Flynn', '1982-07-03', '(0747) 93366247', 517, 'Y', 'flynn.maris8560@protonmail.net', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (125, 'Ezekiel', 'Jack', '1988-05-22', '(039837) 677221', 518, 'Y', 'ezekiel-jack@icloud.couk', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (126, 'William', 'Barry', '1989-08-25', '(036233) 656772', 519, 'Y', 'williambarry783@yahoo.couk', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (127, 'Marsden', 'Wyoming', '1979-12-27', '(05276) 5972755', 520, 'Y', 'm-wyoming@google.org', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (128, 'Justine', 'Roanna', '1992-03-12', '(081) 97912959', 521, 'Y', 'roanna-justine@outlook.net', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (129, 'Destiny', 'Malachi', '1990-06-25', '(01807) 9895496', 522, 'Y', 'destiny.malachi@icloud.org', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (130, 'Catherine', 'Joseph', '1984-12-11', '(0664) 23844903', 523, 'Y', 'c_joseph4133@aol.ca', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (137, 'Elizabeth', 'Yoko', '1974-01-11', '(033384) 572157', 524, 'Y', 'y.elizabeth7796@hotmail.edu', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (138, 'Alan', 'Chancellor', '1977-03-10', '(05608) 7977186', 525, 'Y', 'alanchancellor@outlook.ca', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (139, 'Finn', 'Dieter', '1980-09-12', '(06557) 5278401', 526, 'Y', 'd.finn5700@protonmail.edu', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (140, 'Quail', 'Phelan', '1994-07-02', '(035161) 494536', 527, 'Y', 'q-phelan@icloud.net', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (141, 'Xavier', 'Beck', '1976-09-18', '(034) 18645921', 528, 'Y', 'beck-xavier@protonmail.com', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (142, 'Patrick', 'McKenzie', '1974-02-06', '(006) 78417714', 529, 'Y', 'mckenzie_patrick9203@outlook.org', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (143, 'Alec', 'Norman', '1984-06-25', '(045) 13720448', 530, 'Y', 'n_alec@hotmail.edu', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (144, 'Savannah', 'Tyrone', '1983-10-10', '(0492) 38686490', 531, 'Y', 'savannahtyrone@hotmail.org', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (145, 'Eliana', 'Halee', '1994-05-03', '(02626) 8456427', 532, 'Y', 'eliana_halee1628@icloud.com', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (146, 'Juliet', 'Lois', '2000-04-15', '(08367) 0975417', 533, 'Y', 'ljuliet714@google.org', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (147, 'Ezra', 'Travis', '1979-05-28', '(003) 81363006', 534, 'Y', 'etravis3738@google.org', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (148, 'Colby', 'Sara', '1993-02-07', '(037380) 427111', 535, 'Y', 'colby-sara7111@aol.net', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (149, 'Gail', 'Donovan', '1995-05-14', '(041) 26770453', 536, 'Y', 'donovan_gail@aol.org', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (150, 'Hedy', 'Miriam', '1991-04-04', '(02411) 4967113', 537, 'Y', 'h.miriam@google.org', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (151, 'Sawyer', 'Uriel', '1998-11-23', '(035611) 695790', 538, 'N', 'usawyer@protonmail.org', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (152, 'Justina', 'Oleg', '1982-04-04', '(09100) 0570433', 539, 'N', 'ojustina@protonmail.ca', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (153, 'Beverly', 'Idola', '1982-12-24', '(060) 18247843', 540, 'N', 'idola.beverly3904@protonmail.edu', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (154, 'Ivy', 'Imogene', '1970-09-29', '(0264) 80701461', 541, 'N', 'i-ivy@outlook.couk', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (155, 'Karen', 'Jayme', '1971-08-03', '(032106) 167780', 542, 'N', 'k-jayme1171@google.com', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (156, 'Ali', 'Castor', '1972-03-17', '(041) 16851380', 543, 'N', 'acastor@yahoo.ca', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (157, 'Adara', 'Constance', '1974-03-01', '(01118) 4371187', 544, 'N', 'constance.adara@outlook.ca', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (158, 'Guinevere', 'Darryl', '1991-02-01', '(0353) 56003716', 545, 'N', 'gdarryl1427@outlook.couk', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (159, 'Brock', 'Addison', '1997-11-23', '(034446) 180326', 546, 'N', 'baddison@icloud.com', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (160, 'Berk', 'Regina-Merve', '1972-12-13', '(028) 73419325', 547, 'N', 'berk-regina4672@protonmail.org', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (161, 'Craig', 'Cullen', '1979-03-02', '(09705) 5157143', 548, 'N', 'cullen.craig@google.org', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (162, 'Claire', 'Kristen-Danni', '1985-02-28', '(04286) 8603461', 549, 'N', 'k_claire@yahoo.edu', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (163, 'Gloria', 'Fuller-Pedro', '1998-11-27', '(0943) 04851212', 550, 'N', 'g-fuller@protonmail.org', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (164, 'Olivia', 'Wendy', '1992-07-29', '(01066) 7150352', 551, 'N', 'owendy910@protonmail.net', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (165, 'Elvis', 'Chanda-Carlos', '1982-01-11', '(01873) 8488662', 552, 'N', 'chandaelvis8996@protonmail.com', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (166, 'Erin', 'Reese', '1990-01-20', '(01183) 5456127', 553, 'N', 'reeseerin4137@yahoo.com', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (167, 'Heidi', 'Xaviera-Paulo', '1983-03-13', '(06967) 3894114', 554, 'N', 'heidi_xaviera6088@aol.co.uk', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (168, 'Clive', 'Sweetguy', '1993-09-25', '(07967) 9994664', NULL, 'N', 'c_sweetguy@aol.co.uk', 'PRIVATE');
INSERT INTO claims_system.contact VALUES (169, 'Saul', 'White', '2003-05-15', '(07976) 388554', NULL, 'N', 's_w@aol.co.uk', 'PRIVATE');


--
-- TOC entry 3624 (class 0 OID 58725)
-- Dependencies: 213
-- Data for Name: financial_exposure; Type: TABLE DATA; Schema: claims_system; Owner: postgres
--

INSERT INTO claims_system.financial_exposure VALUES (12001, 5100, 1042, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (12002, 5103, 1049, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (12003, 5106, 1051, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (12004, 5111, 1052, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (12005, 5114, 1050, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (12006, 5116, 1040, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (12007, 5118, 1041, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (12008, 5121, 1038, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (12009, 5122, 1039, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (12010, 5122, 1039, 'HIRE CAR');
INSERT INTO claims_system.financial_exposure VALUES (12011, 5125, 1054, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (12012, 5127, 1053, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (12013, 5129, 1024, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (12014, 5129, 1024, 'HIRE CAR');
INSERT INTO claims_system.financial_exposure VALUES (12028, 5101, 1042, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (12029, 5101, 1042, 'HIRE CAR');
INSERT INTO claims_system.financial_exposure VALUES (12030, 5104, 1049, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (12031, 5108, 1051, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (12032, 5108, 1051, 'HIRE CAR');
INSERT INTO claims_system.financial_exposure VALUES (12033, 5109, 1052, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (12034, 5109, 1052, 'RECOVERY');
INSERT INTO claims_system.financial_exposure VALUES (12035, 5112, 1050, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (12036, 5112, 1050, 'HIRE CAR');
INSERT INTO claims_system.financial_exposure VALUES (12037, 5117, 1040, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (12038, 5119, 1041, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (12039, 5120, 1038, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (12040, 5120, 1038, 'HIRE CAR');
INSERT INTO claims_system.financial_exposure VALUES (12041, 5120, 1038, 'RECOVERY');
INSERT INTO claims_system.financial_exposure VALUES (12042, 5123, 1039, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (12043, 5124, 1054, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (12044, 5126, 1053, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (12045, 5128, 1024, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (12057, 5102, 1042, 'BODY INJURY');
INSERT INTO claims_system.financial_exposure VALUES (12058, 5102, 1042, 'MEDICAL EXPENSE');
INSERT INTO claims_system.financial_exposure VALUES (12059, 5105, 1049, 'BODY INJURY');
INSERT INTO claims_system.financial_exposure VALUES (12060, 5107, 1051, 'BODY INJURY');
INSERT INTO claims_system.financial_exposure VALUES (12061, 5110, 1052, 'BODY INJURY');
INSERT INTO claims_system.financial_exposure VALUES (12062, 5113, 1050, 'BODY INJURY');
INSERT INTO claims_system.financial_exposure VALUES (12063, 5115, 1040, 'BODY INJURY');
INSERT INTO claims_system.financial_exposure VALUES (12079, 5130, 1037, 'CONTENT LOSS');
INSERT INTO claims_system.financial_exposure VALUES (11001, 5001, 1001, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11002, 5002, 1002, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11003, 5003, 1003, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11004, 5004, 1004, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11005, 5005, 1005, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11006, 5006, 1006, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11007, 5007, 1007, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11008, 5008, 1008, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11009, 5009, 1009, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11010, 5009, 1009, 'HIRE CAR');
INSERT INTO claims_system.financial_exposure VALUES (11011, 5010, 1010, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11012, 5011, 1011, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11013, 5012, 1012, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11014, 5012, 1012, 'HIRE CAR');
INSERT INTO claims_system.financial_exposure VALUES (11015, 5013, 1031, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11016, 5013, 1031, 'HIRE CAR');
INSERT INTO claims_system.financial_exposure VALUES (11017, 5013, 1031, 'LEGAL EXPENSE');
INSERT INTO claims_system.financial_exposure VALUES (11018, 5014, 1032, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11019, 5014, 1032, 'HIRE CAR');
INSERT INTO claims_system.financial_exposure VALUES (11020, 5015, 1033, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11021, 5016, 1034, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11022, 5016, 1034, 'HIRE CAR');
INSERT INTO claims_system.financial_exposure VALUES (11023, 5017, 1035, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11024, 5017, 1035, 'HIRE CAR');
INSERT INTO claims_system.financial_exposure VALUES (11025, 5017, 1035, 'RECOVERY');
INSERT INTO claims_system.financial_exposure VALUES (11026, 5017, 1035, 'LEGAL EXPENSE');
INSERT INTO claims_system.financial_exposure VALUES (11027, 5018, 1036, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11028, 5019, 1001, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11029, 5019, 1001, 'HIRE CAR');
INSERT INTO claims_system.financial_exposure VALUES (11030, 5020, 1002, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11031, 5021, 1003, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11032, 5021, 1003, 'HIRE CAR');
INSERT INTO claims_system.financial_exposure VALUES (11033, 5022, 1004, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11034, 5022, 1004, 'RECOVERY');
INSERT INTO claims_system.financial_exposure VALUES (11035, 5023, 1005, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11036, 5023, 1005, 'HIRE CAR');
INSERT INTO claims_system.financial_exposure VALUES (11037, 5024, 1006, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11038, 5025, 1007, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11039, 5026, 1008, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11040, 5026, 1008, 'HIRE CAR');
INSERT INTO claims_system.financial_exposure VALUES (11041, 5026, 1008, 'RECOVERY');
INSERT INTO claims_system.financial_exposure VALUES (11042, 5027, 1009, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11043, 5028, 1010, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11044, 5029, 1011, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11045, 5030, 1012, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11046, 5031, 1031, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11047, 5032, 1032, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11048, 5032, 1032, 'HIRE CAR');
INSERT INTO claims_system.financial_exposure VALUES (11049, 5032, 1032, 'RECOVERY');
INSERT INTO claims_system.financial_exposure VALUES (11050, 5033, 1033, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11051, 5034, 1034, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11052, 5034, 1034, 'HIRE CAR');
INSERT INTO claims_system.financial_exposure VALUES (11053, 5035, 1035, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11054, 5035, 1035, 'HIRE CAR');
INSERT INTO claims_system.financial_exposure VALUES (11055, 5036, 1036, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11056, 5036, 1036, 'HIRE CAR');
INSERT INTO claims_system.financial_exposure VALUES (11057, 5037, 1001, 'BODY INJURY');
INSERT INTO claims_system.financial_exposure VALUES (11058, 5037, 1001, 'MEDICAL EXPENSE');
INSERT INTO claims_system.financial_exposure VALUES (11059, 5038, 1002, 'BODY INJURY');
INSERT INTO claims_system.financial_exposure VALUES (11060, 5039, 1003, 'BODY INJURY');
INSERT INTO claims_system.financial_exposure VALUES (11061, 5040, 1004, 'BODY INJURY');
INSERT INTO claims_system.financial_exposure VALUES (11062, 5041, 1005, 'BODY INJURY');
INSERT INTO claims_system.financial_exposure VALUES (11063, 5042, 1006, 'BODY INJURY');
INSERT INTO claims_system.financial_exposure VALUES (11064, 5043, 1025, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11065, 5043, 1025, 'WINDSCREEN');
INSERT INTO claims_system.financial_exposure VALUES (11066, 5044, 1026, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11067, 5045, 1027, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11068, 5046, 1028, 'WINDSCREEN');
INSERT INTO claims_system.financial_exposure VALUES (11069, 5047, 1029, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11070, 5048, 1030, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11071, 5049, 1055, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11072, 5050, 1056, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11073, 5051, 1057, 'WINDSCREEN');
INSERT INTO claims_system.financial_exposure VALUES (11074, 5052, 1058, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11075, 5053, 1059, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11076, 5053, 1059, 'WINDSCREEN');
INSERT INTO claims_system.financial_exposure VALUES (11077, 5054, 1060, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11078, 5054, 1060, 'HIRE CAR');
INSERT INTO claims_system.financial_exposure VALUES (11079, 5055, 1013, 'CONTENT LOSS');
INSERT INTO claims_system.financial_exposure VALUES (11080, 5056, 1014, 'CONTENT LOSS');
INSERT INTO claims_system.financial_exposure VALUES (11081, 5057, 1015, 'CONTENT LOSS');
INSERT INTO claims_system.financial_exposure VALUES (11082, 5058, 1016, 'CONTENT LOSS');
INSERT INTO claims_system.financial_exposure VALUES (11083, 5059, 1017, 'CONTENT LOSS');
INSERT INTO claims_system.financial_exposure VALUES (11084, 5060, 1018, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11085, 5061, 1019, 'CONTENT LOSS');
INSERT INTO claims_system.financial_exposure VALUES (11086, 5062, 1020, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11087, 5063, 1021, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11088, 5064, 1022, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11089, 5064, 1022, 'HIRE CAR');
INSERT INTO claims_system.financial_exposure VALUES (11090, 5065, 1023, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11091, 5065, 1023, 'HIRE CAR');
INSERT INTO claims_system.financial_exposure VALUES (11092, 5066, 1043, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11093, 5067, 1044, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11094, 5068, 1045, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11095, 5069, 1046, 'CONTENT LOSS');
INSERT INTO claims_system.financial_exposure VALUES (11096, 5070, 1047, 'VEHICLE DAMAGE');
INSERT INTO claims_system.financial_exposure VALUES (11097, 5071, 1048, 'CONTENT LOSS');


--
-- TOC entry 3627 (class 0 OID 75105)
-- Dependencies: 216
-- Data for Name: handler; Type: TABLE DATA; Schema: claims_system; Owner: postgres
--

INSERT INTO claims_system.handler VALUES (901, 'Minerva', 'Middleton', '0800 1111', 'm_middleton@wardownparkinsurance.ins', 925, 'Watford');
INSERT INTO claims_system.handler VALUES (902, 'Bevis', 'White', '0800 1111', 'b_white@wardownparkinsurance.ins', 925, 'Watford');
INSERT INTO claims_system.handler VALUES (903, 'Stephanie', 'Waller', '0800 1111', 's-waller5855@wardownparkinsurance.ins', 925, 'Watford');
INSERT INTO claims_system.handler VALUES (904, 'Cade', 'Cooper', '0800 1111', 'c_cooper5914@wardownparkinsurance.ins', 925, 'Watford');
INSERT INTO claims_system.handler VALUES (905, 'Oleg', 'Bentley', '0800 1111', 'boleg7886@wardownparkinsurance.ins', 925, 'Watford');
INSERT INTO claims_system.handler VALUES (906, 'Idona', 'Bradshaw', '0800 1111', 'idonabradshaw@wardownparkinsurance.ins', 926, 'Watford');
INSERT INTO claims_system.handler VALUES (907, 'Medge', 'Kline', '0800 1111', 'medge_kline5181@wardownparkinsurance.ins', 926, 'Watford');
INSERT INTO claims_system.handler VALUES (908, 'Jeremy', 'Castro', '0800 1111', 'c.jeremy@wardownparkinsurance.ins', 926, 'Watford');
INSERT INTO claims_system.handler VALUES (909, 'Madeline', 'Vasquez', '0800 1111', 'vasquez-madeline@wardownparkinsurance.ins', 926, 'Watford');
INSERT INTO claims_system.handler VALUES (910, 'Alfreda', 'Finch', '0800 1111', 'f-alfreda@wardownparkinsurance.ins', 926, 'Watford');
INSERT INTO claims_system.handler VALUES (911, 'Castor', 'Rivera', '0800 1111', 'r_castor@wardownparkinsurance.ins', 927, 'Barton');
INSERT INTO claims_system.handler VALUES (912, 'Kristen', 'Fox', '0800 1111', 'k.fox850@wardownparkinsurance.ins', 927, 'Barton');
INSERT INTO claims_system.handler VALUES (913, 'Jeanette', 'Yates', '0800 1111', 'j-yates@wardownparkinsurance.ins', 927, 'Barton');
INSERT INTO claims_system.handler VALUES (914, 'Jamalia', 'Rosario', '0800 1111', 'rosario.jamalia@wardownparkinsurance.ins', 927, 'Barton');
INSERT INTO claims_system.handler VALUES (915, 'Daniel', 'Pope', '0800 1111', 'daniel.pope@wardownparkinsurance.ins', 927, 'Barton');
INSERT INTO claims_system.handler VALUES (916, 'Laith', 'Keller', '0800 1111', 'lkeller3754@wardownparkinsurance.ins', 928, 'Barton');
INSERT INTO claims_system.handler VALUES (917, 'Rowan', 'O''connor', '0800 1111', 'o-rowan@wardownparkinsurance.ins', 928, 'Barton');
INSERT INTO claims_system.handler VALUES (918, 'Hollee', 'Talley', '0800 1111', 'talley-hollee3369@wardownparkinsurance.ins', 928, 'Barton');
INSERT INTO claims_system.handler VALUES (919, 'Travis', 'Mitchell', '0800 1111', 't-mitchell2146@wardownparkinsurance.ins', 928, 'Barton');
INSERT INTO claims_system.handler VALUES (920, 'Karina', 'Hays', '0800 1111', 'hayskarina@wardownparkinsurance.ins', 928, 'Barton');
INSERT INTO claims_system.handler VALUES (921, 'Mark', 'Kerr', '0800 1111', 'k.mark2960@wardownparkinsurance.ins', 928, 'Barton');
INSERT INTO claims_system.handler VALUES (922, 'Quon', 'Klein', '0800 1111', 'qklein859@wardownparkinsurance.ins', 928, 'Barton');
INSERT INTO claims_system.handler VALUES (923, 'Ray', 'Hall', '0800 1111', NULL, NULL, 'Barton');
INSERT INTO claims_system.handler VALUES (924, 'Sopoline', 'Dennis', '0800 1111', NULL, NULL, 'Barton');
INSERT INTO claims_system.handler VALUES (925, 'Nasim', 'Buckner', '0800 1111', 'buckner_nasim@wardownparkinsurance.ins', NULL, 'Barton');
INSERT INTO claims_system.handler VALUES (926, 'Simon', 'Sloan', '0800 1111', 's-sloan@wardownparkinsurance.ins', NULL, 'Watford');
INSERT INTO claims_system.handler VALUES (927, 'Ignatius', 'Little', '0800 1111', 'l.ignatius@wardownparkinsurance.ins', NULL, 'Watford');
INSERT INTO claims_system.handler VALUES (928, 'Jesse', 'Osborne', '0800 1111', 'osbornejesse9956@wardownparkinsurance.ins', NULL, 'Watford');
INSERT INTO claims_system.handler VALUES (929, 'Ifeoma', 'Knight', '0800 1111', '', NULL, 'Watford');
INSERT INTO claims_system.handler VALUES (930, 'Zahir', 'Strickland', '0800 1111', 'z-strickland5094@wardownparkinsurance.ins', 925, 'Watford');


--
-- TOC entry 3625 (class 0 OID 58735)
-- Dependencies: 214
-- Data for Name: transaction; Type: TABLE DATA; Schema: claims_system; Owner: postgres
--

INSERT INTO claims_system.transaction VALUES (21002, 11001, 73, '2022-01-03', 'vehicle locks', 350.00);
INSERT INTO claims_system.transaction VALUES (21004, 11028, 74, '2022-01-13', 'auto supplies for numberplate', 55.00);
INSERT INTO claims_system.transaction VALUES (21005, 11029, 70, '2022-01-15', 'rentacarz', 290.00);
INSERT INTO claims_system.transaction VALUES (21006, 11057, 37, '2022-01-17', 'care expense', 7000.00);
INSERT INTO claims_system.transaction VALUES (21007, 11058, 37, '2022-01-19', 'set claim cost', 300.00);
INSERT INTO claims_system.transaction VALUES (21008, 11002, 66, '2022-03-01', 'body shop', 1900.00);
INSERT INTO claims_system.transaction VALUES (21009, 11002, 74, '2022-03-01', 'auto supplies for numberplate', 55.00);
INSERT INTO claims_system.transaction VALUES (21010, 11030, 66, '2022-03-22', 'body shop', 2355.00);
INSERT INTO claims_system.transaction VALUES (21011, 11030, 74, '2022-03-22', 'auto supplies for numberplate', 65.00);
INSERT INTO claims_system.transaction VALUES (21012, 11059, 38, '2022-04-11', 'set claim cost', 340.00);
INSERT INTO claims_system.transaction VALUES (21015, 11032, 70, '2022-02-14', 'rentacarz', 309.00);
INSERT INTO claims_system.transaction VALUES (21016, 11060, 39, '2022-03-01', 'set claim cost', 400.00);
INSERT INTO claims_system.transaction VALUES (21017, 11004, 66, '2022-01-09', 'body shop', 390.00);
INSERT INTO claims_system.transaction VALUES (21018, 11004, 77, '2022-01-09', 'OEM exhaust supplier', 650.00);
INSERT INTO claims_system.transaction VALUES (21019, 11033, 66, '2022-01-10', 'body shop', 1800.00);
INSERT INTO claims_system.transaction VALUES (21020, 11034, 64, '2022-01-13', 'tow truck company', 400.00);
INSERT INTO claims_system.transaction VALUES (21021, 11034, 22, '2022-01-13', 'onward travel cost', 20.00);
INSERT INTO claims_system.transaction VALUES (21022, 11061, 40, '2022-01-23', 'set claim cost', 300.00);
INSERT INTO claims_system.transaction VALUES (21025, 11036, 70, '2022-01-14', 'rentacarz', 255.00);
INSERT INTO claims_system.transaction VALUES (21026, 11062, 41, '2022-01-26', 'set claim cost', 300.00);
INSERT INTO claims_system.transaction VALUES (21027, 11006, 66, '2022-02-04', 'body shop', 750.00);
INSERT INTO claims_system.transaction VALUES (21028, 11006, 73, '2022-02-04', 'vehicle locks', 115.00);
INSERT INTO claims_system.transaction VALUES (21029, 11037, 66, '2022-03-07', 'body shop', 1900.00);
INSERT INTO claims_system.transaction VALUES (21030, 11063, 42, '2022-03-24', 'set claim cost', 600.00);
INSERT INTO claims_system.transaction VALUES (21032, 11007, 74, '2022-01-27', 'auto supplies for numberplate', 65.00);
INSERT INTO claims_system.transaction VALUES (21034, 11038, 74, '2022-04-02', 'auto supplies for numberplate', 70.00);
INSERT INTO claims_system.transaction VALUES (21035, 11008, 66, '2022-01-20', 'body shop', 1300.00);
INSERT INTO claims_system.transaction VALUES (21036, 11039, 66, '2022-01-20', 'body shop', 1800.00);
INSERT INTO claims_system.transaction VALUES (21037, 11040, 70, '2022-01-24', 'rentacarz', 250.00);
INSERT INTO claims_system.transaction VALUES (21038, 11041, 61, '2022-01-28', 'tow truck company', 2050.00);
INSERT INTO claims_system.transaction VALUES (21039, 11041, 26, '2022-01-28', 'onward travel cost', 45.00);
INSERT INTO claims_system.transaction VALUES (21041, 11009, 74, '2022-01-11', 'auto supplies for numberplate', 65.00);
INSERT INTO claims_system.transaction VALUES (21042, 11010, 70, '2022-01-19', 'rentacarz', 275.00);
INSERT INTO claims_system.transaction VALUES (21044, 11011, 66, '2022-01-14', 'body shop', 2050.00);
INSERT INTO claims_system.transaction VALUES (21045, 11043, 66, '2022-01-18', 'body shop', 2000.00);
INSERT INTO claims_system.transaction VALUES (21048, 11044, 74, '2022-02-11', 'auto supplies for numberplate', 55.00);
INSERT INTO claims_system.transaction VALUES (21049, 11013, 66, '2022-01-12', 'body shop', 1980.00);
INSERT INTO claims_system.transaction VALUES (21050, 11013, 74, '2022-01-12', 'auto supplies for numberplate', 65.00);
INSERT INTO claims_system.transaction VALUES (21051, 11014, 70, '2022-02-01', 'rentacarz', 300.00);
INSERT INTO claims_system.transaction VALUES (21052, 11045, 66, '2022-03-04', 'body shop', 1788.00);
INSERT INTO claims_system.transaction VALUES (21053, 11045, 74, '2022-03-04', 'auto supplies for numberplate', 65.00);
INSERT INTO claims_system.transaction VALUES (21054, 11079, 74, '2022-03-21', 'electrical shop', 320.00);
INSERT INTO claims_system.transaction VALUES (21055, 11080, 76, '2022-03-08', 'Dixy Phones', 700.00);
INSERT INTO claims_system.transaction VALUES (21056, 11081, 67, '2022-03-17', 'wheel supplier', 1800.00);
INSERT INTO claims_system.transaction VALUES (21057, 11082, 74, '2022-04-22', 'Hallyfords', 76.00);
INSERT INTO claims_system.transaction VALUES (21058, 11083, 74, '2022-02-05', 'Hallyfords', 226.00);
INSERT INTO claims_system.transaction VALUES (21060, 11085, 76, '2022-02-13', 'Apple Inc.', 1050.00);
INSERT INTO claims_system.transaction VALUES (21061, 11086, 66, '2022-02-03', 'body shop', 2040.00);
INSERT INTO claims_system.transaction VALUES (21063, 11088, 66, '2022-02-09', 'body shop', 1600.00);
INSERT INTO claims_system.transaction VALUES (21064, 11089, 70, '2022-02-21', 'rentacarz', 300.00);
INSERT INTO claims_system.transaction VALUES (21066, 11091, 70, '2022-03-17', 'rentacarz', 290.00);
INSERT INTO claims_system.transaction VALUES (21068, 11064, 74, '2022-02-15', 'Audi cable fitting', 79.00);
INSERT INTO claims_system.transaction VALUES (21069, 11065, 75, '2022-03-11', 'motorglaze fee', 170.00);
INSERT INTO claims_system.transaction VALUES (21070, 11065, 74, '2022-03-11', 'Renault window lug', 65.00);
INSERT INTO claims_system.transaction VALUES (21071, 11066, 66, '2022-02-23', 'body shop', 390.00);
INSERT INTO claims_system.transaction VALUES (21073, 11068, 75, '2022-04-23', 'motorglaze fee', 280.00);
INSERT INTO claims_system.transaction VALUES (21074, 11069, 66, '2022-03-25', 'body shop', 290.00);
INSERT INTO claims_system.transaction VALUES (21077, 11016, 70, '2022-02-02', 'rentacarz', 340.00);
INSERT INTO claims_system.transaction VALUES (21078, 11017, 72, '2022-02-06', 'legal services contact', 495.00);
INSERT INTO claims_system.transaction VALUES (21080, 11018, 66, '2022-02-19', 'body shop', 2700.00);
INSERT INTO claims_system.transaction VALUES (21081, 11018, 74, '2022-02-19', 'auto supplies for numberplate', 55.00);
INSERT INTO claims_system.transaction VALUES (21082, 11019, 70, '2022-02-27', 'rentacarz', 360.00);
INSERT INTO claims_system.transaction VALUES (21083, 11047, 66, '2022-03-07', 'body shop', 2200.00);
INSERT INTO claims_system.transaction VALUES (21084, 11048, 70, '2022-03-14', 'rentacarz', 410.00);
INSERT INTO claims_system.transaction VALUES (21085, 11049, 64, '2022-03-22', 'tow truck company', 450.00);
INSERT INTO claims_system.transaction VALUES (21086, 11049, 32, '2022-03-22', 'onward travel cost', 35.00);
INSERT INTO claims_system.transaction VALUES (21089, 11021, 66, '2022-02-07', 'body shop', 1700.00);
INSERT INTO claims_system.transaction VALUES (21090, 11022, 70, '2022-02-17', 'rentacarz', 250.00);
INSERT INTO claims_system.transaction VALUES (21091, 11051, 66, '2022-02-26', 'body shop', 1900.00);
INSERT INTO claims_system.transaction VALUES (21092, 11051, 74, '2022-02-26', 'auto supplies for numberplate', 55.00);
INSERT INTO claims_system.transaction VALUES (21093, 11052, 70, '2022-04-16', 'rentacarz', 267.00);
INSERT INTO claims_system.transaction VALUES (21095, 11023, 74, '2022-03-26', 'auto supplies for numberplate', 55.00);
INSERT INTO claims_system.transaction VALUES (21096, 11024, 70, '2022-04-07', 'rentacarz', 300.00);
INSERT INTO claims_system.transaction VALUES (21097, 11025, 61, '2022-04-07', 'tow truck company', 450.00);
INSERT INTO claims_system.transaction VALUES (21098, 11025, 17, '2022-04-07', 'onward travel cost', 55.00);
INSERT INTO claims_system.transaction VALUES (21099, 11026, 72, '2022-04-09', 'legal services contact', 600.00);
INSERT INTO claims_system.transaction VALUES (21101, 11053, 74, '2022-04-10', 'auto supplies for numberplate', 60.00);
INSERT INTO claims_system.transaction VALUES (21102, 11054, 70, '2022-04-25', 'rentacarz', 300.00);
INSERT INTO claims_system.transaction VALUES (21103, 11027, 66, '2022-02-22', 'body shop', 1877.00);
INSERT INTO claims_system.transaction VALUES (21104, 11055, 66, '2022-03-07', 'body shop', 2100.00);
INSERT INTO claims_system.transaction VALUES (21105, 11056, 70, '2022-04-01', 'rentacarz', 340.00);
INSERT INTO claims_system.transaction VALUES (21106, 11092, 66, '2022-02-24', 'body shop', 1500.00);
INSERT INTO claims_system.transaction VALUES (21108, 11094, 66, '2022-03-20', 'body shop', 80.00);
INSERT INTO claims_system.transaction VALUES (21109, 11095, 74, '2022-01-26', 'Hallyfords', 330.00);
INSERT INTO claims_system.transaction VALUES (21111, 11097, 76, '2022-01-28', 'Dixy Phones', 550.00);
INSERT INTO claims_system.transaction VALUES (21112, 11071, 66, '2022-01-29', 'body shop', 4000.00);
INSERT INTO claims_system.transaction VALUES (21114, 11073, 75, '2022-01-31', 'motorglaze fee', 300.00);
INSERT INTO claims_system.transaction VALUES (21115, 11074, 66, '2022-02-01', 'body shop', 450.00);
INSERT INTO claims_system.transaction VALUES (21117, 11076, 75, '2022-02-02', 'motorglaze fee', 200.00);
INSERT INTO claims_system.transaction VALUES (21118, 11077, 66, '2022-01-26', 'body shop', 1300.00);
INSERT INTO claims_system.transaction VALUES (21119, 11078, 70, '2022-02-03', 'rentacarz', 350.00);
INSERT INTO claims_system.transaction VALUES (22002, 12001, 73, '2022-01-28', 'vehicle locks', 350);
INSERT INTO claims_system.transaction VALUES (22004, 12028, 74, '2022-02-07', 'auto supplies for numberplate', 55);
INSERT INTO claims_system.transaction VALUES (22005, 12029, 70, '2022-02-09', 'rentacarz', 290);
INSERT INTO claims_system.transaction VALUES (22008, 12002, 66, '2022-03-26', 'body shop', 1900);
INSERT INTO claims_system.transaction VALUES (22009, 12002, 74, '2022-03-26', 'auto supplies for numberplate', 55);
INSERT INTO claims_system.transaction VALUES (22010, 12030, 66, '2022-04-16', 'body shop', 2355);
INSERT INTO claims_system.transaction VALUES (22011, 12030, 74, '2022-04-16', 'auto supplies for numberplate', 65);
INSERT INTO claims_system.transaction VALUES (22015, 12032, 70, '2022-03-11', 'rentacarz', 309);
INSERT INTO claims_system.transaction VALUES (22017, 12004, 66, '2022-02-03', 'body shop', 390);
INSERT INTO claims_system.transaction VALUES (22018, 12004, 77, '2022-02-03', 'OEM exhaust supplier', 650);
INSERT INTO claims_system.transaction VALUES (22019, 12033, 66, '2022-02-04', 'body shop', 1800);
INSERT INTO claims_system.transaction VALUES (22020, 12034, 64, '2022-02-07', 'tow truck company', 400);
INSERT INTO claims_system.transaction VALUES (22021, 12034, 22, '2022-02-07', 'onward travel cost', 20);
INSERT INTO claims_system.transaction VALUES (22025, 12036, 70, '2022-02-08', 'rentacarz', 255);
INSERT INTO claims_system.transaction VALUES (22027, 12006, 66, '2022-03-01', 'body shop', 750);
INSERT INTO claims_system.transaction VALUES (22028, 12006, 73, '2022-03-01', 'vehicle locks', 115);
INSERT INTO claims_system.transaction VALUES (22029, 12037, 66, '2022-04-01', 'body shop', 1900);
INSERT INTO claims_system.transaction VALUES (22032, 12007, 74, '2022-02-21', 'auto supplies for numberplate', 65);
INSERT INTO claims_system.transaction VALUES (22034, 12038, 74, '2022-04-27', 'auto supplies for numberplate', 70);
INSERT INTO claims_system.transaction VALUES (22035, 12008, 66, '2022-02-14', 'body shop', 1300);
INSERT INTO claims_system.transaction VALUES (22036, 12039, 66, '2022-02-14', 'body shop', 1800);
INSERT INTO claims_system.transaction VALUES (22037, 12040, 70, '2022-02-18', 'rentacarz', 250);
INSERT INTO claims_system.transaction VALUES (22038, 12041, 61, '2022-02-22', 'tow truck company', 2050);
INSERT INTO claims_system.transaction VALUES (22039, 12041, 26, '2022-02-22', 'onward travel cost', 45);
INSERT INTO claims_system.transaction VALUES (22041, 12009, 74, '2022-02-05', 'auto supplies for numberplate', 65);
INSERT INTO claims_system.transaction VALUES (22042, 12010, 70, '2022-02-13', 'rentacarz', 275);
INSERT INTO claims_system.transaction VALUES (22044, 12011, 66, '2022-02-08', 'body shop', 2050);
INSERT INTO claims_system.transaction VALUES (22045, 12043, 66, '2022-02-12', 'body shop', 2000);
INSERT INTO claims_system.transaction VALUES (22048, 12044, 74, '2022-03-08', 'auto supplies for numberplate', 55);
INSERT INTO claims_system.transaction VALUES (22049, 12013, 66, '2022-02-06', 'body shop', 1980);
INSERT INTO claims_system.transaction VALUES (22050, 12013, 74, '2022-02-06', 'auto supplies for numberplate', 65);
INSERT INTO claims_system.transaction VALUES (22051, 12014, 70, '2022-02-26', 'rentacarz', 300);
INSERT INTO claims_system.transaction VALUES (22052, 12045, 66, '2022-03-29', 'body shop', 1788);
INSERT INTO claims_system.transaction VALUES (22053, 12045, 74, '2022-03-29', 'auto supplies for numberplate', 65);
INSERT INTO claims_system.transaction VALUES (22054, 12079, 74, '2022-04-15', 'electrical shop', 320);
INSERT INTO claims_system.transaction VALUES (21001, 11001, 63, '2022-01-03', 'body shop', 2800.00);
INSERT INTO claims_system.transaction VALUES (21003, 11028, 63, '2022-01-13', 'body shop', 3920.00);
INSERT INTO claims_system.transaction VALUES (21013, 11003, 63, '2022-01-11', 'body shop', 8820.00);
INSERT INTO claims_system.transaction VALUES (21014, 11031, 63, '2022-02-03', 'body shop', 3220.00);
INSERT INTO claims_system.transaction VALUES (21023, 11005, 63, '2022-01-08', 'body shop', 1540.00);
INSERT INTO claims_system.transaction VALUES (21024, 11035, 63, '2022-01-09', 'body shop', 1470.00);
INSERT INTO claims_system.transaction VALUES (21031, 11007, 63, '2022-01-27', 'body shop', 2618.00);
INSERT INTO claims_system.transaction VALUES (21033, 11038, 63, '2022-04-02', 'body shop', 2660.00);
INSERT INTO claims_system.transaction VALUES (21040, 11009, 63, '2022-01-11', 'body shop', 1540.00);
INSERT INTO claims_system.transaction VALUES (21043, 11042, 63, '2022-02-03', 'body shop', 2520.00);
INSERT INTO claims_system.transaction VALUES (21046, 11012, 63, '2022-01-17', 'body shop', 3920.00);
INSERT INTO claims_system.transaction VALUES (21047, 11044, 63, '2022-02-11', 'body shop', 3080.00);
INSERT INTO claims_system.transaction VALUES (21059, 11084, 63, '2022-02-05', 'body shop', 238.00);
INSERT INTO claims_system.transaction VALUES (21062, 11087, 63, '2022-04-11', 'body shop', 980.00);
INSERT INTO claims_system.transaction VALUES (21065, 11090, 63, '2022-02-25', 'body shop', 2100.00);
INSERT INTO claims_system.transaction VALUES (21067, 11064, 63, '2022-02-15', 'body shop', 280.00);
INSERT INTO claims_system.transaction VALUES (21072, 11067, 63, '2022-04-03', 'body shop', 1120.00);
INSERT INTO claims_system.transaction VALUES (21075, 11070, 63, '2022-04-04', 'body shop', 1540.00);
INSERT INTO claims_system.transaction VALUES (21076, 11015, 63, '2022-02-02', 'body shop', 2660.00);
INSERT INTO claims_system.transaction VALUES (21079, 11046, 63, '2022-02-21', 'body shop', 2380.00);
INSERT INTO claims_system.transaction VALUES (21087, 11020, 63, '2022-03-05', 'body shop', 2520.00);
INSERT INTO claims_system.transaction VALUES (21088, 11050, 63, '2022-03-26', 'body shop', 2940.00);
INSERT INTO claims_system.transaction VALUES (21094, 11023, 63, '2022-03-26', 'body shop', 1680.00);
INSERT INTO claims_system.transaction VALUES (21100, 11053, 63, '2022-04-10', 'body shop', 2660.00);
INSERT INTO claims_system.transaction VALUES (21107, 11093, 63, '2022-02-20', 'body shop', 2177.00);
INSERT INTO claims_system.transaction VALUES (21110, 11096, 63, '2022-01-27', 'body shop', 210.00);
INSERT INTO claims_system.transaction VALUES (21113, 11072, 63, '2022-01-30', 'body shop', 1540.00);
INSERT INTO claims_system.transaction VALUES (21116, 11075, 63, '2022-01-21', 'body shop', 238.00);
INSERT INTO claims_system.transaction VALUES (22001, 12001, 63, '2022-01-28', 'body shop', 2800.00);
INSERT INTO claims_system.transaction VALUES (22003, 12028, 63, '2022-02-07', 'body shop', 3920.00);
INSERT INTO claims_system.transaction VALUES (22013, 12003, 63, '2022-02-05', 'body shop', 8820.00);
INSERT INTO claims_system.transaction VALUES (22014, 12031, 63, '2022-02-28', 'body shop', 3220.00);
INSERT INTO claims_system.transaction VALUES (22023, 12005, 63, '2022-02-02', 'body shop', 1540.00);
INSERT INTO claims_system.transaction VALUES (22024, 12035, 63, '2022-02-03', 'body shop', 1470.00);
INSERT INTO claims_system.transaction VALUES (22031, 12007, 63, '2022-02-21', 'body shop', 2618.00);
INSERT INTO claims_system.transaction VALUES (22033, 12038, 63, '2022-04-27', 'body shop', 2660.00);
INSERT INTO claims_system.transaction VALUES (22040, 12009, 63, '2022-02-05', 'body shop', 1540.00);
INSERT INTO claims_system.transaction VALUES (22043, 12042, 63, '2022-02-28', 'body shop', 2520.00);
INSERT INTO claims_system.transaction VALUES (22046, 12012, 63, '2022-02-11', 'body shop', 3920.00);
INSERT INTO claims_system.transaction VALUES (22047, 12044, 63, '2022-03-08', 'body shop', 3080.00);
INSERT INTO claims_system.transaction VALUES (22006, 12057, 137, '2022-02-11', 'care expense', 7000);
INSERT INTO claims_system.transaction VALUES (22007, 12058, 137, '2022-02-13', 'set claim cost', 300);
INSERT INTO claims_system.transaction VALUES (22012, 12059, 138, '2022-05-06', 'set claim cost', 340);
INSERT INTO claims_system.transaction VALUES (22016, 12060, 139, '2022-03-26', 'set claim cost', 400);
INSERT INTO claims_system.transaction VALUES (22022, 12061, 140, '2022-02-17', 'set claim cost', 300);
INSERT INTO claims_system.transaction VALUES (22026, 12062, 141, '2022-02-20', 'set claim cost', 300);
INSERT INTO claims_system.transaction VALUES (22030, 12063, 142, '2022-04-18', 'set claim cost', 600);


--
-- TOC entry 3629 (class 0 OID 83300)
-- Dependencies: 218
-- Data for Name: policy_contact_detail; Type: TABLE DATA; Schema: policy_system; Owner: postgres
--

INSERT INTO policy_system.policy_contact_detail VALUES (1019, 'Austin', 'Walter Reilly', '1982-10-10', '(03427) 3613416', 1461, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1020, 'Octavia', 'Abra Velez', '1993-04-23', '(037851) 222261', 1465, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1021, 'Aphrodite', 'Karleigh Head', '1962-05-04', '(08174) 9836285', 1439, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1022, 'Tiger', 'Lucas Love', '1964-12-21', '(09281) 9704052', 1402, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1023, 'Hayley', 'Laura Barton', '1978-11-20', '(031667) 918722', 1464, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1024, 'Tobias', 'Yvette Buckley', '1967-08-08', '(05710) 1413687', 1455, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1025, 'Samuel', 'Lesley Larson', '1993-09-02', '(037018) 707749', 1407, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1026, 'Denise', 'Yetta Jackson', '2000-03-10', '(05110) 8963510', 1410, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1027, 'Tarik', 'Orlando Edwards', '1991-01-17', '(037846) 402816', 1435, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1028, 'Evelyn', 'Tate Lara', '1981-03-01', '(02984) 0899944', 1488, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1029, 'Colorado', 'Quintessa Cook', '2002-01-13', '(038325) 863570', 1417, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1030, 'Susan', 'Rina Harrington', '1978-12-31', '(031724) 552407', 1402, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1031, 'Carl', 'Avram Jefferson', '1967-12-10', '(031711) 286703', 1482, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1032, 'Adena', 'Magee Anderson', '1975-11-19', '(06118) 3435238', 1472, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1033, 'Aileen', 'Yoshio Christian', '1981-03-12', '(03813) 3844254', 1445, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1034, 'Basia', 'Mohammad Kerr', '2000-10-20', '(034414) 536852', 1435, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1035, 'Raymond', 'Forrest Torres', '1993-01-07', '(05329) 8332229', 1409, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1036, 'Ezra', 'Wesley Conley', '1974-04-04', '(038309) 846767', 1418, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1037, 'Kuame', 'Davis Maynard', '1970-09-20', '(08435) 8838670', 1410, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1038, 'Catherine', 'Hamilton Raymond', '1983-11-13', '(03242) 1311776', 1488, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1039, 'Illiana', 'Dolan Swanson', '1974-12-18', '(034753) 434393', 1443, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1040, 'Timon', 'Brandon Espinoza', '1967-01-09', '(08414) 2314579', 1461, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1041, 'Denise', 'Reece Donaldson', '1974-08-28', '(031153) 658568', 1420, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1042, 'Lydia', 'Nasim Combs', '1983-02-15', '(07325) 3215309', 1416, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1043, 'Stewart', 'Charissa Jordan', '1965-03-09', '(07140) 5673766', 1473, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1044, 'Myra', 'Imelda Francis', '1985-08-01', '(07568) 2651164', 1465, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1045, 'Aurelia', 'Gary Crane', '1972-06-17', '(035831) 651609', 1437, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1046, 'Ciara', 'Denton Franco', '1995-09-27', '(034866) 757965', 1472, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1047, 'Kuame', 'Wyatt Hawkins', '1988-07-20', '(036232) 527452', 1460, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1048, 'Cairo', 'Hall Chavez', '1963-11-25', '(034697) 924137', 1410, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1049, 'Ira', 'Marah Pena', '1984-02-20', '(03690) 8566656', 1450, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1050, 'Sawyer', 'Victoria Bean', '1967-07-23', '(07521) 0962788', 1476, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1051, 'Aurelia', 'Kylan Woodward', '1993-12-16', '(04423) 7623888', 1406, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1052, 'Wade', 'Slade Bryant', '1986-03-29', '(033613) 358280', 1465, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1053, 'Zahir', 'Brennan Velez', '1986-03-02', '(036674) 546783', 1485, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1054, 'Odette', 'Palmer Ellison', '1993-07-16', '(038091) 183841', 1430, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1055, 'Brynn', 'Louis Howell', '1971-02-10', '(034238) 014575', 1449, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1056, 'Gannon', 'Fulton Talley', '1983-03-09', '(03515) 0106386', 1488, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1057, 'Elvis', 'Cedric Russell', '1979-05-09', '(032456) 528153', 1450, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1058, 'Ferdinand', 'Jennifer Oneal', '1992-04-26', '(03325) 8906868', 1417, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1059, 'Emery', 'Rooney Acevedo', '1982-01-25', '(04286) 3943766', 1411, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1060, 'Aminah', 'Zahra', '1996-03-12', '(033675) 574065', 1466, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1119, 'Wilma', 'Eve', '1984-07-07', '(049) 41233377', 1512, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1120, 'Price', 'Victoria', '1978-02-24', '(037921) 166631', 1513, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1121, 'Haviva', 'Barclay', '1997-10-17', '(03151) 1222156', 1514, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1122, 'Clementine', 'Jonas', '1974-09-08', '(00973) 7243360', 1515, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1123, 'Laurel', 'Josephine', '1982-02-19', '(038834) 474123', 1516, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1124, 'Maris', 'Flynn', '1982-07-03', '(0747) 93366247', 1517, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1125, 'Ezekiel', 'Jack', '1988-05-22', '(039837) 677221', 1518, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1126, 'William', 'Barry', '1989-08-25', '(036233) 656772', 1519, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1127, 'Marsden', 'Wyoming', '1979-12-27', '(05276) 5972755', 1520, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1128, 'Justine', 'Roanna', '1992-03-12', '(081) 97912959', 1521, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1129, 'Destiny', 'Malachi', '1990-06-25', '(01807) 9895496', 1522, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1130, 'Catherine', 'Joseph', '1984-12-11', '(0664) 23844903', 1523, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1150, 'Hedy', 'Miriam', '1991-04-04', '(02411) 4967113', 1537, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1202, 'Kieren', 'Knight', '1967-10-19', '(03151) 1233445', 1514, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1203, 'Holly', 'Lloyd', '1970-09-10', '(0545) 7243360', 1515, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1204, 'Alicia', 'Malik', '1961-02-12', '(038834) 343466', 1516, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1205, 'Srini', 'Davids', '1970-07-03', '(0545) 93366247', 1517, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1206, 'Lilly', 'Phillips', '1955-07-22', '(039837) 465366', 1518, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1207, 'Andrew', 'State', '1969-01-01', '(03453) 656772', 1519, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1208, 'Jack', 'Trades', '1988-12-20', '(05276) 657887', 1520, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1209, 'Jill', 'Hill', '1993-03-11', '(0665) 97912959', 1521, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1210, 'Bo', 'Peeps', '1990-06-25', '(01807) 4343666', 1522, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1211, 'Wolf', 'Piggs', '1984-09-11', '(02345) 23844903', 1523, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1212, 'Snowy', 'Whites', '1991-04-04', '(02411) 325555', 1537, NULL, 'PRIVATE');
INSERT INTO policy_system.policy_contact_detail VALUES (1201, 'Gianna', 'Lee', '1968-02-28', '(043244) 166631', 1513, NULL, 'PRIVATE');


--
-- TOC entry 3470 (class 2606 OID 58701)
-- Name: address address_pkey; Type: CONSTRAINT; Schema: claims_system; Owner: postgres
--

ALTER TABLE ONLY claims_system.address
    ADD CONSTRAINT address_pkey PRIMARY KEY (id);


--
-- TOC entry 3472 (class 2606 OID 58717)
-- Name: claim_event claim_event_pkey; Type: CONSTRAINT; Schema: claims_system; Owner: postgres
--

ALTER TABLE ONLY claims_system.claim_event
    ADD CONSTRAINT claim_event_pkey PRIMARY KEY (id);


--
-- TOC entry 3474 (class 2606 OID 58729)
-- Name: financial_exposure financial_exposure_pkey; Type: CONSTRAINT; Schema: claims_system; Owner: postgres
--

ALTER TABLE ONLY claims_system.financial_exposure
    ADD CONSTRAINT financial_exposure_pkey PRIMARY KEY (id);


--
-- TOC entry 3480 (class 2606 OID 75109)
-- Name: handler handler_pkey; Type: CONSTRAINT; Schema: claims_system; Owner: postgres
--

ALTER TABLE ONLY claims_system.handler
    ADD CONSTRAINT handler_pkey PRIMARY KEY (id);


--
-- TOC entry 3478 (class 2606 OID 66899)
-- Name: contact new_contact_pkey; Type: CONSTRAINT; Schema: claims_system; Owner: postgres
--

ALTER TABLE ONLY claims_system.contact
    ADD CONSTRAINT new_contact_pkey PRIMARY KEY (id);


--
-- TOC entry 3476 (class 2606 OID 58741)
-- Name: transaction transaction_pkey; Type: CONSTRAINT; Schema: claims_system; Owner: postgres
--

ALTER TABLE ONLY claims_system.transaction
    ADD CONSTRAINT transaction_pkey PRIMARY KEY (id);


--
-- TOC entry 3482 (class 2606 OID 83305)
-- Name: policy_contact_detail policy_contact_pkey; Type: CONSTRAINT; Schema: policy_system; Owner: postgres
--

ALTER TABLE ONLY policy_system.policy_contact_detail
    ADD CONSTRAINT policy_contact_pkey PRIMARY KEY (id);


-- added 28th Nov 2024. Missing PK
ALTER TABLE ONLY claims_system.claim 
    ADD CONSTRAINT claim_pkey PRIMARY KEY (id);

-- Completed on 2023-10-02 00:39:06 BST

--
-- PostgreSQL database dump complete
--

select 'claims_system.address table' AS table_name,count(*) AS Record_Count FROM claims_system.address
UNION
select 'claims_system.claim table' AS table_name,count(*) AS Record_Count FROM  claims_system.claim
UNION
select 'claims_system.claim_event table',count(*) from claims_system.claim_event
UNION
select 'claims_system.contact table',count(*) from claims_system.contact
UNION
select 'claims_system.financial_exposure table',count(*) from claims_system.financial_exposure
UNION
select 'claims_system.handler table',count(*) from claims_system.handler
UNION
select 'claims_system.transaction table',count(*) from claims_system.transaction
UNION
select 'policy_system.policy_contact_detail table  ',count(*) from policy_system.policy_contact_detail;


--
-- (C) Copyright 2023 I Rahim All Rights Reserved. No part of this course may be distributed.
-- 
