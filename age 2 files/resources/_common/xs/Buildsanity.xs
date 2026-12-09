vector buildsanity = cInvalidVector;

vector getBuildingByName(int arrayId = -1, string name = "") {
    if (arrayId == -1) {
        xsChatData("ContainsName: No Array Set");
        return (cInvalidVector);
    }

    int arraySize = xsArrayGetSize(arrayId);

    for (i = 0; < arraySize) {
        vector building = xsArrayGetVector(arrayId, i);
        string buildingName = structGetString(building, "name");
        if (buildingName == name) {
            return (building);
        }
    }
    return (cInvalidVector);
}

int getBuildingsByCost(int arrayId = -1, float cost = -1.0) {
    if (arrayId == -1) {
        xsChatData("getBuildingsByCost: No Array Set");
        return (-1);
    }

    int arraySize = xsArrayGetSize(arrayId);
    
    int filteredArray = xsArrayCreateVector(10, cInvalidVector);

    int j = 0;
    for (i = 0; < arraySize) {
        vector building = xsArrayGetVector(arrayId, i);
        float buildingCost = structGetFloat(building, "resourceCost");
        if (buildingCost == cost) {
            xsArraySetVector(filteredArray, j, building);
            j = j + 1;
        }
    }

    return (filteredArray);
}

vector createLocationLock(string buildingName = "", int buildingId = -1, float cost = 0.0,
                          int locationId = -1, int age = 25, int tooltipId = -1) {
    vector building = new("Building");
    structSetString(building, "name", buildingName);
    structSetInt(building, "id", buildingId);
    structSetInt(building, "playerCount", xsGetObjectCount(1, structGetInt(building, "id")));
    structSetFloat(building, "resourceCost", cost);
    structSetInt(building, "locationId", locationId);
    structSetInt(building, "age", age);
    structSetInt(building, "tooltipId", tooltipId);
    structSetBool(building, "hasStatusLine", false);
    xsEffectAmount(cSetAttribute, buildingId, cDisabledFlag, 1.0, 1);

    vector location = AddLocation(locationId);
    return (building);
}

void InitBuildsanityStructs() {
    defineStruct("Building");
    defineStructAttribute("Building", "name", TYPE_STRING);
    defineStructAttribute("Building", "id", TYPE_INT);
    defineStructAttribute("Building", "playerCount", TYPE_INT);
    defineStructAttribute("Building", "resourceCost", TYPE_FLOAT);
    defineStructAttribute("Building", "locationId", TYPE_INT);
    defineStructAttribute("Building", "age", TYPE_INT);
    defineStructAttribute("Building", "tooltipId", TYPE_INT);
    defineStructAttribute("Building", "hasStatusLine", TYPE_BOOL);

    defineStruct("Buildsanity");
    defineStructAttribute("Buildsanity", "buildings", TYPE_STRUCT_ARRAY);
    defineStructAttribute("Buildsanity", "currentBuildingTotalCost", TYPE_FLOAT);
    defineStructAttribute("Buildsanity", "castlesBuilt", TYPE_FLOAT);
    defineStructAttribute("Buildsanity", "wondersBuilt", TYPE_FLOAT);

    buildsanity = new("Buildsanity");
    int buildings = xsArrayCreateVector(50, cInvalidVector, "p1-buildings");
    structSetInt(buildsanity, "buildings", buildings);
}

void CreateBuildingLocations() {
    int buildings = structGetInt(buildsanity, "buildings");

    vector wonder = createLocationLock("Wonder", WONDER, 3000.0, 200, IMPERIAL_AGE, 26182);
    xsArraySetVector(buildings, 0, wonder);

    vector outpost = createLocationLock("Outpost", OUTPOST, 30.0, 201, DARK_AGE, 26504);
    xsArraySetVector(buildings, 1, outpost);

    // Economy
    vector townCenter = createLocationLock("Town Center", TOWN_CENTER_FOUNDATION, 275.0, 202, DARK_AGE, 26164);
    structSetInt(townCenter, "playerCount", xsGetObjectCount(1, townCenterId));
    xsArraySetVector(buildings, 2, townCenter);

    vector house = createLocationLock("House", HOUSE, 25.0, 203, DARK_AGE, 26344);
    xsArraySetVector(buildings, 3, house);

    vector mill = createLocationLock("Mill", MILL, 100.0, 204, DARK_AGE, 26157);
    xsArraySetVector(buildings, 4, mill);
    
    vector miningCamp = createLocationLock("Mining Camp", MINING_CAMP, 100.0, 205, DARK_AGE, 26487);
    xsArraySetVector(buildings, 5, miningCamp);
    
    vector lumberCamp = createLocationLock("Lumber Camp", LUMBER_CAMP, 100.0, 206, DARK_AGE, 26464);
    xsArraySetVector(buildings, 6, lumberCamp);
    
    vector farm = createLocationLock("Farm", FARM, 60.0, 207, DARK_AGE, 26149);
    xsArraySetVector(buildings, 7, farm);

    vector fishTrap = createLocationLock("Fish Trap", FISH_TRAP, 100.0, 208, FEUDAL_AGE, 26495);
    xsArraySetVector(buildings, 8, fishTrap);

    vector dock = createLocationLock("Dock", DOCK, 150.0, 209, DARK_AGE, 26144);
    xsArraySetVector(buildings, 9, dock);

    vector market = createLocationLock("Market", MARKET, 175.0, 210, FEUDAL_AGE, 26161);
    xsArraySetVector(buildings, 10, market);
    
    // Tech
    vector university = createLocationLock("University", UNIVERSITY, 200.0, 211, CASTLE_AGE, 26176);
    xsArraySetVector(buildings, 11, university);

    vector blacksmith = createLocationLock("Blacksmith", BLACKSMITH, 150.0, 212, FEUDAL_AGE, 26131);
    xsArraySetVector(buildings, 12, blacksmith);

    vector monastery = createLocationLock("Monastery", MONASTERY, 175.0, 213, CASTLE_AGE, 26138);
    xsArraySetVector(buildings, 13, monastery);
    
    // Military
    vector barracks = createLocationLock("Barracks", BARRACKS, 175.0, 214, DARK_AGE, 26135);
    xsArraySetVector(buildings, 14, barracks);

    vector archeryRange = createLocationLock("Archery Range", ARCHERY_RANGE, 175.0, 215, FEUDAL_AGE, 26128);
    xsArraySetVector(buildings, 15, archeryRange);

    vector stable = createLocationLock("Stable", STABLE, 175.0, 216, FEUDAL_AGE, 26171);
    xsArraySetVector(buildings, 16, stable);

    vector siegeWorkshop = createLocationLock("Siege Workshop", SIEGE_WORKSHOP, 200.0, 217, CASTLE_AGE, 26169);
    xsArraySetVector(buildings, 17, siegeWorkshop);

    vector castle = createLocationLock("Castle", CASTLE, 650.0, 218, CASTLE_AGE, 26142);
    xsArraySetVector(buildings, 18, castle);
    
    // Defense
    vector palisadeGate = createLocationLock("Palisade Gate", PALISADE_GATE, 30.0, 219, DARK_AGE, 26186);
    xsArraySetVector(buildings, 19, palisadeGate);

    vector gate = createLocationLock("Stone Gate", GATE, 30.0, 220, FEUDAL_AGE, 26185);
    xsArraySetVector(buildings, 20, gate);

    vector palisadeWall = createLocationLock("Palisade Wall", PALISADE_WALL, 3.0, 221, DARK_AGE, 26202);
    xsArraySetVector(buildings, 21, palisadeWall);

    vector wall = createLocationLock("Stone Wall", STONE_WALL, 5.0, 222, FEUDAL_AGE, 26203);
    xsArraySetVector(buildings, 22, wall);

    vector watchTower = createLocationLock("Watch Tower", WATCH_TOWER, 160.0, 223, FEUDAL_AGE, 26178);
    xsArraySetVector(buildings, 23, watchTower);

    vector bombardTower = createLocationLock("Bombard Tower", BOMBARD_TOWER, 225.0, 224, IMPERIAL_AGE, 26156);
    xsArraySetVector(buildings, 24, bombardTower);
    
    // Unique
    vector folwark = createLocationLock("Folwark", FOLWARK, 100.0, 225, DARK_AGE, 26581);
    xsArraySetVector(buildings, 25, folwark);

    vector muleCart = createLocationLock("Mule Cart", MULE_CART, 100.0, 226, DARK_AGE, 26045);
    xsArraySetVector(buildings, 26, muleCart);

    vector pasture = createLocationLock("Pasture", PASTURE, 110.0, 227, DARK_AGE, 26895);
    xsArraySetVector(buildings, 27, pasture);

    vector harbor = createLocationLock("Harbor", HARBOR, 150.0, 228, CASTLE_AGE, 26249);
    xsArraySetVector(buildings, 28, harbor);

    vector caravanserai = createLocationLock("Caravanserai", CARAVANSERAI, 225.0, 229, IMPERIAL_AGE, 26440);
    xsArraySetVector(buildings, 29, caravanserai);

    vector feitoria = createLocationLock("Feitoria", FEITORIA, 650.0, 230, IMPERIAL_AGE, 26159);
    xsArraySetVector(buildings, 30, feitoria);

    vector settlement = createLocationLock("Settlement", SETTLEMENT, 125.0, 231, DARK_AGE, 26509);
    xsArraySetVector(buildings, 31, settlement);

    vector fortifiedChurch = createLocationLock("Fortified Church", FORTIFIED_CHURCH, 200.0, 232, CASTLE_AGE, 26038);
    xsArraySetVector(buildings, 32, fortifiedChurch);

    vector krepost = createLocationLock("Krepost", KREPOST, 350.0, 233, CASTLE_AGE, 26349);
    xsArraySetVector(buildings, 33, krepost);

    vector donjon = createLocationLock("Donjon", DONJON, 225.0, 234, DARK_AGE, 26544);
    xsArraySetVector(buildings, 34, donjon);
}

void InitBuildsanity() {
    InitBuildsanityStructs();
    CreateBuildingLocations();
    structSetFloat(buildsanity, "currentBuildingTotalCost", xsPlayerAttribute(1, cAttributeValueCurrentBuildings));
    structSetFloat(buildsanity, "castlesBuilt", xsPlayerAttribute(1, cAttributeTotalCastlesBuilt));
    structSetFloat(buildsanity, "wondersBuilt", xsPlayerAttribute(1, cAttributeTotalWondersBuilt));

    xsEnableRule("BuildsanityChecks");
}

int getGatesCount() {
    int gateCount =
        xsGetObjectCount(1, gateAscendingId) +
        xsGetObjectCount(1, gateAscendingOpenId) +
        xsGetObjectCount(1, gateDescendingId) +
        xsGetObjectCount(1, gateDescendingOpenId) +
        xsGetObjectCount(1, gateHorizontalId) +
        xsGetObjectCount(1, gateHorizontalOpenId) +
        xsGetObjectCount(1, gateVerticalId) +
        xsGetObjectCount(1, gateVerticalOpenId);
    return (gateCount);
}

int getPalisadeGatesCount() {
    int palisadeGateCount =
        xsGetObjectCount(1, palisadeGateAscendingId) +
        xsGetObjectCount(1, palisadeGateAscendingOpenId) +
        xsGetObjectCount(1, palisadeGateDescendingId) +
        xsGetObjectCount(1, palisadeGateDescendingOpenId) +
        xsGetObjectCount(1, palisadeGateHorizontalId) +
        xsGetObjectCount(1, palisadeGateHorizontalOpenId) +
        xsGetObjectCount(1, palisadeGateVerticalId) +
        xsGetObjectCount(1, palisadeGateVerticalOpenId);
    return (palisadeGateCount);
} 
bool Built(int buildings = -1, string name = "") {
    if (name == "" || buildings == -1) {
        return (false);
    }
    vector building = getBuildingByName(buildings, name);
    int built = xsGetObjectCount(1, structGetInt(building, "id"));
    if (name == "Town Center") {
        built = xsGetObjectCount(1, townCenterId);
    }
    if (name == "Stone Gate") {
        built = getGatesCount();
    }
    if (name == "Palisade Gate") {
        built = getPalisadeGatesCount();
    }
    if (built > structGetInt(building, "playerCount")) {
        return (true);
    }
    return (false);
}

void updateCosts(int buildings = -1) {
    for (i = 0; < xsArrayGetSize(buildings)) {
        vector building = xsArrayGetVector(buildings, i);
        int built = xsGetObjectCount(1, structGetInt(building, "id"));
        if (structGetString(building, "name") == "Town Center") {
            built = xsGetObjectCount(1, townCenterId);
        }
        if (structGetString(building, "name") == "Stone Gate") {
            built = getGatesCount();
        }
        if (structGetString(building, "name") == "Palisade Gate") {
            built = getPalisadeGatesCount();
        }
        if (built > structGetInt(building, "playerCount")) {
            structSetInt(building, "playerCount", built);
        }
    }
}

void RefreshBuildingStatusLine(vector location = cInvalidVector) {
    if (location == cInvalidVector) {
        return;
    }
    int buildings = structGetInt(buildsanity, "buildings");
    if (buildings < 0) {
        return;
    }
    int locationId = structGetInt(location, "id");
    int index = locationId - AP_BUILDING_ITEM_OFFSET;
    if (index < 0 || index >= xsArrayGetSize(buildings)) {
        return;
    }
    vector building = xsArrayGetVector(buildings, index);
    if (building == cInvalidVector || structGetInt(building, "locationId") != locationId) {
        return;
    }
    int tooltipId = structGetInt(building, "tooltipId");
    if (tooltipId < 0) {
        return;
    }
    int buildingId = structGetInt(building, "id");
    if (ShouldDecorateLocation(location) == false) {
        if (structGetBool(building, "hasStatusLine")) {
            xsSetObjectDescription(1, buildingId, xsGetString(tooltipId));
            structSetBool(building, "hasStatusLine", false);
        }
        return;
    }
    xsSetObjectDescription(1, buildingId, CheckedStatusText(location, tooltipId));
    structSetBool(building, "hasStatusLine", true);
}

void RefreshBuildingDescriptions() {
    if (buildsanity == cInvalidVector) {
        return;
    }
    int buildings = structGetInt(buildsanity, "buildings");
    if (buildings < 0) {
        return;
    }
    for (i = 0; < xsArrayGetSize(buildings)) {
        vector building = xsArrayGetVector(buildings, i);
        if (building == cInvalidVector) {
            continue;
        }
        RefreshBuildingStatusLine(FindLocationById(structGetInt(building, "locationId")));
    }
}

rule BuildsanityChecks
    inactive
    group Buildsanity
    highFrequency
{
    float buildingTotalCost = xsPlayerAttribute(1, cAttributeValueCurrentBuildings);
    float castlesBuilt = xsPlayerAttribute(1, cAttributeTotalCastlesBuilt);
    float wondersBuilt = xsPlayerAttribute(1, cAttributeTotalWondersBuilt);

    if (structGetFloat(buildsanity, "currentBuildingTotalCost") > buildingTotalCost) {
        structSetFloat(buildsanity, "currentBuildingTotalCost", buildingTotalCost);
        return;
    }

    if (castlesBuilt > structGetFloat(buildsanity, "castlesBuilt")) {
        structSetFloat(buildsanity, "castlesBuilt", castlesBuilt);
        AP_Check_Location(218);
        RefreshBuildingStatusLine(FindLocationById(218));
        return;
    }

    if (wondersBuilt > structGetFloat(buildsanity, "wondersBuilt")) {
        structSetFloat(buildsanity, "wondersBuilt", wondersBuilt);
        AP_Check_Location(200);
        RefreshBuildingStatusLine(FindLocationById(200));
        return;
    }
    
    if (structGetFloat(buildsanity, "currentBuildingTotalCost") == buildingTotalCost) {
        updateCosts(structGetInt(buildsanity, "buildings"));
        return;
    }

    int buildings = structGetInt(buildsanity, "buildings");
    float newBuildingCost = buildingTotalCost - structGetFloat(buildsanity, "currentBuildingTotalCost");

    int buildingsAtCost = getBuildingsByCost(buildings, newBuildingCost);
    for (i = 0; < xsArrayGetSize(buildingsAtCost)) {
        vector building = xsArrayGetVector(buildingsAtCost, i);
        if (Built(buildings, structGetString(building, "name"))) {
            AP_Check_Location(structGetInt(building, "locationId"));
            RefreshBuildingStatusLine(FindLocationById(structGetInt(building, "locationId")));
        }
    }

    updateCosts(buildings);

    structSetFloat(buildsanity, "currentBuildingTotalCost", buildingTotalCost);
}

bool civBuilds(vector building = cInvalidVector) {
    int id = structGetInt(building, "id");
    if (id == FOLWARK || id == MULE_CART || id == PASTURE || id == HARBOR
        || id == CARAVANSERAI || id == FEITORIA || id == SETTLEMENT
        || id == FORTIFIED_CHURCH || id == KREPOST || id == DONJON
        || id == BOMBARD_TOWER) {
        return (false);
    }
    if (id == HOUSE && xsGetPlayerCivilization(1) == CIV_HUNS) {
        return (false);
    }
    return (true);
}

bool checkPrerequisites(vector building = cInvalidVector) {
    if (building == cInvalidVector) {
        xsChatData("<RED>checkPrerequisites: Building not found.");
        return (true);
    }

    string name = structGetString(building, "name");

    if (name == "Farm") {
        if (xsGetObjectCount(1, MILL) > 0) {
            xsEffectAmount(cEnableObject, FARM, cAttributeEnable, 1.0, 1);
        }
        return (true);
    }

    if (name == "Market") {
        if (xsGetObjectCount(1, MILL) > 0 && ageReached(FEUDAL_AGE)) {
            xsEffectAmount(cEnableObject, MARKET, cAttributeEnable, 1.0, 1);
        }
        return (true);
    }

    if (name == "Stable" || name == "Archery Range") {
        if (xsGetObjectCount(1, BARRACKS) > 0 && ageReached(FEUDAL_AGE)) {
            xsEffectAmount(cEnableObject, structGetInt(building, "id"), cAttributeEnable, 1.0, 1);
        }
        return (true);
    }

    if (name == "Siege Workshop") {
        if (xsGetObjectCount(1, BLACKSMITH) > 0 && ageReached(CASTLE_AGE)) {
            xsEffectAmount(cEnableObject, SIEGE_WORKSHOP, cAttributeEnable, 1.0, 1);
        }
        return (true);
    }

    return (false);
}

void UnlockBuilding(int index = -1) {
    int buildings = structGetInt(buildsanity, "buildings");

    vector building = xsArrayGetVector(buildings, index);
    
    int id = structGetInt(building, "id");
    xsEffectAmount(cSetAttribute, id, cDisabledFlag, 0.0, 1);

    if (checkPrerequisites(building) == false && ageReached(structGetInt(building, "age"))
        && civBuilds(building)) {
        xsEffectAmount(cEnableObject, id, cAttributeEnable, 1.0, 1);
    }
}