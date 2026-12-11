//General Items
void TOWN_CENTER_WOOD() {
    xsEffectAmount(cModResource, cAttributeWood, cAttributeAdd, 275.0, 1);
}

void TOWN_CENTER_STONE() {
    xsEffectAmount(cModResource, cAttributeStone, cAttributeAdd, 100.0, 1);
}

void StartingVillagerFood() {
    xsEffectAmount(cModResource, cAttributeFood, cAttributeAdd, 150.0, 1);
}

void LumberCampWood() {
    xsEffectAmount(cModResource, cAttributeWood, cAttributeAdd, 100.0, 1);
}

void MuleCartResources() {
    xsEffectAmount(cModResource, cAttributeWood, cAttributeAdd, 80.0, 1);
    xsEffectAmount(cModResource, cAttributeFood, cAttributeAdd, 20.0, 1);
}

void DockWood() {
    xsEffectAmount(cModResource, cAttributeWood, cAttributeAdd, 150.0, 1);
}

void MarketWood() {
    xsEffectAmount(cModResource, cAttributeWood, cAttributeAdd, 175.0, 1);
}

void FeudalAgeFood() {
    xsEffectAmount(cModResource, cAttributeFood, cAttributeAdd, 500.0, 1);
}

// Scenario-specific items

//Attila 1
bool attila1BledasCamp = false;
void Attila1BledasCamp() {
    attila1BledasCamp = true;
}

bool HasAttila1BledasCamp() {
    return (attila1BledasCamp);
}

bool attila1AttilasCamp = false;
void Attila1AttilasCamp() {
    attila1AttilasCamp = true;
}

bool HasAttila1AttilasCamp() {
    return (attila1AttilasCamp);
}

//Attila 2
bool attila2Villagers = false;
void Attila2Villagers() {
    attila2Villagers = true;
}

bool HasAttila2Villagers() {
    return (attila2Villagers);
}

//Attila 3
bool attila3RedGold = false;
void Attila3RedGold() {
    attila3RedGold = true;
}

bool HasAttila3RedGold() {
    return (attila3RedGold);
}

bool attila3GreenGold = false;
void Attila3GreenGold() {
    attila3GreenGold = true;
}

bool HasAttila3GreenGold() {
    return (attila3GreenGold);
}

//Joan 1
bool joan1Transports = false;
void Joan1Transports() {
    joan1Transports = true;
}

bool HasJoan1Transports() {
    return (joan1Transports);
}

//Joan 2
bool joan2Carts = false;
void Joan2Carts() {
    joan2Carts = true;
}

bool HasJoan2Carts() {
    return (joan2Carts);
}

bool joan2Orleans = false;
void Joan2Orleans() {
    joan2Orleans = true;
}

bool HasJoan2Orleans() {
    return (joan2Orleans);
}

bool joan2Dock = false;
void Joan2Dock() {
    joan2Dock = true;
}

bool HasJoan2Dock() {
    return (joan2Dock);
}

// Joan 3
bool joan3Boats = false;
void Joan3Boats() {
    joan3Boats = true;
}

bool HasJoan3Boats() {
    return (joan3Boats);
}

// Joan 4
bool joan4Base = false;
void Joan4Base() {
    joan4Base = true;
}

bool HasJoan4Base() {
    return (joan4Base);
}

// Joan 5
bool joan5Refugee1 = false;
void Joan5Refugee1() {
    joan5Refugee1 = true;
}

bool HasJoan5Refugee1() {
    return (joan5Refugee1);
}

bool joan5Refugee2 = false;
void Joan5Refugee2() {
    joan5Refugee2 = true;
}

bool HasJoan5Refugee2() {
    return (joan5Refugee2);
}

bool joan5Refugee3 = false;
void Joan5Refugee3() {
    joan5Refugee3 = true;
}

bool HasJoan5Refugee3() {
    return (joan5Refugee3);
}

bool joan5Refugee4 = false;
void Joan5Refugee4() {
    joan5Refugee4 = true;
}

bool HasJoan5Refugee4() {
    return (joan5Refugee4);
}

bool joan5Refugee5 = false;
void Joan5Refugee5() {
    joan5Refugee5 = true;
}

bool HasJoan5Refugee5() {
    return (joan5Refugee5);
}

bool joan5Refugee6 = false;
void Joan5Refugee6() {
    joan5Refugee6 = true;
}

bool HasJoan5Refugee6() {
    return (joan5Refugee6);
}

bool joan5Refugee7 = false;
void Joan5Refugee7() {
    joan5Refugee7 = true;
}

bool HasJoan5Refugee7() {
    return (joan5Refugee7);
}

bool joan5Refugee8 = false;
void Joan5Refugee8() {
    joan5Refugee8 = true;
}

bool HasJoan5Refugee8() {
    return (joan5Refugee8);
}

bool joan5Refugee9 = false;
void Joan5Refugee9() {
    joan5Refugee9 = true;
}

bool HasJoan5Refugee9() {
    return (joan5Refugee9);
}

bool joan5Refugee10 = false;
void Joan5Refugee10() {
    joan5Refugee10 = true;
}

bool HasJoan5Refugee10() {
    return (joan5Refugee10);
}

// Joan 6
bool joan6Army = false;
void Joan6Army() {
    joan6Army = true;
}

bool HasJoan6Army() {
    return (joan6Army);
}


// Genghis 2
bool genghis2TayichiudBase = false;
void Genghis2TayichiudBase() {
    genghis2TayichiudBase = true;
}

bool HasGenghis2TayichiudBase() {
    return (genghis2TayichiudBase);
}


// Attila 5
bool attila5Deathmatch = false;
void Attila5Deathmatch() {
    if (attila5Deathmatch) {
        return;
    }
    attila5Deathmatch = true;
    if (scenarioId == 105) {
        xsEffectAmount(cModResource, cAttributeFood, cAttributeAdd, 7000.0, 1);
        xsEffectAmount(cModResource, cAttributeWood, cAttributeAdd, 1000.0, 1);
        xsEffectAmount(cModResource, cAttributeStone, cAttributeAdd, 500.0, 1);
        xsEffectAmount(cModResource, cAttributeGold, cAttributeAdd, 7250.0, 1);
    }
}

bool HasAttila5Deathmatch() {
    return (attila5Deathmatch);
}


// Genghis 3
bool genghis3Transport = false;
void Genghis3Transport() {
    genghis3Transport = true;
}

bool HasGenghis3Transport() {
    return (genghis3Transport);
}


// Genghis 4
bool genghis4KipchakCamp = false;
void Genghis4KipchakCamp() {
    genghis4KipchakCamp = true;
}

bool HasGenghis4KipchakCamp() {
    return (genghis4KipchakCamp);
}


void GiveProgressionItem(int itemId = -1) {
    switch(itemId) {
        case 1000: {
            TOWN_CENTER_WOOD();
        }
        case 1001: {
            TOWN_CENTER_STONE();
        }
        case 1002: {
            Attila1BledasCamp();
        }
        case 1003: {
            Attila1AttilasCamp();
        }
        case 1004: {
            Attila2Villagers();
        }
        case 1005: {
            Attila3RedGold();
        }
        case 1006: {
            Attila3GreenGold();
        }
        case 1007: {
            Joan1Transports();
        }
        case 1008: {
            Joan2Orleans();
        }
        case 1009: {
            Joan2Carts();
        }
        case 1010: {
            Joan2Dock();
        }
        case 1011: {
            Joan3Boats();
        }
        case 1012: {
            Joan4Base();
        }
        case 1013: {
            Joan5Refugee1();
        }
        case 1014: {
            Joan5Refugee2();
        }
        case 1015: {
            Joan5Refugee3();
        }
        case 1016: {
            Joan5Refugee4();
        }
        case 1017: {
            Joan5Refugee5();
        }
        case 1018: {
            Joan5Refugee6();
        }
        case 1019: {
            Joan5Refugee7();
        }
        case 1020: {
            Joan5Refugee8();
        }
        case 1021: {
            Joan5Refugee9();
        }
        case 1022: {
            Joan5Refugee10();
        }
        case 1023: {
            Joan6Army();
        }
        case 1024: {
            StartingVillagerFood();
        }
        case 1026: {
            Genghis2TayichiudBase();
        }
        case 1027: {
            Attila5Deathmatch();
        }
        case 1028: {
            Genghis3Transport();
        }
        case 1031: {
            Genghis4KipchakCamp();
        }
        case 1032: {
            LumberCampWood();
        }
        case 1033: {
            MuleCartResources();
        }
        case 1034: {
            DockWood();
        }
        case 1035: {
            MarketWood();
        }
        case 1036: {
            FeudalAgeFood();
        }
    }
}