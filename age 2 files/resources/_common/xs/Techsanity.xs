include "./TechData.xs";

int techArray = -1;
int techCount = 0;

int techByItem = -1;

int chainOrder = -1;
int chainCount = 0;

float techResearchCount = 0.0;

bool techsanityReady = false;

int techVanillaAge = 0;

int warshipsLineDone = -1;

int chemistryUnitDone = -1;
vector chemistryTech = cInvalidVector;

vector getTech(int i = -1) {
    return (xsArrayGetVector(techArray, i));
}

void addTech(int itemId = -1, int id = -1, int effectId = -1, int civ = -1,
             int isUpgrade = 0, int isUnique = 0, int age = 0, int isLocation = 1,
             int prerequisiteId = -1, int tooltipId = -1) {
    if (techCount >= TECH_CAPACITY || id < 1) {
        return;
    }
    int offset = itemId - TECH_ITEM_OFFSET;
    if (isLocation == 1 && (offset < 0 || offset >= TECH_CAPACITY)) {
        return;
    }
    vector tech = new("Tech");
    if (tech == cInvalidVector) {
        xsChatData("<RED>Techsanity: out of Tech struct instances, dropping tech " + id);
        return;
    }
    structSetInt(tech, "itemId", itemId);
    structSetInt(tech, "id", id);
    structSetInt(tech, "effectId", effectId);
    structSetInt(tech, "civ", civ);
    structSetInt(tech, "age", age);
    structSetBool(tech, "isUpgrade", isUpgrade == 1);
    structSetBool(tech, "isUnique", isUnique == 1);
    structSetBool(tech, "isLocation", isLocation == 1);
    structSetBool(tech, "hasItem", false);
    structSetBool(tech, "researched", false);
    structSetBool(tech, "effectDone", false);
    structSetBool(tech, "hasStatusLine", false);
    structSetInt(tech, "prerequisiteId", prerequisiteId);
    structSetInt(tech, "tooltipId", tooltipId);

    xsArraySetVector(techArray, techCount, tech);
    if (isLocation == 1) {
        xsArraySetVector(techByItem, offset, tech);
    }
    techCount = techCount + 1;
}

bool isHeavyWarships(vector tech = cInvalidVector) {
    return (structGetInt(tech, "id") == HEAVY_WARSHIPS_TECH);
}

bool isWarships(vector tech = cInvalidVector) {
    return (structGetInt(tech, "id") == WARSHIPS_TECH);
}

bool isChemistry(vector tech = cInvalidVector) {
    return (structGetInt(tech, "id") == CHEMISTRY_TECH);
}

bool isSpies(vector tech = cInvalidVector) {
    return (structGetInt(tech, "id") == SPIES_TREASON_TECH);
}

bool hasNoEffect(vector tech = cInvalidVector) {
    if (isHeavyWarships(tech)) {
        return (false);
    }
    return (structGetInt(tech, "effectId") < 0);
}

void collectChain(vector tech = cInvalidVector) {
    for (i = 0; < techCount) {
        if (chainCount == 0 && structGetInt(getTech(i), "id") == structGetInt(tech, "prerequisiteId")) {
            collectChain(getTech(i));
            return;
        }
    }
    if (chainCount >= TECH_CAPACITY) {
        return;
    }
    xsArraySetVector(chainOrder, chainCount, tech);
    chainCount = chainCount + 1;
    for (i = 0; < techCount) {
        if (structGetInt(getTech(i), "prerequisiteId") == structGetInt(tech, "id")) {
            collectChain(getTech(i));
        }
    }
}

bool civCanResearch(vector tech = cInvalidVector) {
    int c = structGetInt(tech, "civ");
    return (c == -1 || c == xsGetPlayerCivilization(1));
}

void RefreshTechStatusLine(vector location = cInvalidVector) {
    if (location == cInvalidVector) {
        return;
    }
    int offset = structGetInt(location, "id") - TECH_ITEM_OFFSET;
    if (offset < 0 || offset >= TECH_CAPACITY) {
        return;
    }
    vector tech = xsArrayGetVector(techByItem, offset);
    if (tech == cInvalidVector) {
        return;
    }
    chainCount = 0;
    collectChain(tech);
    int count = chainCount;
    string rows = "";
    for (q = 0; < count) {
        vector member = xsArrayGetVector(chainOrder, q);
        vector memberLocation = FindLocationById(structGetInt(member, "itemId"));
        if (structGetBool(member, "isLocation") == false
         || ShouldDecorateLocation(memberLocation) == false) {
            continue;
        }
        string name = "";
        if (count > 1) {
            if (civCanResearch(member) == false && (AP_TS_UNIQUES != UNIQUES_SHUFFLED_EVERYWHERE
             || structGetBool(member, "isUnique") == false)) {
                continue;
            }
            name = xsGetString(structGetInt(member, "tooltipId") - EXTENDED_TOOLTIP_OFFSET);
        }
        bool isActive = structGetBool(member, "effectDone") || hasNoEffect(member);
        rows = rows + CheckedSegment(memberLocation, name) + " - "
             + effectSegment(structGetBool(member, "hasItem"), isActive) + "\n";
    }
    for (q = 0; < count) {
        vector target = xsArrayGetVector(chainOrder, q);
        int tooltipId = structGetInt(target, "tooltipId");
        if (tooltipId < 0) {
            continue;
        }
        if (rows != "") {
            xsSetTechDescription(structGetInt(target, "id"), 1, rows + TechTooltipText(tooltipId));
            structSetBool(target, "hasStatusLine", true);
        } else if (structGetBool(target, "hasStatusLine")) {
            xsSetTechDescription(structGetInt(target, "id"), 1, TechTooltipText(tooltipId));
            structSetBool(target, "hasStatusLine", false);
        }
    }
}

bool grantedByVanilla(vector tech = cInvalidVector) {
    return (structGetInt(tech, "age") < techVanillaAge);
}

void discountTech(vector tech = cInvalidVector) {
    int id = structGetInt(tech, "id");
    for (c = TECH_ATTR_COST_FIRST; <= TECH_ATTR_COST_LAST) {
        xsEffectAmount(cModifyTech, id, c, 0.0, 1);
    }
    xsEffectAmount(cModifyTech, id, cAttrSetTime, 1.0, 1);
}

bool deferEffect(vector tech = cInvalidVector) {
    if (AP_TS_UNIQUES == UNIQUES_UNSHUFFLED || AP_TS_UNIQUES == UNIQUES_SHUFFLED_EVERYWHERE) {
        return (false);
    }
    if (structGetBool(tech, "isUnique") == false) {
        return (false);
    }
    return (civCanResearch(tech) == false);
}

void hardenShadow() {
    if (xsGetTechState(TECH_SHADOW, 1) == cTechStateInvalid) {
        xsChatData("<RED>Techsanity: shadow tech " + TECH_SHADOW + " is unavailable, effects cannot be applied.");
        return;
    }
    xsEffectAmount(cModifyTech, TECH_SHADOW, cAttrSetTime, 0.0, 1);
    for (c = TECH_ATTR_COST_FIRST; <= TECH_ATTR_COST_LAST) {
        xsEffectAmount(cModifyTech, TECH_SHADOW, c, 0.0, 1);
    }
    xsEffectAmount(cModifyTech, TECH_SHADOW, cAttrSetLocation, -1.0, 1);
    xsEffectAmount(cModifyTech, TECH_SHADOW, cAttrSetButton, 0.0, 1);
    xsEffectAmount(cModifyTech, TECH_SHADOW, cAttrSetStacking, 1.0, 1);
    xsEffectAmount(cModifyTech, TECH_SHADOW, cAttrSetStackingResearchCap, 1.0 * TECH_CAPACITY, 1);
    xsEffectAmount(cModifyTech, TECH_SHADOW, cAttrSetState, STATE_ENABLE, 1);
}

void applyShadowEffect(int effectId = -1) {
    xsEffectAmount(cModifyTech, TECH_SHADOW, cAttrSetState, STATE_ENABLE, 1);
    xsEffectAmount(cModifyTech, TECH_SHADOW, cAttrSetEffect, 1.0 * effectId, 1);
    xsEffectAmount(cModifyTech, TECH_SHADOW, cAttrSetState, STATE_DONE, 1);
}

void applyViaShadow(vector tech = cInvalidVector) {
    if (isHeavyWarships(tech)) {
        int galleon = -1;
        int carrack = -1;
        int fireShip = -1;
        if (unitsanityReady) {
            galleon = findUnit(GALLEON);
            carrack = findUnit(CARRACK);
            fireShip = findUnit(FAST_FIRE_SHIP);
        }
        if (galleon < 0 || structGetBool(getUnit(galleon), "trainable")) {
            applyShadowEffect(GALLEON_EFFECT);
        }
        if (carrack < 0 || structGetBool(getUnit(carrack), "trainable")) {
            applyShadowEffect(CARRACK_EFFECT);
        }
        if (fireShip < 0 || structGetBool(getUnit(fireShip), "trainable")) {
            applyShadowEffect(FAST_FIRE_SHIP_EFFECT);
        }
        return;
    }
    applyShadowEffect(structGetInt(tech, "effectId"));
}

int warshipsFrom(int line = -1) {
    if (line == 0) {
        return (GALLEY);
    }
    if (line == 1) {
        return (FIRE_GALLEY);
    }
    return (HULK);
}

int warshipsTo(int line = -1) {
    if (line == 0) {
        return (WAR_GALLEY);
    }
    if (line == 1) {
        return (FIRE_SHIP);
    }
    return (WAR_HULK);
}

bool applyWarshipsLines() {
    bool allDone = true;
    for (line = 0; < WARSHIPS_LINES) {
        if (xsArrayGetBool(warshipsLineDone, line)) {
            continue;
        }
        if (IsUnitRowLocked(warshipsTo(line))) {
            allDone = false;
            continue;
        }
        xsEffectAmount(cUpgradeUnit, warshipsFrom(line), warshipsTo(line), 0.0, 1);
        xsArraySetBool(warshipsLineDone, line, true);
    }
    return (allDone);
}

int chemistryUnitTech(int slot = -1) {
    if (slot == 0) {
        return (CANNON_GALLEON_TECH);
    }
    if (slot == 1) {
        return (HAND_CANNONEER_TECH);
    }
    return (BOMBARD_CANNON_TECH);
}

int chemistryUnitEffect(int slot = -1) {
    if (slot == 0) {
        return (CANNON_GALLEON_EFFECT);
    }
    if (slot == 1) {
        return (HAND_CANNONEER_EFFECT);
    }
    return (BOMBARD_CANNON_EFFECT);
}

void tryGiveChemistryUnits() {
    if (chemistryTech == cInvalidVector || structGetBool(chemistryTech, "effectDone") == false) {
        return;
    }
    for (slot = 0; < CHEMISTRY_UNITS) {
        if (xsArrayGetBool(chemistryUnitDone, slot)) {
            continue;
        }
        if (xsGetTechState(chemistryUnitTech(slot), 1) != cTechStateDone) {
            continue;
        }
        applyShadowEffect(chemistryUnitEffect(slot));
        xsArraySetBool(chemistryUnitDone, slot, true);
    }
}

void tryApplyEffect(vector tech = cInvalidVector, bool atStartup = false) {
    if (structGetBool(tech, "effectDone")) {
        return;
    }
    if (structGetBool(tech, "hasItem") == false) {
        return;
    }
    if (hasNoEffect(tech)) {
        return;
    }
    int behavior = AP_TS_BEHAVIOR;
    if (isSpies(tech) && AP_TS_SPIES != -1) {
        behavior = AP_TS_SPIES;
    }
    bool mustResearch = (behavior == BEHAVIOR_MUST_RESEARCH)
                     || structGetBool(tech, "isUpgrade");
    if (atStartup && grantedByVanilla(tech) && structGetBool(tech, "isUpgrade") == false) {
        mustResearch = false;
    }
    if (mustResearch && structGetBool(tech, "researched") == false) {
        return;
    }
    if (deferEffect(tech)) {
        return;
    }
    if (isWarships(tech)) {
        if (applyWarshipsLines()) {
            structSetBool(tech, "effectDone", true);
        }
        return;
    }
    if (structGetBool(tech, "isUpgrade") && isHeavyWarships(tech) == false
     && IsUpgradeRowLocked(structGetInt(tech, "itemId"))) {
        return;
    }
    applyViaShadow(tech);
    structSetBool(tech, "effectDone", true);
}

void stripTechId(int id = -1) {
    xsEffectAmount(cModifyTech, id, cAttrSetEffect, 1.0 * NOOP_EFFECT, 1);
}

void stripTech(vector tech = cInvalidVector) {
    stripTechId(structGetInt(tech, "id"));
    if (isHeavyWarships(tech)) {
        stripTechId(GALLEON_TECH);
        stripTechId(CARRACK_TECH);
        stripTechId(FAST_FIRE_SHIP_TECH);
    }
    if (isChemistry(tech)) {
        for (slot = 0; < CHEMISTRY_UNITS) {
            stripTechId(chemistryUnitTech(slot));
        }
        chemistryTech = tech;
    }
}

void onTechResearched(vector tech = cInvalidVector) {
    if (structGetBool(tech, "researched")) {
        return;
    }
    structSetBool(tech, "researched", true);
    AP_Check_Location(structGetInt(tech, "itemId"));
    unitsDirty = true;
    tryApplyEffect(tech);
    RefreshTechStatusLine(FindLocationById(structGetInt(tech, "itemId")));
}

vector findTechByItem(int itemId = -1) {
    int offset = itemId - TECH_ITEM_OFFSET;
    if (techsanityReady == false || offset < 0 || offset >= TECH_CAPACITY) {
        return (cInvalidVector);
    }
    return (xsArrayGetVector(techByItem, offset));
}

bool TechItemReceived(int itemId = -1) {
    vector tech = findTechByItem(itemId);
    if (tech == cInvalidVector) {
        return (false);
    }
    return (structGetBool(tech, "hasItem"));
}

void TryActivateUpgrade(int itemId = -1) {
    vector tech = findTechByItem(itemId);
    if (tech == cInvalidVector) {
        return;
    }
    tryApplyEffect(tech);
    RefreshTechStatusLine(FindLocationById(itemId));
}

void UnlockTech(int itemOffset = -1, bool atStartup = false) {
    cavemanTargetsStale = true;
    unitsDirty = true;
    if (itemOffset < 0 || itemOffset >= TECH_CAPACITY) {
        return;
    }
    vector tech = xsArrayGetVector(techByItem, itemOffset);
    if (tech == cInvalidVector) {
        return;
    }
    if (structGetBool(tech, "hasItem")) {
        return;
    }
    structSetBool(tech, "hasItem", true);
    if (atStartup && grantedByVanilla(tech)
     && structGetBool(tech, "researched") == false) {
        discountTech(tech);
    }
    tryApplyEffect(tech, atStartup);
    RefreshTechStatusLine(FindLocationById(structGetInt(tech, "itemId")));
}

void initTech(vector tech = cInvalidVector) {
    int id = structGetInt(tech, "id");
    if (id < 1) {
        return;
    }
    int state = xsGetTechState(id, 1);
    if (state == cTechStateInvalid) {
        return;
    }
    if (state == cTechStateDone) {
        structSetBool(tech, "researched", true);
        structSetBool(tech, "effectDone", true);
        return;
    }
    stripTech(tech);
    AddLocation(structGetInt(tech, "itemId"));
}

void reconstructStartingState(int vanillaAge = -1) {
    if (AP_TS_EXISTING == EXISTING_START_IN_DARK_AGE) {
        return;
    }
    techVanillaAge = vanillaAge;
    if (AP_TS_EXISTING == EXISTING_VANILLA) {
        return;
    }
    for (i = 0; < techCount) {
        vector tech = getTech(i);
        if (civCanResearch(tech) && structGetInt(tech, "age") < vanillaAge) {
            bool grant = true;
            if (AP_US_CAVEMAN == 1 && structGetBool(tech, "isUpgrade")) {
                grant = false;
            }
            if (structGetBool(tech, "isLocation")) {
                if (AP_TS_EXISTING == EXISTING_FIND_ITEMS) {
                    grant = false;
                }
                if (AP_TS_EXISTING == EXISTING_ONLY_FIND_UNITS
                 && structGetBool(tech, "isUpgrade")) {
                    grant = false;
                }
            }
            if (grant) {
                completeIfPending(structGetInt(tech, "id"));
                structSetBool(tech, "researched", true);
                structSetBool(tech, "effectDone", true);
            }
        }
    }
}

void InitTechsanityStructs() {
    defineStruct("Tech");
    defineStructAttribute("Tech", "itemId", TYPE_INT);
    defineStructAttribute("Tech", "id", TYPE_INT);
    defineStructAttribute("Tech", "effectId", TYPE_INT);
    defineStructAttribute("Tech", "civ", TYPE_INT);
    defineStructAttribute("Tech", "age", TYPE_INT);
    defineStructAttribute("Tech", "isUpgrade", TYPE_BOOL);
    defineStructAttribute("Tech", "isUnique", TYPE_BOOL);
    defineStructAttribute("Tech", "isLocation", TYPE_BOOL);
    defineStructAttribute("Tech", "hasItem", TYPE_BOOL);
    defineStructAttribute("Tech", "researched", TYPE_BOOL);
    defineStructAttribute("Tech", "effectDone", TYPE_BOOL);
    defineStructAttribute("Tech", "hasStatusLine", TYPE_BOOL);
    defineStructAttribute("Tech", "prerequisiteId", TYPE_INT);
    defineStructAttribute("Tech", "tooltipId", TYPE_INT);

    techArray = xsArrayCreateVector(TECH_CAPACITY, cInvalidVector, "ts-techs");

    techByItem = xsArrayCreateVector(TECH_CAPACITY, cInvalidVector, "ts-by-item");
    chainOrder = xsArrayCreateVector(TECH_CAPACITY, cInvalidVector, "ts-chain-order");

    warshipsLineDone = xsArrayCreateBool(WARSHIPS_LINES, false, "ts-warships-lines");
    chemistryUnitDone = xsArrayCreateBool(CHEMISTRY_UNITS, false, "ts-chemistry-units");
}

void InitTechsanity() {
    if (AP_TS_MODE == TECHSANITY_NONE) {
        return;
    }
    if (TS_SEED_HIGH != AP_SEED_HIGH || TS_SEED_LOW != AP_SEED_LOW) {
        xsChatData("<RED>Techsanity: tech data is from the wrong seed. Run /install in the Age 2 client.");
        return;
    }

    InitTechsanityStructs();
    LoadTechTable();

    if (techCount == 0) {
        xsChatData("<RED>Techsanity is enabled but no techs are installed. Run /install for this seed.");
        return;
    }

    hardenShadow();
    reconstructStartingState(apVanillaAge);

    for (j = 0; < techCount) {
        vector tech = getTech(j);
        if (structGetBool(tech, "isLocation") && civCanResearch(tech)
         && structGetBool(tech, "researched") == false) {
            initTech(tech);
        }
    }

    techsanityReady = true;
    techResearchCount = xsPlayerAttribute(1, cAttributeResearchCount);
    xsEnableRule("TechsanityUpdate");
}

rule TechsanityUpdate
    inactive
    group Techsanity
    minInterval 1
    maxInterval 1
{
    if (techsanityReady == false) {
        return;
    }
    tryGiveChemistryUnits();

    float researched = xsPlayerAttribute(1, cAttributeResearchCount);
    if (researched <= techResearchCount) {
        return;
    }
    techResearchCount = researched;

    for (i = 0; < techCount) {
        vector tech = getTech(i);
        if (structGetBool(tech, "isLocation") &&
            structGetBool(tech, "researched") == false &&
            xsGetTechState(structGetInt(tech, "id"), 1) == cTechStateDone) {
                onTechResearched(tech);
        }
    }
}
