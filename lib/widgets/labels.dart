import 'package:flutter/material.dart';

import '../data/app_database.dart';
import '../domain/chores/templates.dart';
import '../domain/laundry/laundry.dart';
import '../l10n/l10n.dart';

/// Anzeigenamen und Symbole für eingebaute Einträge.
extension DisplayNames on AppLocalizations {
  String areaName(Area a) => a.name ?? builtinAreaName(BuiltinArea.fromId(a.id));

  String builtinAreaName(BuiltinArea? a) => switch (a) {
    BuiltinArea.general || null => areaGeneral,
    BuiltinArea.kitchen => areaKitchen,
    BuiltinArea.bath => areaBath,
    BuiltinArea.living => areaLiving,
    BuiltinArea.bedroom => areaBedroom,
    BuiltinArea.laundry => areaLaundry,
    BuiltinArea.outside => areaOutside,
  };

  String choreTemplateName(String key) => switch (key) {
    'vacuum' => tplVacuum,
    'mop' => tplMop,
    'dust' => tplDust,
    'trash' => tplTrash,
    'dishwasher' => tplDishwasher,
    'fridge' => tplFridge,
    'stove' => tplStove,
    'bathroom' => tplBathroom,
    'towels' => tplTowels,
    'drain' => tplDrain,
    'bedding' => tplBedding,
    'laundry' => tplLaundry,
    'ironing' => tplIroning,
    'laundryFold' => tplLaundryFold,
    'plants' => tplPlants,
    'glass' => tplGlass,
    'windows' => tplWindows,
    _ => key,
  };

  String laundryProgramName(LaundryProgram p) =>
      p.name.isNotEmpty
      ? p.name
      : builtinProgramName(BuiltinLaundryProgram.fromId(p.id));

  String builtinProgramName(BuiltinLaundryProgram? p) => switch (p) {
    BuiltinLaundryProgram.quick => progQuick,
    BuiltinLaundryProgram.colors => progColors,
    BuiltinLaundryProgram.whites => progWhites,
    BuiltinLaundryProgram.delicate => progDelicate,
    BuiltinLaundryProgram.towels => progTowels,
    BuiltinLaundryProgram.dryer => progDryer,
    null => progCustom,
  };

  String laundryStatusText(LaundryStatus s, int minutesLeft) => switch (s) {
    LaundryStatus.washing => laundryWashing(minutesLeft),
    LaundryStatus.readyToHang => laundryReadyToHang,
    LaundryStatus.drying => laundryDrying,
    LaundryStatus.readyToPutAway => laundryReadyToPutAway,
    LaundryStatus.done => laundryDone,
  };
}

abstract final class AppIcons {
  static IconData area(String id) => switch (BuiltinArea.fromId(id)) {
    BuiltinArea.general || null => Icons.home_outlined,
    BuiltinArea.kitchen => Icons.kitchen_outlined,
    BuiltinArea.bath => Icons.bathtub_outlined,
    BuiltinArea.living => Icons.weekend_outlined,
    BuiltinArea.bedroom => Icons.bed_outlined,
    BuiltinArea.laundry => Icons.local_laundry_service_outlined,
    BuiltinArea.outside => Icons.yard_outlined,
  };
}
