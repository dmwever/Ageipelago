include "./AP.xs";

void InitScenarioLocations() {
  // Scenario-Specific - Not defeatsanity/relics
  AddLocations(10400, 10407);
}

void GiveScenarioItems() {
  ReadScenarioItemFile("ATT4");
}

void SetScenarioAge() {
  SetVanillaAge(CASTLE_AGE);
}

void main() {
  SetScenarioId(104);
  InitAP();
}

// Scenario-specific locations
void CheckVictoryLocation() {
  AP_Check_Location(10400);
}

void Victory() {
  GiveVictory();
  CheckVictoryLocation();
}

bool VictoryChecked() {
  return (IsCheckedOnServer(10400));
}

void DefeatBurgundyAll() {
  AP_Check_Location(10401);
}

void DefeatMetz() {
  AP_Check_Location(10402);
}

bool DefeatMetzChecked() {
  return (IsCheckedOnServer(10402));
}

void DefeatOrleans() {
  AP_Check_Location(10403);
}

bool DefeatOrleansChecked() {
  return (IsCheckedOnServer(10403));
}

void DefeatRomanArmy() {
  AP_Check_Location(10404);
}

bool DefeatRomanArmyChecked() {
  return (IsCheckedOnServer(10404));
}

void TributeBurgundyAll() {
  AP_Check_Location(10405);
}

bool TributeBurgundyAllChecked() {
  return (IsCheckedOnServer(10405));
}

void CastleBurgundyAll() {
  AP_Check_Location(10406);
}

void DefeatOrAllyBurgundyAny() {
  AP_Check_Location(10407);
}

void SetPavilionLayout() {
    SetPavilionPlacement(146, 167, PAVILION_FACE_NW);
}
