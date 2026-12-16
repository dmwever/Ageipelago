include "./AP.xs";

void InitScenarioLocations() {
  // Scenario-Specific - Not defeatsanity/relics
  AddLocations(30400, 30404);
}

void GiveScenarioItems() {
  ReadScenarioItemFile("GEN4");
}

void SetScenarioAge() {
  SetVanillaAge(CASTLE_AGE);
}

void main() {
  SetScenarioId(304);
  InitAP();
}

// Scenario-specific locations
void CheckVictoryLocation() {
  AP_Check_Location(30400);
}

void Victory() {
  GiveVictory();
  CheckVictoryLocation();
}

bool VictoryChecked() {
  return (IsCheckedOnServer(30400));
}

void DefeatRussians() {
  AP_Check_Location(30401);
}

bool DefeatRussiansChecked() {
  return (IsCheckedOnServer(30401));
}

void DefeatKhwarazm() {
  AP_Check_Location(30402);
}

bool DefeatKhwarazmChecked() {
  return (IsCheckedOnServer(30402));
}

void KipchaksSurrender() {
  AP_Check_Location(30403);
}

bool KipchaksSurrenderChecked() {
  return (IsCheckedOnServer(30403));
}

void AssassinateTheShah() {
  AP_Check_Location(30404);
}

bool AssassinateTheShahChecked() {
  return (IsCheckedOnServer(30404));
}

void SetPavilionLayout() {
    SetPavilionPlacement(219, 58, PAVILION_FACE_SW);
}
