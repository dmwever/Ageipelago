include "./AP.xs";

void InitScenarioLocations() {
  // Scenario-Specific - Not defeatsanity/relics
  AddLocations(20600, 20604);
}

void GiveScenarioItems() {
  ReadScenarioItemFile("JOAN6");
}

void SetScenarioAge() {
  SetVanillaAge(CASTLE_AGE);
}

void main() {
  SetScenarioId(206);
  InitAP();
}

// Scenario-specific locations
void CheckVictoryLocation() {
  AP_Check_Location(20600);
}

void Victory() {
  GiveVictory();
  CheckVictoryLocation();
}

bool VictoryChecked() {
  return (IsCheckedOnServer(20600));
}

void LaHire() {
  AP_Check_Location(20601);
}

bool LaHireChecked() {
  return (IsCheckedOnServer(20601));
}

void FrenchArmy() {
  AP_Check_Location(20602);
}

bool FrenchArmyChecked() {
  return (IsCheckedOnServer(20602));
}

void FrenchArtillery() {
  AP_Check_Location(20603);
}

bool FrenchArtilleryChecked() {
  return (IsCheckedOnServer(20603));
}

void BurgundianTown() {
  AP_Check_Location(20604);
}

bool BurgundianTownChecked() {
  return (IsCheckedOnServer(20604));
}

void SetPavilionLayout() {
    SetPavilionPlacement(143, 122, PAVILION_FACE_SW);
}
