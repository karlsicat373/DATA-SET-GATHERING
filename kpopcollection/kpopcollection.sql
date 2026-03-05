--
-- Database: `kpopcollection`
-- K-pop Idol Collection CMS
-- Artists: IU (Lee Ji-eun), aespa, NewJeans, IVE
-- 6 Categories (2 rows of 3): Photocards | Songs | Dramas | Albums | Concerts | Music Videos
-- --------------------------------------------------------

--
-- Table structure for table `article`
--

CREATE TABLE `article` (
  `id` int(11) NOT NULL,
  `title` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `summary` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `category_id` int(11) NOT NULL,
  `member_id` int(11) NOT NULL,
  `image_id` int(11) DEFAULT NULL,
  `published` tinyint(4) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `article`
--

INSERT INTO `article` (`id`, `title`, `summary`, `content`, `created`, `category_id`, `member_id`, `image_id`, `published`) VALUES

-- ============================================================
-- CATEGORY 1: PHOTOCARDS  (ids 1–6)
-- ============================================================
(1, 'IU Lilac Era Photocard Set',
    'Official photocards from IU''s fifth studio album release',
    'The Lilac era photocard set was released alongside IU''s fifth studio album in March 2021. Featuring soft pastel photography with IU in elegant floral settings, these cards became among the most sought-after collectibles in the K-pop photocard trading community. The set includes four versions — A, B, C, and D — each showcasing a distinct outfit and complementary color palette. Mint-condition full sets have steadily risen in value and are considered premium pieces in serious IU collections.',
    '2024-01-10 09:00:00', 1, 1, 1, 1),

(2, 'aespa MY WORLD Photocard Binder',
    'Full photocard binder from aespa''s MY WORLD mini-album',
    'The MY WORLD photocard binder was released as part of aespa''s third mini-album package in May 2023. Each of the four members — Karina, Giselle, Winter, and Ningning — appears in two distinct concepts across eight total cards, one set styled in the hyper-real aesthetic of their SM CULTURE UNIVERSE lore and another in a softer, more personal off-concept shoot. The binder''s holographic cover and premium card stock have made it one of the most visually striking official binders in fourth-generation K-pop.',
    '2024-01-18 10:30:00', 1, 2, 2, 1),

(3, 'NewJeans OMG Photocard Set',
    'Rare photocards from the OMG mini-album release',
    'The OMG mini-album photocard set captures NewJeans in the Y2K-influenced aesthetic that defined their breakthrough era. Each of the five members — Minji, Hanni, Danielle, Haerin, and Hyein — has two card versions per album copy, making complete sets of all ten cards a genuine challenge to assemble. The soft-focus photography and deliberate film grain treatment give these cards a distinctly nostalgic quality that stands apart from the sleeker production values typical of fourth-generation K-pop.',
    '2024-01-25 14:00:00', 1, 3, 3, 1),

(4, 'IVE LOVE DIVE Photocard Set',
    'Photocards from IVE''s breakout single LOVE DIVE',
    'The LOVE DIVE photocard set accompanied IVE''s second single album released in April 2022. Styled in pearl-toned elegance with each member — Yujin, Gaeul, Rei, Wonyoung, Liz, and Leeseo — photographed against marble and reflective surfaces, the visual concept perfectly echoes the song''s mythology-inspired themes. With six members generating multiple versions, complete master sets are a significant undertaking and a badge of honour in the IVE collector community.',
    '2024-02-05 11:15:00', 1, 1, 4, 1),

(5, 'IU Celebrity Lenticular Photocard',
    'Special lenticular promotional photocard from the Celebrity single',
    'Issued as a promotional item for IU''s Celebrity single release, this lenticular photocard shifts between two images depending on the viewing angle — one showing IU alone on an empty stage bathed in gold light, the other revealing her surrounded by fans. It is one of the very few lenticular photocards in IU''s official discography merchandise, and its limited production run makes it consistently one of the most requested cards in photocard trading communities internationally.',
    '2024-02-15 09:30:00', 1, 2, 5, 1),

(6, 'aespa Drama Concept Photocard Set',
    'Limited photocards from aespa''s Drama single release',
    'The Drama single photocard set released in November 2023 features aespa in their most theatrically styled shoot to date. Inspired by classic Hollywood cinematography, each member is photographed in dramatic chiaroscuro lighting against velvet backdrops. Karina''s version in particular became one of the most traded photocards of 2023 across platforms including Photocard Trader and K-pop photocard subreddits. The set includes standard and holographic foil variants.',
    '2024-03-02 14:00:00', 1, 3, 6, 1),

-- ============================================================
-- CATEGORY 2: SONGS / DISCOGRAPHY  (ids 7–12)
-- ============================================================
(7, 'IU — Good Day',
    'IU''s iconic triple-high-note breakthrough hit from 2010',
    'Good Day, released in November 2010, is the song that launched IU into national stardom across South Korea. The track is legendary for its live performance demands — three consecutive high notes in the final chorus — which IU famously executed without error on live television broadcasts multiple times. Produced by Lee Min-soo, it topped the Gaon Chart and remains one of the defining K-pop songs of the 2010s. It is still performed at every IU concert and receives one of the loudest audience reactions of any song in her catalogue.',
    '2024-01-12 08:00:00', 2, 1, 7, 1),

(8, 'aespa — Supernova',
    'aespa''s explosive pre-release single ahead of Armageddon',
    'Supernova, released in May 2024 as the pre-release single for aespa''s first studio album Armageddon, became one of the biggest K-pop songs of the year. Its relentless energy, rapid-fire verse delivery, and a chorus built for stadium-scale crowds demonstrated aespa at their most commanding. The track debuted at number one on the Melon realtime chart and became one of the fastest aespa songs to reach 100 million streams on Spotify, cementing the group''s position as SM Entertainment''s flagship fourth-generation act.',
    '2024-01-22 10:00:00', 2, 2, 8, 1),

(9, 'NewJeans — Hype Boy',
    'The debut track that made NewJeans an overnight phenomenon',
    'Hype Boy was one of four tracks released simultaneously with NewJeans''s debut in July 2022, and it quickly became their defining breakout hit. Its combination of early 2000s R&B production, breezy vocal harmonies, and an irresistibly catchy hook felt genuinely fresh in the K-pop landscape at the time. Four separate music video versions were released — one centred on each member — each carrying a slightly different narrative thread. Hype Boy put NewJeans and ADOR''s creative vision on the global map within days.',
    '2024-02-01 09:00:00', 2, 3, 9, 1),

(10, 'IVE — ELEVEN',
    'IVE''s unforgettable debut single that launched a new era',
    'ELEVEN was IVE''s debut single, released in December 2021, and it announced the group as one of the most polished debuts in recent K-pop history. The song''s blend of bright synth-pop production, a sophisticated chorus structure, and the charisma of all six members delivered a debut performance rarely matched in the fourth generation. ELEVEN charted for months after release and established the visual and sonic identity that IVE would build on throughout their subsequent run of consecutive hit singles.',
    '2024-02-12 11:00:00', 2, 1, 10, 1),

(11, 'IU — Through the Night',
    'IU''s most beloved slow ballad from the Palette era',
    'Through the Night, released on IU''s Palette album in 2017, is widely regarded as one of her finest compositions and among the most beloved Korean ballads of the decade. A late-night letter addressed to someone from her past, the song layers jazz-influenced piano with gentle strings and IU''s signature delicate vocal runs in the upper register. It became a streaming phenomenon and remains a concert staple — often performed in a stripped-back arrangement that reduces entire arenas to near silence.',
    '2024-02-22 11:00:00', 2, 2, 11, 1),

(12, 'NewJeans — Super Shy',
    'NewJeans'' charming mainstream crossover hit from Get Up',
    'Super Shy, released in July 2023 as part of the Get Up mini-album, became NewJeans'' most commercially successful single to date. Its irresistibly bright production, earworm chorus, and the group''s effortlessly natural performance style made it a crossover hit well beyond typical K-pop audiences. The song charted in multiple non-Asian markets and introduced NewJeans to listeners who had not followed K-pop previously, marking a significant moment in the genre''s ongoing global expansion.',
    '2024-03-05 09:00:00', 2, 3, 12, 1),

-- ============================================================
-- CATEGORY 3: DRAMA / ACTING ROLES  (ids 13–18)
-- ============================================================
(13, 'IU in My Mister (2018)',
    'IU''s career-defining dramatic performance as Lee Ji-an',
    'My Mister is widely considered IU''s finest acting achievement and one of the greatest Korean dramas ever produced. Playing Lee Ji-an — a hardened young woman crushed by debt and a painful history — IU delivers a performance of remarkable restraint and emotional precision across sixteen episodes. The drama aired on tvN in 2018 alongside Lee Sun-kyun and earned IU the Grand Prize at the Baeksang Arts Awards, the most prestigious honour in Korean entertainment. It remains essential viewing for anyone new to K-drama.',
    '2024-01-15 09:00:00', 3, 1, 13, 1),

(14, 'IU in Hotel del Luna (2019)',
    'IU as the immortal and glamorous owner of a ghost hotel',
    'In Hotel del Luna, IU plays Jang Man-wol, a 1,300-year-old woman cursed to manage a hotel for wandering spirits. The role allowed IU to reveal a completely different dimension of her artistry — imperious, tragic, and darkly comedic in equal measure. The drama was one of tvN''s highest-rated shows of 2019 and earned IU a second Baeksang Arts Award nomination. Her elaborately designed wardrobe generated its own media cycle and set new benchmarks for costume design in Korean television.',
    '2024-02-08 10:30:00', 3, 2, 14, 1),

(15, 'IU in Broker (2022)',
    'IU''s critically acclaimed role in Hirokazu Kore-eda''s Cannes film',
    'Broker, directed by legendary Japanese filmmaker Hirokazu Kore-eda, marked IU''s debut in Korean cinema. She plays Moon So-young, a young mother who abandons her newborn at a church baby box and then returns for him. The film premiered at the Cannes Film Festival in 2022, where lead actor Song Kang-ho won Best Actor. IU''s understated, emotionally grounded performance earned widespread critical praise and significantly expanded her reputation beyond the K-pop and K-drama spheres into the international arthouse film community.',
    '2024-03-01 11:00:00', 3, 3, 15, 1),

(16, 'IU in Moon Lovers: Scarlet Heart Ryeo (2016)',
    'IU travels back in time to the Goryeo dynasty royal court',
    'Moon Lovers: Scarlet Heart Ryeo cast IU as Hae Soo, a modern woman transported into the body of a royal court lady in tenth-century Korea. The historical romance required IU to carry emotionally demanding scenes opposite a large ensemble of male leads including Lee Joon-gi and Baekhyun of EXO. While initial reviews were mixed, the drama has since accumulated one of the largest international cult followings of any Korean historical series, particularly across China, Southeast Asia, and Latin America.',
    '2024-03-18 13:00:00', 3, 1, 16, 1),

(17, 'IU in Dream High (2011)',
    'IU''s breakthrough acting debut as an aspiring K-pop singer',
    'Dream High was IU''s first major acting role, in which she played Song Sam-dong, a musically gifted student at a performing arts high school alongside Suzy, Taecyeon, and Kim Soo-hyun in his own early career. While the drama served partly as a showcase for its idol cast, IU''s natural warmth, comedic timing, and genuine musical ability stood out immediately. The series was a massive commercial success and launched IU''s parallel career as an actress, one that would eventually eclipse many of her contemporaries.',
    '2024-04-01 09:00:00', 3, 2, 17, 1),

(18, 'IU in My Dearest Lady (Upcoming)',
    'IU''s anticipated return to K-drama in a new leading role',
    'My Dearest Lady is IU''s highly anticipated return to the K-drama format following the international success of Broker. Details on the full cast and storyline remain limited at time of writing, but the announcement of IU''s casting alone generated significant coverage across Korean entertainment media and international fan communities. Given the trajectory of her acting career — from idol drama to Cannes competition film — anticipation for her next dramatic role is at an all-time high among both UAENA and the wider K-drama audience.',
    '2024-04-15 10:00:00', 3, 3, 18, 1),

-- ============================================================
-- CATEGORY 4: ALBUMS / RELEASES  (ids 19–24)
-- ============================================================
(19, 'IU — Lilac (2021)',
    'IU''s fifth studio album and farewell to her twenties',
    'Lilac, released on March 25, 2021, is IU''s fifth full-length studio album and one of the most anticipated K-pop releases of that year. Spanning eleven tracks, the album moves across dreamy indie-pop, jazz-inflected ballads, and upbeat retro sounds, with every song co-written by IU herself. Features collaborations with BTS''s SUGA, Oh Hyuk, and Colde. It debuted at number one on the Gaon Album Chart, became her best-selling album to date, and received widespread critical acclaim as a cohesive and emotionally complete artistic statement.',
    '2024-01-20 10:00:00', 4, 1, 19, 1),

(20, 'aespa — Armageddon (2024)',
    'aespa''s long-awaited debut full-length studio album',
    'Armageddon, released in May 2024, is aespa''s first full-length studio album and the most ambitious release in their discography. The twelve-track album expands the SM CULTURE UNIVERSE lore that has defined aespa''s identity since debut, while simultaneously delivering some of the group''s most sonically diverse and emotionally varied material to date. Lead single Supernova and title track Armageddon both charted heavily across Korean music charts, and the album debuted inside the top five of the Billboard 200.',
    '2024-02-05 09:00:00', 4, 2, 20, 1),

(21, 'NewJeans — Get Up (2023)',
    'NewJeans'' second mini-album featuring Super Shy, ETA, and Cool With You',
    'Get Up, released in July 2023, is NewJeans''s second mini-album and the release that pushed them from K-pop phenomenon to genuine mainstream global act. The seven-track project contains Super Shy, ETA, and Cool With You — three distinct singles that charted simultaneously across multiple countries. The album''s blend of Jersey club-influenced production, hazy R&B arrangements, and effortlessly cool performances cemented NewJeans as the most sonically innovative act in the fourth generation of K-pop.',
    '2024-02-18 11:30:00', 4, 3, 21, 1),

(22, 'IVE — I''VE IVE (2023)',
    'IVE''s debut full-length album collecting their era-defining singles',
    'I''VE IVE, released in April 2023, is IVE''s first full-length studio album and gathers the six consecutive hit singles that made them the dominant girl group of 2022 and early 2023. Including ELEVEN, LOVE DIVE, After LIKE, and Kitsch alongside new material, the album is both a victory lap and a statement of intent. It debuted at number one on the Gaon Album Chart and earned IVE the Album of the Year award at multiple Korean music ceremonies, an extraordinary achievement for a group in just their second year.',
    '2024-03-10 14:00:00', 4, 1, 22, 1),

(23, 'IU — Palette (2017)',
    'IU''s fourth studio album and defining artistic turning point',
    'Palette, released in April 2017, is widely regarded as the album that fully established IU as a serious singer-songwriter rather than simply a popular idol. Its introspective lyrics, indie-influenced production, and mature themes of self-identity represented a definitive creative leap. Featuring collaborations with G-Dragon, Oh Hyuk, and Zico, it simultaneously reached number one on every major Korean chart on release day. Palette remains the album most frequently cited by Korean music critics and IU''s own peers as a landmark work in her catalogue.',
    '2024-03-25 10:00:00', 4, 2, 23, 1),

(24, 'aespa — MY WORLD (2023)',
    'aespa''s third mini-album featuring the mega-hit Spicy',
    'MY WORLD, released in May 2023, is aespa''s third mini-album and their highest-charting release prior to Armageddon. Lead single Spicy became an immediate fan and casual listener favourite, showcasing a more playful and self-assured side of the group alongside their established conceptual intensity. The mini-album debuted at number one in South Korea and charted in over twenty countries, demonstrating the scale of aespa''s global fanbase ahead of their transition to a full album campaign.',
    '2024-04-08 13:00:00', 4, 3, 24, 1);

-- --------------------------------------------------------
-- CATEGORY 5 & 6 articles added below as IDs 25-36
-- --------------------------------------------------------

INSERT INTO `article` (`id`, `title`, `summary`, `content`, `created`, `category_id`, `member_id`, `image_id`, `published`) VALUES

-- ============================================================
-- CATEGORY 5: CONCERTS / TOURS  (ids 25–30)
-- ============================================================
(25, 'IU — The Golden Hour Concert (2022)',
    'IU''s landmark 10th anniversary concert at Olympic Stadium',
    'The Golden Hour was a two-night concert series held in September 2022 at Seoul Olympic Stadium to mark IU''s tenth anniversary as a solo artist. Headlining the largest venue she had ever performed, IU delivered a thirty-three song setlist spanning her entire career from debut through Lilac. The production design — a massive golden lighting rig, cinematic rear projections, and an in-the-round catwalk stage — was acclaimed as some of the finest concert staging in modern Korean music history. Both nights sold out in under three minutes.',
    '2024-01-28 10:00:00', 5, 1, 25, 1),

(26, 'aespa — 2024 SYNK: PARALLEL LINE Concert',
    'aespa''s biggest headline concert series to date',
    'The SYNK: PARALLEL LINE concert series in 2024 was aespa''s most ambitious live production to date, combining massive LED world-building, holographic KWANGYA set pieces, and the group''s signature blend of precise choreography and powerful vocals. Held across multiple Asian cities and with a Seoul anchor show at KSPO Dome, the concerts expanded the SM CULTURE UNIVERSE lore in real time through concert-exclusive narrative segments. Fan response was unanimous in calling it the best live aespa experience since their debut.',
    '2024-02-20 11:00:00', 5, 2, 26, 1),

(27, 'NewJeans — Bunnies Camp 2024 Fan Concert',
    'NewJeans'' first ever dedicated fan concert experience',
    'Bunnies Camp 2024 was NewJeans''s first standalone fan concert, held at the KSPO Dome in Seoul over two nights in January 2024. Designed to feel intimate compared to a standard arena show, the performance featured acoustic renditions of fan favourites, behind-the-scenes video segments, and spontaneous interaction moments between the members and their fanbase known as Bunnies. A limited live recording was released digitally after the event and quickly became one of the most replayed K-pop concert releases of 2024.',
    '2024-03-05 09:30:00', 5, 3, 27, 1),

(28, 'IVE — The First Fan Concert: IVE MINE (2023)',
    'IVE''s debut fan concert celebrating their first year',
    'IVE MINE, held in February 2023 at Olympic Hall in Seoul, was IVE''s first ever standalone fan concert and took place just fourteen months after their debut. The show featured full live band arrangements of their hit singles, member solo performance stages, and an extended fan engagement segment that demonstrated the genuine warmth between IVE and their fanbase MY FEVE. The rapid ascent from debut to sold-out fan concert in just over a year reflected the extraordinary speed of IVE''s rise in the K-pop landscape.',
    '2024-03-20 14:00:00', 5, 1, 28, 1),

(29, 'IU — H.E.R. World Tour (2019)',
    'IU''s historic first world tour spanning Asia and North America',
    'The H.E.R. World Tour in 2019 was IU''s first venture onto the global concert stage, taking her to cities across South Korea, Japan, the United States, and Southeast Asia. Supporting her H.E.R. extended play, the tour gave international members of UAENA their first opportunity to experience IU live. The North American dates — including Los Angeles and New York — sold out almost immediately, demonstrating for the first time the true geographic scale of IU''s fanbase and setting the stage for The Golden Hour three years later.',
    '2024-04-05 10:00:00', 5, 2, 29, 1),

(30, 'aespa — WELCOME TO MY WORLD Concert (2023)',
    'aespa''s first solo concert series in South Korea',
    'WELCOME TO MY WORLD, held in February 2023 at KSPO Dome in Seoul, was aespa''s first solo headline concert and a milestone in the group''s live performance history. The two-night show featured full stage versions of their catalogue up to that point, including Savage, Next Level, and Black Mamba, alongside elaborate KWANGYA-inspired stage design that brought their SM CULTURE UNIVERSE world to life. The concerts were broadcast live online and attracted millions of simultaneous viewers globally.',
    '2024-04-20 13:00:00', 5, 3, 30, 1),

-- ============================================================
-- CATEGORY 6: MUSIC VIDEOS  (ids 31–36)
-- ============================================================
(31, 'IU — Celebrity MV',
    'A love letter music video from IU to her fans worldwide',
    'The Celebrity music video, directed by Lumpens in January 2021, is a visual love letter from IU to her fanbase UAENA. Inverting the typical fan-to-idol dynamic, the video frames UAENA as the true celebrities in IU''s world, weaving in real fan art, fan messages, and community footage throughout its narrative. The production is warm, golden, and deliberately personal in a way few K-pop music videos attempt. It surpassed 100 million YouTube views within months and is consistently cited as one of the most emotionally resonant K-pop music videos of its era.',
    '2024-01-18 10:00:00', 6, 1, 31, 1),

(32, 'aespa — Black Mamba MV',
    'aespa''s record-breaking debut music video',
    'Black Mamba, released in November 2020, is aespa''s debut music video and the SM Entertainment release that broke the record for most views in 24 hours for a debut K-pop act at the time. The video introduces the SM CULTURE UNIVERSE — a fictional alternate reality inhabited by each member''s digital avatar — through a cinematic narrative combining virtual architecture, high-fashion styling, and the four members'' commanding screen presence. It established aespa as an entirely new kind of K-pop act from their very first frame.',
    '2024-02-10 09:00:00', 6, 2, 32, 1),

(33, 'NewJeans — Attention MV',
    'The understated debut music video that redefined K-pop aesthetics',
    'Attention was NewJeans''s debut music video, released in July 2022, and its visual language sent immediate shockwaves across the K-pop industry. Eschewing the elaborate fantasy sets and synchronised group choreography typical of fourth-generation debuts, the video was shot in a casual, naturalistic style reminiscent of early 2000s teen films. Its deliberate restraint felt genuinely radical in the context of K-pop production values at the time. Creative director Min Hee-jin''s vision was fully and unforgettably realised in a single three-minute clip.',
    '2024-03-01 11:00:00', 6, 3, 33, 1),

(34, 'IVE — LOVE DIVE MV',
    'IVE''s mythology-inspired music video for their breakout single',
    'The LOVE DIVE music video, released in April 2022, is one of the most visually refined productions of the fourth generation of K-pop. Drawing on the myth of Narcissus and themes of self-love and reflection, the video places all six IVE members in white marble environments with water, mirrors, and classical sculpture motifs throughout. Each member''s individual charisma is given dedicated screen time in a way that showed Starship Entertainment''s confidence in their full line-up. The video helped LOVE DIVE become IVE''s first song to reach number one on the Melon chart.',
    '2024-03-15 10:00:00', 6, 1, 34, 1),

(35, 'IU — Strawberry Moon MV',
    'A breathtaking single-take music video for autumn 2021',
    'The Strawberry Moon music video, released in October 2021, is one of the most technically impressive productions in IU''s catalogue. Filmed in a single continuous take with no visible cuts, the camera follows IU through a series of warmly lit interiors and a moonlit night garden as she sings to an absent person. The seamless camera choreography required extensive rehearsals across multiple production days and became a widely discussed topic among cinematography enthusiasts, K-pop fans, and film industry professionals alike upon release.',
    '2024-04-02 10:00:00', 6, 2, 35, 1),

(36, 'aespa — Supernova MV',
    'aespa''s visually explosive pre-release MV for Armageddon era',
    'The Supernova music video, released in May 2024, is aespa at their most visually maximalist. Directed with the scale and pacing of a blockbuster film trailer, the video places all four members inside a disintegrating digital universe that draws directly on the SM CULTURE UNIVERSE narrative established since Black Mamba. Karina, Giselle, Winter, and Ningning each command individual visual sequences before converging in a finale sequence that became one of the most GIF-shared moments of K-pop''s 2024 calendar.',
    '2024-04-18 12:00:00', 6, 3, 36, 1);

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `id` int(11) NOT NULL,
  `name` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `navigation` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Row 1: Photocards | Songs | Dramas
-- Row 2: Albums    | Concerts | Music Videos
INSERT INTO `category` (`id`, `name`, `description`, `navigation`) VALUES
(1, 'Photocards',    'Collect and explore official photocard releases',         1),
(2, 'Songs',         'Discography highlights and iconic tracks',                1),
(3, 'Dramas',        'Acting roles in K-dramas and films',                      1),
(4, 'Albums',        'Full albums and mini-album releases',                     1),
(5, 'Concerts',      'Tours, fan concerts and live performances',               1),
(6, 'Music Videos',  'Iconic and record-breaking music video productions',      1);

-- --------------------------------------------------------

--
-- Table structure for table `image`
--

CREATE TABLE `image` (
  `id` int(11) NOT NULL,
  `file` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alt` varchar(1000) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `image` (`id`, `file`, `alt`) VALUES
-- Photocards
(1,  'photocard-iu-lilac.jpg',            'IU Lilac era photocard set four pastel versions A B C D'),
(2,  'photocard-aespa-my-world.jpg',      'aespa MY WORLD mini-album photocard binder all four members Karina Giselle Winter Ningning'),
(3,  'photocard-nj-omg.jpg',              'NewJeans OMG mini-album photocard set all five members in Y2K film-grain style'),
(4,  'photocard-ive-love-dive.jpg',       'IVE LOVE DIVE photocard set all six members in pearl marble concept'),
(5,  'photocard-iu-celebrity-lenti.jpg',  'IU Celebrity lenticular photocard shifting between solo stage and fan crowd'),
(6,  'photocard-aespa-drama.jpg',         'aespa Drama single photocard set in Hollywood chiaroscuro lighting'),
-- Songs
(7,  'song-iu-good-day.jpg',              'IU performing Good Day live with triple high note moment'),
(8,  'song-aespa-supernova.jpg',          'aespa performing Supernova on stage during Armageddon era promotions'),
(9,  'song-nj-hype-boy.jpg',              'NewJeans five members in Hype Boy music video styled in Y2K fashion'),
(10, 'song-ive-eleven.jpg',               'IVE six members performing ELEVEN on music show stage'),
(11, 'song-iu-through-the-night.jpg',     'IU performing Through the Night under soft amber concert spotlight'),
(12, 'song-nj-super-shy.jpg',             'NewJeans in the Super Shy music video in bright retro-school setting'),
-- Dramas
(13, 'drama-iu-my-mister.jpg',            'IU as Lee Ji-an standing in a Seoul subway station in My Mister 2018'),
(14, 'drama-iu-hotel-del-luna.jpg',       'IU as Jang Man-wol in Hotel del Luna wearing an elaborate period gown'),
(15, 'drama-iu-broker.jpg',               'IU as Moon So-young in Broker in a quiet emotional outdoor scene'),
(16, 'drama-iu-scarlet-heart.jpg',        'IU as Hae Soo in Moon Lovers Scarlet Heart Ryeo in Goryeo court dress'),
(17, 'drama-iu-dream-high.jpg',           'IU as Song Sam-dong in Dream High in performing arts school hallway'),
(18, 'drama-iu-my-dearest-lady.jpg',      'IU My Dearest Lady upcoming drama announcement teaser image'),
-- Albums
(19, 'album-iu-lilac.jpg',                'IU Lilac fifth studio album cover soft floral pastel artwork'),
(20, 'album-aespa-armageddon.jpg',        'aespa Armageddon debut full-length album cover with four members'),
(21, 'album-nj-get-up.jpg',              'NewJeans Get Up second mini-album cover retro photography'),
(22, 'album-ive-ive-ive.jpg',             'IVE IVEIVE debut full-length album cover with six members in white'),
(23, 'album-iu-palette.jpg',              'IU Palette fourth studio album cover in soft blue and cream tones'),
(24, 'album-aespa-my-world.jpg',          'aespa MY WORLD third mini-album cover with holographic elements'),
-- Concerts
(25, 'concert-iu-golden-hour.jpg',        'IU on the Golden Hour concert stage at Seoul Olympic Stadium under golden light'),
(26, 'concert-aespa-parallel-line.jpg',   'aespa SYNK PARALLEL LINE concert with KWANGYA holographic stage production'),
(27, 'concert-nj-bunnies-camp.jpg',       'NewJeans five members performing at Bunnies Camp 2024 fan concert at KSPO Dome'),
(28, 'concert-ive-mine.jpg',              'IVE six members on stage at IVE MINE first fan concert at Olympic Hall'),
(29, 'concert-iu-her-tour.jpg',           'IU waving to crowd during H.E.R. World Tour 2019 overseas concert'),
(30, 'concert-aespa-welcome.jpg',         'aespa WELCOME TO MY WORLD concert stage with KWANGYA design at KSPO Dome'),
-- Music Videos
(31, 'mv-iu-celebrity.jpg',               'IU in the Celebrity music video surrounded by warm golden light and fan tributes'),
(32, 'mv-aespa-black-mamba.jpg',          'aespa four members in Black Mamba debut music video inside virtual KWANGYA architecture'),
(33, 'mv-nj-attention.jpg',               'NewJeans in Attention debut music video in casual naturalistic Y2K setting'),
(34, 'mv-ive-love-dive.jpg',              'IVE six members surrounded by marble and water in LOVE DIVE music video'),
(35, 'mv-iu-strawberry-moon.jpg',         'IU walking through a night garden in the Strawberry Moon single-take music video'),
(36, 'mv-aespa-supernova.jpg',            'aespa four members in Supernova music video inside a disintegrating digital universe');

-- --------------------------------------------------------

--
-- Table structure for table `member`
--

CREATE TABLE `member` (
  `id` int(11) NOT NULL,
  `forename` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `surname` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `joined` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `picture` varchar(254) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `member` (`id`, `forename`, `surname`, `email`, `password`, `joined`, `picture`) VALUES
(1, 'Jiyeon', 'Park',  'jiyeon@kpopcollection.link', 'mg4p-7xk2-1nv9-qlr53', '2024-01-01 09:00:00', 'jiyeon.jpg'),
(2, 'Seojun', 'Choi',  'seojun@kpopcollection.link', 'bw8t-3fy6-5cs2-dmj91', '2024-01-02 10:30:00', NULL),
(3, 'Dayeon', 'Yoon',  'dayeon@kpopcollection.link', 'rk2n-9hm5-7xb4-qsv67', '2024-01-03 11:15:00', 'dayeon.jpg');

-- --------------------------------------------------------
-- Indexes
-- --------------------------------------------------------

ALTER TABLE `article`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `title` (`title`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `author_id` (`member_id`),
  ADD KEY `image_id` (`image_id`);

ALTER TABLE `category`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

ALTER TABLE `image`
  ADD PRIMARY KEY (`id`);

ALTER TABLE `member`
  ADD PRIMARY KEY (`id`);

-- --------------------------------------------------------
-- AUTO_INCREMENT
-- --------------------------------------------------------

ALTER TABLE `article`  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;
ALTER TABLE `category` MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
ALTER TABLE `image`    MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;
ALTER TABLE `member`   MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

-- --------------------------------------------------------
-- Foreign Key Constraints
-- --------------------------------------------------------

ALTER TABLE `article`
  ADD CONSTRAINT `category_exists` FOREIGN KEY (`category_id`) REFERENCES `category` (`id`),
  ADD CONSTRAINT `image_exists`    FOREIGN KEY (`image_id`)    REFERENCES `image` (`id`),
  ADD CONSTRAINT `member_exists`   FOREIGN KEY (`member_id`)   REFERENCES `member` (`id`);
