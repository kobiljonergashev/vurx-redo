import 'dart:math';

enum AppLanguage { uz, ru, en }

enum RiskTier { low, intermediate, high }

enum VurGrade { g1, g2, g3, g4, g5 }

class VurxRedoInput {
  final int ageMonths;
  final bool isFemale;
  final bool priorOpsGe2;
  final bool hydrodistentionH2H3;
  final bool orificeLateralization;
  final VurGrade vurGrade;
  final bool hasBbd;
  final bool hasDmsaScarring;

  const VurxRedoInput({
    required this.ageMonths,
    required this.isFemale,
    required this.priorOpsGe2,
    required this.hydrodistentionH2H3,
    required this.orificeLateralization,
    this.vurGrade = VurGrade.g3,
    required this.hasBbd,
    required this.hasDmsaScarring,
  });

  bool get isLowGrade => vurGrade == VurGrade.g1 || vurGrade == VurGrade.g2;
  bool get isHighGrade => vurGrade == VurGrade.g4 || vurGrade == VurGrade.g5;

  VurxRedoInput copyWith({
    int? ageMonths,
    bool? isFemale,
    bool? priorOpsGe2,
    bool? hydrodistentionH2H3,
    bool? orificeLateralization,
    VurGrade? vurGrade,
    bool? hasBbd,
    bool? hasDmsaScarring,
  }) {
    return VurxRedoInput(
      ageMonths: ageMonths ?? this.ageMonths,
      isFemale: isFemale ?? this.isFemale,
      priorOpsGe2: priorOpsGe2 ?? this.priorOpsGe2,
      hydrodistentionH2H3: hydrodistentionH2H3 ?? this.hydrodistentionH2H3,
      orificeLateralization:
          orificeLateralization ?? this.orificeLateralization,
      vurGrade: vurGrade ?? this.vurGrade,
      hasBbd: hasBbd ?? this.hasBbd,
      hasDmsaScarring: hasDmsaScarring ?? this.hasDmsaScarring,
    );
  }
}

class VurxRedoResult {
  final int agePts;
  final int sexPts;
  final int opsPts;
  final int hydroPts;
  final int latPts;
  final int totalScore; // 0..9
  final double probabilityPercent;
  final RiskTier tier;
  final String observedPatientRate;
  final String observedSnbRate;

  const VurxRedoResult({
    required this.agePts,
    required this.sexPts,
    required this.opsPts,
    required this.hydroPts,
    required this.latPts,
    required this.totalScore,
    required this.probabilityPercent,
    required this.tier,
    required this.observedPatientRate,
    required this.observedSnbRate,
  });
}

class VurxRedoCalculator {
  // Calibrated Multivariable Binary Logistic Regression (n = 197, NCMC Tashkent)
  static const double beta0 = -5.5074;
  static const double betaHydro = 1.411; // OR = 4.10, p = 0.001
  static const double betaLateral = 1.065; // OR = 2.90, p = 0.004
  static const double betaPriorOps = 1.026; // OR = 2.79, p = 0.020
  static const double betaFemale = 0.718; // OR = 2.05, p = 0.048
  static const double betaAgePerMonth = 0.011; // OR = 1.011/mo, p = 0.028

  static VurxRedoResult evaluate(VurxRedoInput input) {
    final int ageClamped = input.ageMonths.clamp(6, 204);
    final int pAge = ageClamped > 60 ? 1 : 0;
    final int pSex = input.isFemale ? 1 : 0;
    final int pOps = input.priorOpsGe2 ? 2 : 0;
    final int pHydro = input.hydrodistentionH2H3 ? 3 : 0;
    final int pLat = input.orificeLateralization ? 2 : 0;
    final int total = pAge + pSex + pOps + pHydro + pLat;

    final double logit = beta0 +
        (input.hydrodistentionH2H3 ? betaHydro : 0.0) +
        (input.orificeLateralization ? betaLateral : 0.0) +
        (input.priorOpsGe2 ? betaPriorOps : 0.0) +
        (input.isFemale ? betaFemale : 0.0) +
        (betaAgePerMonth * ageClamped);

    final double prob = (1.0 / (1.0 + exp(-logit))) * 100.0;

    final RiskTier tier;
    final String obsPt;
    final String obsSnb;
    if (total >= 6) {
      tier = RiskTier.high;
      obsPt = '17.2%';
      obsSnb = '10.4%';
    } else if (total >= 3) {
      tier = RiskTier.intermediate;
      obsPt = '7.0%';
      obsSnb = '7.0%';
    } else {
      tier = RiskTier.low;
      obsPt = '3.0%';
      obsSnb = '1.3%';
    }

    return VurxRedoResult(
      agePts: pAge,
      sexPts: pSex,
      opsPts: pOps,
      hydroPts: pHydro,
      latPts: pLat,
      totalScore: total,
      probabilityPercent: prob,
      tier: tier,
      observedPatientRate: obsPt,
      observedSnbRate: obsSnb,
    );
  }

  static String gradeLabel(VurGrade g) {
    switch (g) {
      case VurGrade.g1:
        return 'I';
      case VurGrade.g2:
        return 'II';
      case VurGrade.g3:
        return 'III';
      case VurGrade.g4:
        return 'IV';
      case VurGrade.g5:
        return 'V';
    }
  }
}
