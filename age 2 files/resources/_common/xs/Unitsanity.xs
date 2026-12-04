include "./UnitData.xs";

int unitArray = -1;
extern int unitTableCount = 0;   /* not unitCount: MercenarySeats.xs has a parameter by that name */

const int UNTRACKED_UNIT_CAPACITY = 256;

int receivedItems = -1;

int typeRowIndex = -1;
int canonicalType = -1;
int professionTypes = -1;

int unitScan = -1;
int lastUnitScan = -1;
int lastUnitCount = 0;
int newUnits = -1;

int untrackedUnitIds = -1;
int untrackedUnitCount = 0;

bool IsUnitUntracked(int unitId = -1) {
    for (i = 0; < untrackedUnitCount) {
        if (xsArrayGetInt(untrackedUnitIds, i) == unitId) {
            return (true);
        }
    }
    return (false);
}

void UntrackUnit(int unitId = -1) {
    if (untrackedUnitIds < 0 || unitId < 0 || IsUnitUntracked(unitId)) {
        return;
    }
    if (untrackedUnitCount >= UNTRACKED_UNIT_CAPACITY) {
        xsChatData("<RED>Unitsanity: untracked-unit list is full, so unit " + unitId
                   + " may still send a check.");
        return;
    }
    xsArraySetInt(untrackedUnitIds, untrackedUnitCount, unitId);
    untrackedUnitCount = untrackedUnitCount + 1;
}

bool isUnitListed(int units = -1, int unitId = -1) {
    int low = 0;
    int high = xsArrayGetSize(units) - 1;
    while (low <= high) {
        int middle = (low + high) / 2;
        int listed = xsArrayGetInt(units, middle);
        if (listed == unitId) {
            return (true);
        }
        if (listed < unitId) {
            low = middle + 1;
        } else {
            high = middle - 1;
        }
    }
    return (false);
}

void pruneUntrackedUnits(int units = -1) {
    int i = 0;
    while (i < untrackedUnitCount) {
        if (isUnitListed(units, xsArrayGetInt(untrackedUnitIds, i))) {
            i = i + 1;
        } else {
            untrackedUnitCount = untrackedUnitCount - 1;
            xsArraySetInt(untrackedUnitIds, i, xsArrayGetInt(untrackedUnitIds, untrackedUnitCount));
            xsArraySetInt(untrackedUnitIds, untrackedUnitCount, -1);
        }
    }
}


vector getUnit(int i = -1) {
    return (xsArrayGetVector(unitArray, i));
}

int findUnit(int typeId = -1) {
    if (typeId < 0 || typeId >= TYPE_INDEX_CAPACITY) {
        return (-1);
    }
    return (xsArrayGetInt(typeRowIndex, typeId));
}

int idList(vector unit = cInvalidVector, string attrName = "") {
    if (validateInstanceAttribute(unit, attrName, TYPE_INT_ARRAY) == false) {
        return (-1);
    }
    return (xsArrayGetInt(getValueArrayRefAfterValidation(), 0));
}

void setIdList(vector unit = cInvalidVector, string attrName = "", int arrayId = -1) {
    if (validateInstanceAttribute(unit, attrName, TYPE_INT_ARRAY)) {
        xsArraySetInt(getValueArrayRefAfterValidation(), 0, arrayId);
    }
}

void appendId(int list = -1, int capacity = 0, int value = -1) {
    for (i = 0; < capacity) {
        if (xsArrayGetInt(list, i) == value) {
            return;
        }
        if (xsArrayGetInt(list, i) < 0) {
            xsArraySetInt(list, i, value);
            return;
        }
    }
}

void addUnit(int locationId = -1, int typeId = -1, int lineId = -1, int age = 0,
             int tier = 0, int upgradeItemId = -1, int cavemanExempt = 0,
             int tooltipId = -1) {
    if (unitTableCount >= UNIT_CAPACITY || typeId < 1) {
        return;
    }
    vector unit = new("Unit");
    if (unit == cInvalidVector) {
        xsChatData("<RED>Unitsanity: out of Unit struct instances, dropping unit " + typeId);
        return;
    }
    structSetInt(unit, "typeId", typeId);
    structSetInt(unit, "locationId", locationId);
    structSetInt(unit, "lineId", lineId);
    structSetInt(unit, "age", age);
    structSetInt(unit, "tier", tier);
    structSetInt(unit, "upgradeItemId", upgradeItemId);
    structSetInt(unit, "tooltipId", tooltipId);
    structSetBool(unit, "cavemanExempt", cavemanExempt == 1);
    structSetBool(unit, "trainable", true);
    structSetInt(unit, "owned", 0);
    structSetBool(unit, "hasItems", false);
    structSetBool(unit, "locked", false);
    structSetBool(unit, "hasStatusLine", false);
    setIdList(unit, "itemIds",
              xsArrayCreateInt(UNIT_ITEM_CAPACITY, -1, "us-items-" + unitTableCount));
    setIdList(unit, "variantIds",
              xsArrayCreateInt(UNIT_VARIANT_CAPACITY, -1, "us-variants-" + unitTableCount));
    xsArraySetVector(unitArray, unitTableCount, unit);
    if (typeId < TYPE_INDEX_CAPACITY) {
        xsArraySetInt(typeRowIndex, typeId, unitTableCount);
        if (cavemanExempt == 1 && lineId >= 0 && tier > 0) {
            xsArraySetInt(professionTypes, typeId, 1);
        }
    }
    unitTableCount = unitTableCount + 1;
}

void addUnitUntrainable(int typeId = -1, int civId = -1) {
    if (civId != xsGetPlayerCivilization(1)) {
        return;
    }
    int index = findUnit(typeId);
    if (index < 0) {
        return;
    }
    structSetBool(getUnit(index), "trainable", false);
}

void addUnitItem(int typeId = -1, int itemId = -1) {
    int index = findUnit(typeId);
    if (index < 0) {
        return;
    }
    appendId(idList(getUnit(index), "itemIds"), UNIT_ITEM_CAPACITY, itemId);
}

void addUnitVariant(int typeId = -1, int variantId = -1) {
    int index = findUnit(typeId);
    if (index < 0) {
        return;
    }
    appendId(idList(getUnit(index), "variantIds"), UNIT_VARIANT_CAPACITY, variantId);
    if (variantId >= 0 && variantId < TYPE_INDEX_CAPACITY) {
        xsArraySetInt(canonicalType, variantId, typeId);
    }
}

bool isProfessionType(int typeId = -1) {
    if (typeId < 0 || typeId >= TYPE_INDEX_CAPACITY) {
        return (false);
    }
    return (xsArrayGetInt(professionTypes, typeId) == 1);
}

int canonicalTypeOf(int typeId = -1) {
    if (typeId < 0 || typeId >= TYPE_INDEX_CAPACITY) {
        return (typeId);
    }
    int canonical = xsArrayGetInt(canonicalType, typeId);
    if (canonical < 0) {
        return (typeId);
    }
    return (canonical);
}

float baseStandingGraphic(int typeId = -1) {
    return (xsGetObjectAttribute(0, typeId, cStandingGraphic, 0));
}

int lineTypeWithStandingGraphic(int lineId = -1, float standingGraphic = -1.0) {
    for (j = 0; < unitTableCount) {
        vector row = getUnit(j);
        if (structGetInt(row, "lineId") != lineId) {
            continue;
        }
        int typeId = structGetInt(row, "typeId");
        if (baseStandingGraphic(typeId) == standingGraphic) {
            return (typeId);
        }
    }
    return (-1);
}

int resolvedTypeOf(int unitId = -1) {
    int copyId = xsGetUnitCopyId(unitId);
    if (copyId != xsGetUnitObjectId(unitId)) {
        return (copyId);
    }
    int index = findUnit(copyId);
    if (index < 0) {
        return (copyId);
    }
    int lineId = structGetInt(getUnit(index), "lineId");
    if (lineId < 0) {
        return (copyId);
    }
    float standingGraphic = xsGetUnitAttribute(unitId, cStandingGraphic, 0);
    if (standingGraphic == baseStandingGraphic(copyId)) {
        return (copyId);
    }
    int matched = lineTypeWithStandingGraphic(lineId, standingGraphic);
    if (matched < 0) {
        return (copyId);
    }
    return (matched);
}

void setObjectDisable(int objectId = -1, float disableFlag = 1.0, bool enable = false) {
    xsEffectAmount(cSetAttribute, objectId, cDisabledFlag, disableFlag, 1);
    if (enable) {
        xsEffectAmount(cEnableObject, objectId, cAttributeEnable, 1.0, 1);
    }
}

void setUnitDisable(vector unit = cInvalidVector, float disableFlag = 1.0) {
    bool enable = false;
    if (disableFlag == 0.0 && structGetInt(unit, "tier") == 0
        && ageReached(structGetInt(unit, "age")) && structGetBool(unit, "trainable")
        && structGetInt(unit, "upgradeItemId") < 0) {
        enable = true;
    }
    setObjectDisable(structGetInt(unit, "typeId"), disableFlag, enable);
    int variants = idList(unit, "variantIds");
    for (i = 0; < UNIT_VARIANT_CAPACITY) {
        if (xsArrayGetInt(variants, i) < 0) {
            break;
        }
        setObjectDisable(xsArrayGetInt(variants, i), disableFlag, false);
    }
}

void setUnitHidden(vector unit = cInvalidVector, bool hidden = true) {
    float disableFlag = 0.0; //Enable
    if (hidden) {
        disableFlag = 1.0;
    }
    setUnitDisable(unit, disableFlag);
    structSetBool(unit, "locked", hidden);
}

bool hasItem(int itemId = -1) {
    int offset = itemId - AP_UNIT_ITEM_OFFSET;
    if (offset < 0 || offset >= UNIT_ITEM_SPAN) {
        return (false);
    }
    return (xsArrayGetBool(receivedItems, offset));
}

string professionIcon(int itemId = -1, string held = "", string missing = "") {
    if (hasItem(itemId)) {
        return (materialIcon(held));
    }
    return (materialIcon(missing));
}

void writeUnitStatusLine(vector unit = cInvalidVector, vector location = cInvalidVector) {
    int lineId = -1;
    if (structGetBool(unit, "cavemanExempt") == false) {
        lineId = structGetInt(unit, "lineId");
    }
    string rows = "";
    string vanilla = "";
    for (tier = 0; <= MAX_UNIT_TIER) {
        for (j = 0; < unitTableCount) {
            vector member = getUnit(j);
            if (structGetInt(member, "tier") != tier) {
                continue;
            }
            if (member != unit && (lineId < 0 || structGetInt(member, "lineId") != lineId)) {
                continue;
            }
            int tooltipId = structGetInt(member, "tooltipId");
            if (vanilla == "" && tooltipId >= 0) {
                vanilla = xsGetString(tooltipId);
            }
            vector memberLocation = FindLocationById(structGetInt(member, "locationId"));
            if (ShouldDecorateLocation(memberLocation) == false) {
                continue;
            }
            string name = "";
            if (lineId >= 0) {
                name = xsGetString(tooltipId - EXTENDED_TOOLTIP_OFFSET);
            }
            rows = rows + CheckedSegment(memberLocation, name) + "\n";
        }
    }
    if (vanilla == "") {
        return;
    }
    string banner = "";
    if (structGetBool(unit, "cavemanExempt") && structGetInt(unit, "lineId") >= 0
        && structGetInt(unit, "tier") == 0) {
        banner = ProfessionRow();
    }
    for (j = 0; < unitTableCount) {
        vector target = getUnit(j);
        if (target != unit && (lineId < 0 || structGetInt(target, "lineId") != lineId)) {
            continue;
        }
        if (rows != "") {
            xsSetObjectDescription(1, structGetInt(target, "typeId"), rows + vanilla + banner);
            structSetBool(target, "hasStatusLine", true);
        } else if (structGetBool(target, "hasStatusLine")) {
            xsSetObjectDescription(1, structGetInt(target, "typeId"),
                                   xsGetString(structGetInt(target, "tooltipId")));
            structSetBool(target, "hasStatusLine", false);
        }
    }
}

void RefreshUnitStatusLine(vector location = cInvalidVector) {
    if (unitsanityReady == false || location == cInvalidVector) {
        return;
    }
    int locationId = structGetInt(location, "id");
    vector resolved = FindLocationById(locationId);
    if (resolved == cInvalidVector) {
        return;
    }
    for (j = 0; < unitTableCount) {
        vector unit = getUnit(j);
        if (structGetInt(unit, "locationId") == locationId) {
            writeUnitStatusLine(unit, resolved);
        }
    }
}

void MarkRowOwned(int index = -1) {
    if (index < 0) {
        return;
    }
    vector unit = getUnit(index);
    if (structGetInt(unit, "owned") > 0) {
        return;
    }
    int locationId = structGetInt(unit, "locationId");
    if (locationId < 0) {
        return;
    }
    structSetInt(unit, "owned", 1);
    AP_Check_Location(locationId);
    RefreshUnitStatusLine(FindLocationById(locationId));
}

bool MarkOwnedByType(int typeId = -1) {
    bool found = false;
    int index = findUnit(typeId);
    if (index >= 0) {
        MarkRowOwned(index);
        found = true;
    }
    int canonical = canonicalTypeOf(typeId);
    if (canonical != typeId) {
        int canonicalIndex = findUnit(canonical);
        if (canonicalIndex >= 0) {
            MarkRowOwned(canonicalIndex);
            found = true;
        }
    }
    return (found);
}

void checkOwnedUnits(int units = -1) {
    for (i = 0; < xsArrayGetSize(units)) {
        int unitId = xsArrayGetInt(units, i);
        if (unitId < 0 || IsUnitUntracked(unitId)) {
            continue;
        }
        if (MarkOwnedByType(resolvedTypeOf(unitId)) == false) {
            MarkOwnedByType(xsGetUnitObjectId(unitId));
        }
    }
}

bool hasAllItems(vector unit = cInvalidVector) {
    int items = idList(unit, "itemIds");
    for (i = 0; < UNIT_ITEM_CAPACITY) {
        int itemId = xsArrayGetInt(items, i);
        if (itemId < 0) {
            return (true);
        }
        if (hasItem(itemId) == false) {
            return (false);
        }
    }
    return (true);
}

void refreshUnitLocks() {
    for (j = 0; < unitTableCount) {
        vector unit = getUnit(j);
        if (structGetBool(unit, "locked") == false) {
            continue;
        }
        if (hasAllItems(unit)) {
            structSetBool(unit, "hasItems", true);
            if (isProfession(unit)) {
                structSetBool(unit, "locked", false);
            } else {
                setUnitHidden(unit, false);
            }
            cavemanTargetsStale = true;
            unitsDirty = true;
            TryActivateUpgrade(structGetInt(unit, "upgradeItemId"));
        }
    }
}

bool IsUnitRowLocked(int typeId = -1) {
    if (unitsanityReady == false) {
        return (false);
    }
    int index = findUnit(typeId);
    if (index < 0) {
        return (false);
    }
    vector unit = getUnit(index);
    return (structGetBool(unit, "trainable") && structGetBool(unit, "locked"));
}

bool IsUpgradeRowLocked(int upgradeItemId = -1) {
    if (unitsanityReady == false || upgradeItemId < 0) {
        return (false);
    }
    bool targeted = false;
    for (j = 0; < unitTableCount) {
        vector unit = getUnit(j);
        if (structGetInt(unit, "upgradeItemId") != upgradeItemId) {
            continue;
        }
        if (structGetBool(unit, "locked") == false) {
            return (false);
        }
        targeted = true;
    }
    return (targeted);
}

void UnlockUnitItem(int itemId = -1) {
    int offset = itemId - AP_UNIT_ITEM_OFFSET;
    if (offset < 0 || offset >= UNIT_ITEM_SPAN) {
        return;
    }
    xsArraySetBool(receivedItems, offset, true);
    if (unitsanityReady) {
        refreshUnitLocks();
    }
}

void InitUnitsanityStructs() {
    defineStruct("Unit");
    defineStructAttribute("Unit", "typeId", TYPE_INT);
    defineStructAttribute("Unit", "locationId", TYPE_INT);
    defineStructAttribute("Unit", "lineId", TYPE_INT);
    defineStructAttribute("Unit", "age", TYPE_INT);
    defineStructAttribute("Unit", "tier", TYPE_INT);
    defineStructAttribute("Unit", "upgradeItemId", TYPE_INT);
    defineStructAttribute("Unit", "tooltipId", TYPE_INT);
    defineStructAttribute("Unit", "cavemanExempt", TYPE_BOOL);
    defineStructAttribute("Unit", "trainable", TYPE_BOOL);
    defineStructAttribute("Unit", "owned", TYPE_INT);
    defineStructAttribute("Unit", "hasItems", TYPE_BOOL);
    defineStructAttribute("Unit", "locked", TYPE_BOOL);
    defineStructAttribute("Unit", "hasStatusLine", TYPE_BOOL);
    defineStructAttribute("Unit", "itemIds", TYPE_INT_ARRAY);
    defineStructAttribute("Unit", "variantIds", TYPE_INT_ARRAY);

    unitArray = xsArrayCreateVector(UNIT_CAPACITY, cInvalidVector, "us-units");
    typeRowIndex = xsArrayCreateInt(TYPE_INDEX_CAPACITY, -1, "us-type-rows");
    canonicalType = xsArrayCreateInt(TYPE_INDEX_CAPACITY, -1, "us-canonical");
    professionTypes = xsArrayCreateInt(TYPE_INDEX_CAPACITY, 0, "us-professions");
    receivedItems = xsArrayCreateBool(UNIT_ITEM_SPAN, false, "us-received");
    unitScan = xsArrayCreateInt(1, -1, "us-scan-a");
    lastUnitScan = xsArrayCreateInt(1, -1, "us-scan-b");
    newUnits = xsArrayCreateInt(1, -1, "us-new");
    untrackedUnitIds = xsArrayCreateInt(UNTRACKED_UNIT_CAPACITY, -1, "us-untracked");
}

void InitUnitsanity() {
    if (AP_US_MODE == UNITSANITY_NONE) {
        return;
    }
    if (US_SEED_HIGH != AP_SEED_HIGH || US_SEED_LOW != AP_SEED_LOW) {
        xsChatData("<RED>Unitsanity: unit data is from the wrong seed. Run /install in the Age 2 client.");
        return;
    }

    InitUnitsanityStructs();
    LoadUnitTable();

    if (unitTableCount == 0) {
        xsChatData("<RED>Unitsanity is enabled but no units are installed. Run /install for this seed.");
        return;
    }

    for (j = 0; < unitTableCount) {
        vector unit = getUnit(j);
        setUnitHidden(unit, true);
        int locationId = structGetInt(unit, "locationId");
        if (locationId >= 0) {
            AddLocation(locationId);
        }
    }

    unitsanityReady = true;
    xsEnableRule("UnitsanityChecks");
}

int PROFESSION_SWEEP_SECONDS = 2;
int lastProfessionSweep = -1;
float unitsResearchCount = -1.0;

int collectNewUnits(int units = -1) {
    int newCount = 0;
    int j = 0;
    for (i = 0; < xsArrayGetSize(units)) {
        int unitId = xsArrayGetInt(units, i);
        while (j < lastUnitCount && xsArrayGetInt(lastUnitScan, j) < unitId) {
            j = j + 1;
        }
        if (j < lastUnitCount && xsArrayGetInt(lastUnitScan, j) == unitId) {
            continue;
        }
        if (newCount >= xsArrayGetSize(newUnits)) {
            xsArrayResizeInt(newUnits, newCount * 2);
        }
        xsArraySetInt(newUnits, newCount, unitId);
        newCount = newCount + 1;
    }
    if (newCount == 0) {
        return (-1);
    }
    xsArrayResizeInt(newUnits, newCount);
    return (newUnits);
}

bool anyUnitWithLockedProfession(int units = -1) {
    if (professionsReady == false) {
        return (false);
    }
    for (i = 0; < xsArrayGetSize(units)) {
        int unitId = xsArrayGetInt(units, i);
        if (unitId < 0) {
            continue;
        }
        if (IsUnitUntracked(unitId)) {
            continue;
        }
        int typeId = xsGetUnitObjectId(unitId);
        if (isProfessionType(typeId) && structGetBool(getUnit(findUnit(typeId)), "locked")) {
            return (true);
        }
    }
    return (false);
}

void swapUnitScans(int units = -1) {
    unitScan = lastUnitScan;
    lastUnitScan = units;
    lastUnitCount = xsArrayGetSize(units);
}

rule UnitsanityChecks
    inactive
    highFrequency
    group Unitsanity
{
    if (unitsanityReady == false || startupGranted == 0) {
        return;
    }

    int units = xsGetPlayerUnitIds(1, -1, unitScan);
    if (units < 0) {
        return;
    }
    unitScan = units;
    pruneUntrackedUnits(units);

    float researched = xsPlayerAttribute(1, cAttributeResearchCount);
    if (researched > unitsResearchCount) {
        unitsResearchCount = researched;
        unitsDirty = true;
    }

    int passUnits = units;
    if (unitsDirty == false) {
        passUnits = collectNewUnits(units);
    }

    if (passUnits >= 0) {
        unitsTransformed = false;
        ApplyCaveman(passUnits);
        if (anyUnitWithLockedProfession(passUnits)) {
            EvictProfessions();
        }
        if (unitsTransformed) {
            return;
        }
        checkOwnedUnits(passUnits);
    }

    unitsDirty = false;
    swapUnitScans(units);

    if (xsGetGameTime() - lastProfessionSweep >= PROFESSION_SWEEP_SECONDS) {
        lastProfessionSweep = xsGetGameTime();
        CheckProfessionLocations(units);
    }
}
