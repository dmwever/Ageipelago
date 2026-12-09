include "./AP.xs";

void InitScenarioLocations() {
  // Scenario-Specific - Not defeatsanity/relics
  AddLocations(30600, 30601);
}

void GiveScenarioItems() {
  ReadScenarioItemFile("GEN6");
}

void SetScenarioAge() {
  SetVanillaAge(IMPERIAL_AGE);
}

void main() {
  SetScenarioId(306);
  InitAP();
}

// Scenario-specific locations
void CheckVictoryLocation() {
  AP_Check_Location(30600);
}

// Winning also sends Subotai Arrives: a run that razes all four Hungarian
// strongholds before the fortieth minute never sees him turn up.
void Victory() {
  GiveVictory();
  CheckVictoryLocation();
  AP_Check_Location(30601);
}

bool VictoryChecked() {
  return (IsCheckedOnServer(30600));
}

void SubotaiArrives() {
  AP_Check_Location(30601);
}

bool SubotaiArrivesChecked() {
  return (IsCheckedOnServer(30601));
}

void SetPavilionLayout() {
    SetPavilionPlacement(104, 3, PAVILION_FACE_SE);
}
