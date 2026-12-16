bool classificationLoaded = false;

string materialIcon(string material = "") {
    return ("<MATERIAL=" + material + ",1>");
}

string checkedMark() {
    return (materialIcon("CheckBoxChecked"));
}

string uncheckedMark() {
    return (materialIcon("CheckBoxUnchecked"));
}

string classificationTag(int locationClass = 0) {
    if (locationClass == LOCATION_CLASS_PROGRESSION) {
        return ("<PURPLE>");
    }
    if (locationClass == LOCATION_CLASS_USEFUL) {
        return ("<BLUE>");
    }
    if (locationClass == LOCATION_CLASS_FILLER) {
        return ("<AQUA>");
    }
    return ("");
}

bool ShouldDecorateLocation(vector location = cInvalidVector) {
    if (location == cInvalidVector) {
        return (false);
    }
    if (classificationLoaded == false) {
        return (true);
    }
    return (structGetInt(location, "classification") != LOCATION_CLASS_UNSCOUTED);
}

string CheckedSegment(vector location = cInvalidVector, string name = "") {
    string text = name;
    if (structGetBool(location, "scenarioComplete")
     || structGetBool(location, "serverComplete")) {
        if (text == "") {
            text = "Checked";
        }
        return (checkedMark() + "<GREEN>" + text + "<DEFAULT>");
    }
    if (text == "") {
        text = "Unchecked";
    }
    return (uncheckedMark()
          + classificationTag(structGetInt(location, "classification"))
          + text + "<DEFAULT>");
}

string effectSegment(bool unlocked = false, bool isActive = false) {
    if (isActive) {
        return ("<GREEN>Active<DEFAULT>");
    }
    if (unlocked) {
        return ("<YELLOW>Must Research<DEFAULT>");
    }
    return ("<RED>Awaiting Item<DEFAULT>");
}

string CheckedStatusText(vector location = cInvalidVector, int tooltipId = -1) {
    return (CheckedSegment(location) + "\n" + xsGetString(tooltipId));
}

string TechTooltipText(int tooltipId = -1) {
    return (strReplace(xsGetString(tooltipId), " (<cost>)\n", "\n(<cost>)\n", 1));
}

void RefreshDescriptions() {
    int locations = structGetInt(locationList, "locations");
    for (i = 0; < newLocationAddress) {
        RefreshLocationDescription(xsArrayGetVector(locations, i));
    }
}

void LoadClassification() {
    bool opened = xsOpenFile("classification");
    if (opened == false) {
        return;
    }
    int entries = xsGetFileSize() / CLASSIFICATION_ENTRY_BYTES;
    for (i = 0; < entries) {
        int locationId = xsReadInt();
        int locationClass = xsReadInt();
        vector location = FindLocationById(locationId);
        if (location == cInvalidVector) {
            continue;
        }
        structSetInt(location, "classification", locationClass);
    }
    xsCloseFile();
    classificationLoaded = true;
}
