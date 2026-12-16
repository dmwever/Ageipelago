extern const int MIN_SCENARIO_ID = 101;

/* Ages */

extern const int DARK_AGE = 25;
extern const int FEUDAL_AGE = 26;
extern const int CASTLE_AGE = 27;
extern const int IMPERIAL_AGE = 28;

/* Age-up techs. Genie names mislead: 101 is "Middle Age" but grants Feudal. */

extern const int FEUDAL_AGE_TECH = 101;
extern const int CASTLE_AGE_TECH = 102;
extern const int IMPERIAL_AGE_TECH = 103;

/* Hidden techs that go Done once two qualifying buildings stand; each age tech requires its own.
   Not the gate unit ids 659 and 661 further down, which share the numbers. */

extern const int FEUDAL_AGE_BUILDINGS_TECH = 659;
extern const int CASTLE_AGE_BUILDINGS_TECH = 660;
extern const int IMPERIAL_AGE_BUILDINGS_TECH = 661;

extern const int FEUDAL_AGE_TOOLTIP = 28101;
extern const int CASTLE_AGE_TOOLTIP = 28102;
extern const int IMPERIAL_AGE_TOOLTIP = 28103;

extern const float STATE_DISABLE = 0.0;
extern const float STATE_NOT_READY = 1.0;
extern const float STATE_ENABLE = 2.0;
extern const float STATE_DONE = 3.0;

/* cModifyTech cost attributes; no prelude constant exists */

extern const int TECH_ATTR_COST_FIRST = 0;
extern const int TECH_ATTR_COST_LAST = 3;

/* Binding a tech to this strips its effect, leaving the research action and nothing else. */

extern const int NOOP_EFFECT = 0;

extern const int AP_RESOURCE_ITEM_MIN    = 1;
extern const int AP_RESOURCE_ITEM_MAX    = 25;

extern const int AP_AGE_ITEM_MIN         = 25;
extern const int AP_AGE_ITEM_MAX         = 30;

extern const int AP_BUILDING_ITEM_OFFSET = 200;
extern const int AP_BUILDING_ITEM_MAX    = 300;

extern const int AP_PROGRESSION_ITEM_MIN = 1000;
extern const int AP_PROGRESSION_ITEM_MAX = 3000;

extern const int AP_TECH_ITEM_MAX        = 4000;

extern const int AP_MERC_ITEM_MIN        = 4000;
extern const int AP_MERC_ITEM_MAX        = 5000;

extern const int AP_TRAP_ITEM_MIN        = 5000;
extern const int AP_TRAP_ITEM_MAX        = 5100;

/* Techs */

extern const int TECH_CAPACITY = 400;
extern const int TECH_ITEM_OFFSET = 3600;
/* A tooltipId less this is the object's name string id (GameStrings.extended_tooltip_id). */
extern const int EXTENDED_TOOLTIP_OFFSET = 21000;
extern const int MAX_UNIT_TIER = 4;

extern const int AP_UNIT_ITEM_OFFSET = 300;
extern const int UNIT_ITEM_SPAN = 500;   /* 300-799: lines, upgrades, building units, professions */

extern const int UNIT_CAPACITY = 400;
extern const int UNIT_ITEM_CAPACITY = 5;
extern const int UNIT_VARIANT_CAPACITY = 16;
extern const int TYPE_INDEX_CAPACITY = 4000;
extern const int TECH_SHADOW = 1181;

extern const int FILLER_CAPACITY = 128;

extern const int FILLER_EXPLORE = 0;
extern const int FILLER_OWN_UNITS = 1;
extern const int FILLER_KILL_UNITS = 2;
extern const int FILLER_RAZE_BUILDINGS = 3;
extern const int FILLER_RESEARCH_TECHS = 4;
extern const int FILLER_BUILD_BUILDINGS = 5;
extern const int FILLER_CONVERT_UNITS = 6;
extern const int FILLER_TRAIN_VILLAGERS = 7;
extern const int FILLER_COLLECT_FOOD = 8;
extern const int FILLER_COLLECT_WOOD = 9;
extern const int FILLER_COLLECT_GOLD = 10;
extern const int FILLER_COLLECT_STONE = 11;

extern const int ATTR_KILLS = 20;
extern const int ATTR_EXPLORATION = 22;
extern const int ATTR_CONVERSIONS = 41;
extern const int ATTR_RAZINGS = 43;

extern const int HEAVY_WARSHIPS_TECH = 35;
extern const int GALLEON_TECH = 911;
extern const int CARRACK_TECH = 904;
extern const int FAST_FIRE_SHIP_TECH = 246;
extern const int GALLEON = 442;
extern const int CARRACK = 2628;
extern const int FAST_FIRE_SHIP = 532;
extern const int GALLEON_EFFECT = 170;
extern const int CARRACK_EFFECT = 911;
extern const int FAST_FIRE_SHIP_EFFECT = 235;

extern const int WARSHIPS_TECH = 34;
extern const int WARSHIPS_LINES = 3;
extern const int GALLEY = 539;
extern const int WAR_GALLEY = 21;
extern const int FIRE_GALLEY = 1103;
extern const int FIRE_SHIP = 529;
extern const int HULK = 2626;
extern const int WAR_HULK = 2627;

extern const int CHEMISTRY_TECH = 47;
extern const int CHEMISTRY_UNITS = 3;
extern const int CANNON_GALLEON_TECH = 37;
extern const int HAND_CANNONEER_TECH = 85;
extern const int BOMBARD_CANNON_TECH = 188;
extern const int CANNON_GALLEON_EFFECT = 173;
extern const int HAND_CANNONEER_EFFECT = 174;
extern const int BOMBARD_CANNON_EFFECT = 172;

extern const int SPIES_TREASON_TECH = 408;

/* Techsanity */

extern const int TECHSANITY_NONE = 0;
extern const int TECHSANITY_UNITS = 1;
extern const int TECHSANITY_GENERIC = 2;
extern const int TECHSANITY_ALL = 3;

/* Tech Behavior */

extern const int BEHAVIOR_MUST_RESEARCH = 0;
extern const int BEHAVIOR_INSTANT = 1;


/* Unitsanity */

extern const int UNITSANITY_NONE = 0;
extern const int UNITSANITY_UNIT_LINE = 1;
extern const int UNITSANITY_ALL = 2;

/* Unitsanity Items */

extern const int US_ITEMS_UNIT_LINE = 0;
extern const int US_ITEMS_UPGRADES = 1;
extern const int US_ITEMS_BUILDINGS = 2;

/* Shuffle Villager */

extern const int VILLAGER_UNSHUFFLED = 0;
extern const int VILLAGER_SHUFFLED = 1;
extern const int VILLAGER_PROFESSIONS = 2;

/* Include Unique Units */

extern const int UNIQUE_UNITS_NONE = 0;
extern const int UNIQUE_UNITS_UNIQUE = 1;
extern const int UNIQUE_UNITS_REGIONAL = 2;
extern const int UNIQUE_UNITS_BOTH = 3;

/* Shuffle Unique Techs */

extern const int UNIQUES_UNSHUFFLED = 0;
extern const int UNIQUES_SHUFFLED = 1;
extern const int UNIQUES_SHUFFLED_EVERYWHERE = 2;

/* Existing Techs */

extern const int EXISTING_VANILLA = 0;
extern const int EXISTING_FIND_ITEMS = 1;
extern const int EXISTING_ONLY_FIND_UNITS = 2;
extern const int EXISTING_START_IN_DARK_AGE = 3;

/* Mercenary seats. 1180 is the victory tech and 1181 is Techsanity's effect donor, so these
   start above both. Buttons 11-14 are the pavilion's third row; victory sits at button 1. */

extern const int MERCENARY_SEAT_COUNT = 4;
extern const int MERCENARY_SEAT_TECH_FIRST = 1182;
extern const int MERCENARY_SEAT_BUTTON_FIRST = 11;
extern const int MERCENARY_SEAT_RESEARCH_CAP = 1000;

/* APavilion. The hub building, created by XS in every scenario: indestructible, colour-cycling,
   and the only UI surface the randomizer has. PAVILION_BUILDING moved here from the mercenary
   block above, which is where it used to sit. */

extern const int PAVILION_BUILDING = 624;
extern const int PAVILION_OWNER = 1;
extern const int PAVILION_VICTORY_TECH = 1180;
extern const int PAVILION_VICTORY_BUTTON = 1;
extern const int PAVILION_VICTORY_ICON = 107;

/* Spawn and muster are derived, never authored: two and six tiles out from the pavilion along
   its facing. That relationship holds in all twelve scenarios. */

extern const int PAVILION_SPAWN_OFFSET = 2;
extern const int PAVILION_MUSTER_OFFSET = 6;

/* Facing. With x and y, the whole of a scenario's pavilion layout. */

extern const int PAVILION_FACE_SE = 0;   // +y
extern const int PAVILION_FACE_NW = 1;   // -y
extern const int PAVILION_FACE_NE = 2;   // +x
extern const int PAVILION_FACE_SW = 3;   // -x

/* Engine colour ids as the scenario binaries store them: 0-based, one lower than the editor's
   list. Order matches the trigger chain this replaces. The base is unconfirmed - the guide
   documents cUnitColorId with a templating artifact and no value range - so read it back with
   xsGetUnitProperty once before trusting these. */

extern const int PAVILION_COLOR_COUNT = 6;
extern const int PAVILION_COLOR_RED = 1;
extern const int PAVILION_COLOR_GREEN = 2;
extern const int PAVILION_COLOR_PURPLE = 5;
extern const int PAVILION_COLOR_ORANGE = 7;
extern const int PAVILION_COLOR_BLUE = 0;
extern const int PAVILION_COLOR_YELLOW = 3;

/* Invulnerability Level (attribute 129) is a damage threshold, not a flag: a value > 0 is a
   multiplier of base HP, < 0 a fixed HP value. Float, because ints are not promoted in a call.
   cUnitDeletable's polarity is likewise unconfirmed; 0 is the assumption. */

extern const float PAVILION_INVULNERABILITY = 1.0;
extern const float PAVILION_DELETABLE = 0.0;

extern const int CIV_FRANKS = 2;
extern const int CIV_HUNS = 17;

/* Building Ids */

// Always
extern const int WONDER = 276;
extern const int OUTPOST = 598;

// Economy
extern const int TOWN_CENTER_FOUNDATION = 621;
extern const int HOUSE = 70;
extern const int MILL = 68;
extern const int MINING_CAMP = 584;
extern const int LUMBER_CAMP = 562;
extern const int FARM = 50;
extern const int FISH_TRAP = 199;
extern const int DOCK = 45;

// Tech
extern const int MARKET = 84;
extern const int UNIVERSITY = 209;
extern const int BLACKSMITH = 103;
extern const int MONASTERY = 104;

//Military
extern const int BARRACKS = 12;
extern const int ARCHERY_RANGE = 87;
extern const int STABLE = 101;
extern const int SIEGE_WORKSHOP = 49;
extern const int CASTLE = 82;

//Defense
extern const int PALISADE_GATE = 792;
extern const int GATE = 487;
extern const int PALISADE_WALL = 72;
extern const int STONE_WALL = 117;
extern const int WATCH_TOWER = 79;
extern const int BOMBARD_TOWER = 236;

// Unique Econ
extern const int FOLWARK = 1734;
extern const int MULE_CART = 1808;
extern const int PASTURE = 1889;
extern const int HARBOR = 1189;
extern const int CARAVANSERAI = 1754;
extern const int FEITORIA = 1021;
extern const int SETTLEMENT = 2556;

// Unique Mil/Defense
extern const int FORTIFIED_CHURCH = 1806;
extern const int KREPOST = 1251;
extern const int DONJON = 1665;

// Town Centers and gates are a special case: the foundation must be disabled; here we
// keep the id for the town center and gates themselves.
extern const int townCenterId = 109;
extern const int gateAscendingId = 64;
extern const int gateAscendingOpenId = 78;
extern const int gateDescendingId = 91;
extern const int gateDescendingOpenId = 88;
extern const int gateHorizontalId = 659;
extern const int gateHorizontalOpenId = 661;
extern const int gateVerticalId = 667;
extern const int gateVerticalOpenId = 669;
extern const int palisadeGateAscendingId = 789;
extern const int palisadeGateAscendingOpenId = 790;
extern const int palisadeGateDescendingId = 793;
extern const int palisadeGateDescendingOpenId = 794;
extern const int palisadeGateHorizontalId = 797;
extern const int palisadeGateHorizontalOpenId = 798;
extern const int palisadeGateVerticalId = 801;
extern const int palisadeGateVerticalOpenId = 802;
/* Traps. The client sends one item id per trap and this ladder separately, so a single id covers
   every severity and the apworld never has to mint an id per level. 0 means the player turned
   traps off, in which case no trap id is ever sent and nothing below is reached. */

extern const int TRAP_DIFFICULTY_NONE      = 0;
extern const int TRAP_DIFFICULTY_EASIEST   = 1;
extern const int TRAP_DIFFICULTY_STANDARD  = 2;
extern const int TRAP_DIFFICULTY_MEDIUM    = 3;
extern const int TRAP_DIFFICULTY_HARD      = 4;
extern const int TRAP_DIFFICULTY_LEGENDARY = 5;

// Units a trap spawns or turns the player's own into.
extern const int TRAP_MISSIONARY = 775;
extern const int TRAP_FLEMISH_MILITIA = 1699;

// One sweep never collects more than this many units. Well above any campaign army.
extern const int TRAP_SCAN_CAPACITY = 512;

// Sent in place of an entry the window has to count but must not deliver, because it has
// already been paid out. -1 is taken: it marks an empty slot elsewhere in the protocol.
extern const int AP_ITEM_SKIP = -2;

// How long a scenario the client refused as not unlocked shows "Scenario not Unlocked" before
// ConnectAP defeats the player.
extern const int LOCKED_SCENARIO_DEFEAT_SECONDS = 7;

/* Victory threats */

extern const int THREATENED_PLAYER = 1;
extern const int THREAT_SIDE_MINI = 80;
extern const int THREAT_YEARS_MINI = 100;
extern const int THREAT_SIDE_MEDIUM = 168;
extern const int THREAT_YEARS_MEDIUM = 200;
extern const int THREAT_SIDE_NORMAL = 200;
extern const int THREAT_YEARS_NORMAL = 300;
extern const int THREAT_SIDE_LARGE = 220;
extern const int THREAT_YEARS_LARGE = 350;
extern const int THREAT_SIDE_MASSIVE = 276;
extern const int THREAT_YEARS_MASSIVE = 400;
extern const int THREAT_SIDE_INCREDIBLE = 360;
extern const int THREAT_YEARS_INCREDIBLE = 450;
extern const int THREAT_YEARS_LUDICROUS = 500;
extern const float THREAT_MODIFIER_PER_YEAR = 10.0;
extern const int THREAT_REVEAL_RADIUS = 8;
extern const int THREAT_RELIC_REVEAL_RADIUS = 3;
extern const int THREAT_ANNOUNCE_SECONDS = 10;
extern const int THREAT_WONDER_CAPACITY = 8;
extern const int THREAT_RELIC_REVEAL_CAPACITY = 16;
extern const int THREAT_FOUNDATION_LOS = 1;
extern const int THREAT_FOUNDATION_ROWS = 5;
extern const int THREAT_FOUNDATION_CAPACITY = 25;
extern const int MAP_REVEALER = 837;

extern const int CLASSIFICATION_ENTRY_BYTES = 8;

/* AP.xsdat as the client's ping_game writes it: 13 ints. */
extern const int CLIENT_PACKET_BYTES = 52;

extern const int LOCATION_CLASS_UNSCOUTED = 0;
extern const int LOCATION_CLASS_PROGRESSION = 1;
extern const int LOCATION_CLASS_USEFUL = 2;
extern const int LOCATION_CLASS_FILLER = 3;
