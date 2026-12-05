import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../l10n/app_strings.dart';
import '../models/vurx_redo_model.dart';
import '../widgets/arc_gauge.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  static const Color navy = Color(0xFF142B4D);
  static const Color navySoft = Color(0xFFEBF1F8);
  static const Color bg = Color(0xFFF4F7FA);
  static const Color borderCol = Color(0xFFE2E8F0);
  static const Color textCol = Color(0xFF0F172A);
  static const Color mutedCol = Color(0xFF64748B);

  static const Color green = Color(0xFF1E7E34);
  static const Color greenBg = Color(0xFFECFDF5);
  static const Color greenBorder = Color(0xFF86EFAC);

  static const Color amber = Color(0xFFEA6A00);
  static const Color amberBg = Color(0xFFFFF7ED);
  static const Color amberBorder = Color(0xFFFDBA74);

  static const Color red = Color(0xFFC62828);
  static const Color redBg = Color(0xFFFEF2F2);
  static const Color redBorder = Color(0xFFFCA5A5);

  static const Color purple = Color(0xFF5B21B6);
  static const Color purpleBg = Color(0xFFF5F3FF);
  static const Color purpleBorder = Color(0xFFC4B5FD);

  AppLanguage _lang = AppLanguage.uz;
  VurxRedoInput _input = const VurxRedoInput(
    ageMonths: 36,
    isFemale: false,
    priorOpsGe2: false,
    hydrodistentionH2H3: false,
    orificeLateralization: false,
    vurGrade: VurGrade.g3,
    hasBbd: false,
    hasDmsaScarring: false,
  );

  void _reset() {
    setState(() {
      _input = const VurxRedoInput(
        ageMonths: 36,
        isFemale: false,
        priorOpsGe2: false,
        hydrodistentionH2H3: false,
        orificeLateralization: false,
        vurGrade: VurGrade.g3,
        hasBbd: false,
        hasDmsaScarring: false,
      );
    });
  }

  Color _tierColor(RiskTier t) {
    switch (t) {
      case RiskTier.low:
        return green;
      case RiskTier.intermediate:
        return amber;
      case RiskTier.high:
        return red;
    }
  }

  Color _tierBg(RiskTier t) {
    switch (t) {
      case RiskTier.low:
        return greenBg;
      case RiskTier.intermediate:
        return amberBg;
      case RiskTier.high:
        return redBg;
    }
  }

  Color _tierBorder(RiskTier t) {
    switch (t) {
      case RiskTier.low:
        return greenBorder;
      case RiskTier.intermediate:
        return amberBorder;
      case RiskTier.high:
        return redBorder;
    }
  }

  void _showTipDialog(AppStrings s, String title, String key) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: Row(
          children: [
            const Icon(Icons.info_outline_rounded, color: navy, size: 20),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: navy,
                ),
              ),
            ),
          ],
        ),
        content: Text(
          s.tipText(key),
          style: const TextStyle(fontSize: 13.5, height: 1.5, color: textCol),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(s.closeBtn, style: const TextStyle(color: navy)),
          ),
        ],
      ),
    );
  }

  void _showGlossaryDialog(AppStrings s) {
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        clipBehavior: Clip.antiAlias,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 540, maxHeight: 580),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                color: navy,
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        s.abbrTitle,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(ctx).pop(),
                      icon: const Icon(Icons.close, color: Colors.white),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ],
                ),
              ),
              Flexible(
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  shrinkWrap: true,
                  itemCount: s.glossary.length,
                  separatorBuilder: (_, __) =>
                      const Divider(height: 16, color: borderCol),
                  itemBuilder: (_, idx) {
                    final item = s.glossary[idx];
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 96,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 4),
                          decoration: BoxDecoration(
                            color: navySoft,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            item.code,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                              color: navy,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            item.desc,
                            style: const TextStyle(
                              fontSize: 13,
                              height: 1.45,
                              color: textCol,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings(_lang);
    final res = VurxRedoCalculator.evaluate(_input);
    final isWide = MediaQuery.of(context).size.width >= 880;

    return Scaffold(
      backgroundColor: bg,
      body: Column(
        children: [
          _buildHeader(s),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(14, 18, 14, 24),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1140),
                  child: Column(
                    children: [
                      if (isWide)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(flex: 105, child: _buildInputs(s, res)),
                            const SizedBox(width: 20),
                            Expanded(flex: 100, child: _buildResults(s, res)),
                          ],
                        )
                      else ...[
                        _buildInputs(s, res),
                        const SizedBox(height: 6),
                        _buildResults(s, res),
                      ],
                      const SizedBox(height: 18),
                      Text(
                        s.footer,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 11.5,
                          color: mutedCol,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(AppStrings s) {
    return Container(
      color: navy,
      child: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1140),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 12,
                runSpacing: 10,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(11),
                          border:
                              Border.all(color: Colors.white.withOpacity(0.22)),
                        ),
                        child: const Icon(Icons.medical_services_outlined,
                            color: Colors.white, size: 22),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                s.appTitle,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 19,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.16),
                                  borderRadius: BorderRadius.circular(999),
                                  border: Border.all(
                                      color: Colors.white.withOpacity(0.25)),
                                ),
                                child: const Text(
                                  '0–9 SCALE',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text(
                            s.subtitle,
                            style: const TextStyle(
                              color: Color(0xFFCBD5E1),
                              fontSize: 11.8,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                          border:
                              Border.all(color: Colors.white.withOpacity(0.2)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: AppLanguage.values.map((l) {
                            final active = _lang == l;
                            return InkWell(
                              borderRadius: BorderRadius.circular(7),
                              onTap: () => setState(() => _lang = l),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 5),
                                decoration: BoxDecoration(
                                  color: active
                                      ? Colors.white
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(7),
                                ),
                                child: Text(
                                  l.name.toUpperCase(),
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: active
                                        ? navy
                                        : const Color(0xFFCBD5E1),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                      _headerActionBtn(
                        icon: Icons.info_outline_rounded,
                        label: s.abbrBtn,
                        onTap: () => _showGlossaryDialog(s),
                      ),
                      _headerActionBtn(
                        icon: Icons.refresh_rounded,
                        label: s.resetBtn,
                        onTap: _reset,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _headerActionBtn({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.white.withOpacity(0.25)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: 15),
            const SizedBox(width: 5),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12.2,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputs(AppStrings s, VurxRedoResult res) {
    final yrs = s.fmtNum((_input.ageMonths / 12.0).toStringAsFixed(1));
    return Column(
      children: [
        // Card 1: Outpatient
        _stepCard(
          stepNum: '1',
          title: s.step1,
          rightPill: s.max4,
          children: [
            _fieldHeader(s.ageLbl, res.agePts, s.ptUnit),
            Row(
              children: [
                Expanded(
                  child: SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      activeTrackColor: navy,
                      thumbColor: navy,
                      inactiveTrackColor: borderCol,
                    ),
                    child: Slider(
                      value: _input.ageMonths.toDouble(),
                      min: 6,
                      max: 204,
                      divisions: 198,
                      onChanged: (v) => setState(
                          () => _input = _input.copyWith(ageMonths: v.round())),
                    ),
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    border: Border.all(color: borderCol),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '${_input.ageMonths} ${s.mo}',
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: navy,
                    ),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('≈ $yrs ${s.yr}',
                    style: const TextStyle(fontSize: 11.5, color: mutedCol)),
                Text(s.ageRule,
                    style: const TextStyle(fontSize: 11.5, color: mutedCol)),
              ],
            ),
            const SizedBox(height: 16),
            _fieldHeader(s.sexLbl, res.sexPts, s.ptUnit),
            const SizedBox(height: 6),
            _twoOptionSeg(
              leftLabel: '${s.male} (0)',
              rightLabel: '${s.female} (+1)',
              isRightSelected: _input.isFemale,
              rightAccent: red,
              onSelect: (v) =>
                  setState(() => _input = _input.copyWith(isFemale: v)),
            ),
            const SizedBox(height: 16),
            _fieldHeader(s.opsLbl, res.opsPts, s.ptUnit),
            const SizedBox(height: 6),
            _twoOptionSeg(
              leftLabel: '${s.ops0} (0)',
              rightLabel: '${s.ops2} (+2)',
              isRightSelected: _input.priorOpsGe2,
              rightAccent: red,
              onSelect: (v) =>
                  setState(() => _input = _input.copyWith(priorOpsGe2: v)),
            ),
          ],
        ),
        const SizedBox(height: 14),
        // Card 2: Cystoscopy
        _stepCard(
          stepNum: '2',
          title: s.step2,
          rightPill: s.max5,
          children: [
            _fieldHeader(
              s.hydroLbl,
              res.hydroPts,
              s.ptUnit,
              helpKey: 'hydro',
              strings: s,
            ),
            const SizedBox(height: 6),
            _twoOptionSeg(
              leftLabel: 'H0–H1 (0)',
              rightLabel: 'H2–H3 (+3)',
              isRightSelected: _input.hydrodistentionH2H3,
              rightAccent: red,
              onSelect: (v) => setState(
                  () => _input = _input.copyWith(hydrodistentionH2H3: v)),
            ),
            const SizedBox(height: 16),
            _fieldHeader(s.latLbl, res.latPts, s.ptUnit),
            const SizedBox(height: 6),
            _twoOptionSeg(
              leftLabel: '${s.ortho} (0)',
              rightLabel: '${s.later} (+2)',
              isRightSelected: _input.orificeLateralization,
              rightAccent: red,
              onSelect: (v) => setState(
                  () => _input = _input.copyWith(orificeLateralization: v)),
            ),
          ],
        ),
        const SizedBox(height: 14),
        // Card 3: Additional Modifiers
        _stepCard(
          stepNum: '3',
          title: s.step3,
          rightPill: s.modPill,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(s.gradeLbl,
                    style: const TextStyle(
                        fontSize: 13.8,
                        fontWeight: FontWeight.w600,
                        color: textCol)),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    s.gradeNote,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: mutedCol,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                border: Border.all(color: borderCol),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: VurGrade.values.map((g) {
                  final sel = _input.vurGrade == g;
                  final isHi = g == VurGrade.g4 || g == VurGrade.g5;
                  final accent = isHi ? red : navy;
                  return Expanded(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(9),
                      onTap: () =>
                          setState(() => _input = _input.copyWith(vurGrade: g)),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 9),
                        decoration: BoxDecoration(
                          color: sel
                              ? (isHi ? const Color(0xFFFFFBFB) : Colors.white)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(9),
                          border: Border.all(
                            color: sel ? accent : Colors.transparent,
                            width: 1.5,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          VurxRedoCalculator.gradeLabel(g),
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: sel ? accent : mutedCol,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 16),
            _labelWithHelp(s.bbdLbl, () => _showTipDialog(s, s.bbdLbl, 'bbd')),
            const SizedBox(height: 6),
            _twoOptionSeg(
              leftLabel: s.no,
              rightLabel: s.yes,
              isRightSelected: _input.hasBbd,
              rightAccent: amber,
              onSelect: (v) =>
                  setState(() => _input = _input.copyWith(hasBbd: v)),
            ),
            const SizedBox(height: 16),
            _labelWithHelp(
                s.dmsaLbl, () => _showTipDialog(s, s.dmsaLbl, 'dmsa')),
            const SizedBox(height: 6),
            _twoOptionSeg(
              leftLabel: s.dmsa0,
              rightLabel: s.dmsa1,
              isRightSelected: _input.hasDmsaScarring,
              rightAccent: red,
              onSelect: (v) =>
                  setState(() => _input = _input.copyWith(hasDmsaScarring: v)),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildResults(AppStrings s, VurxRedoResult res) {
    final tColor = _tierColor(res.tier);
    final tBg = _tierBg(res.tier);
    final tBorder = _tierBorder(res.tier);

    final Color zoneBorder = res.totalScore >= 7
        ? red
        : (res.totalScore >= 5 ? amber : green);

    final double lowPct =
        res.totalScore == 0 ? 0.12 : (res.totalScore / 2.0).clamp(0.0, 1.0);
    final double midPct = res.totalScore <= 2
        ? 0.0
        : ((res.totalScore - 2) / 3.0).clamp(0.0, 1.0);
    final double highPct = res.totalScore <= 5
        ? 0.0
        : ((res.totalScore - 5) / 4.0).clamp(0.0, 1.0);

    final Color recAccent = _input.isHighGrade ? red : tColor;

    return Column(
      children: [
        // Main Result Card with top colored bar
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: borderCol),
            boxShadow: [
              BoxShadow(
                color: textCol.withOpacity(0.05),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              Container(height: 5, color: tColor),
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 20, 18, 18),
                child: Column(
                  children: [
                    // Gauge + Tier Pill + Zone Note
                    LayoutBuilder(
                      builder: (ctx, c) {
                        final stacked = c.maxWidth < 360;
                        final gauge = ArcGauge(
                          score: res.totalScore,
                          color: tColor,
                          label: s.scoreLbl,
                        );
                        final info = Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 5),
                              decoration: BoxDecoration(
                                color: tBg,
                                borderRadius: BorderRadius.circular(999),
                                border: Border.all(color: tBorder),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: 8,
                                    height: 8,
                                    decoration: BoxDecoration(
                                      color: tColor,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 7),
                                  Flexible(
                                    child: Text(
                                      s.tierTitle(res.tier),
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w800,
                                        color: tColor,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 10),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 11, vertical: 9),
                              decoration: BoxDecoration(
                                color: bg,
                                borderRadius: BorderRadius.circular(8),
                                border: Border(
                                  left: BorderSide(color: zoneBorder, width: 3.5),
                                ),
                              ),
                              child: Text(
                                s.zoneNote(res.totalScore),
                                style: const TextStyle(
                                  fontSize: 12.2,
                                  fontWeight: FontWeight.w600,
                                  color: textCol,
                                  height: 1.38,
                                ),
                              ),
                            ),
                          ],
                        );
                        if (stacked) {
                          return Column(
                            children: [
                              gauge,
                              const SizedBox(height: 12),
                              info,
                            ],
                          );
                        }
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            gauge,
                            const SizedBox(width: 18),
                            Expanded(child: info),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 18),
                    // 3-Segment Progress Bar
                    Row(
                      children: [
                        Expanded(child: _segTrack(lowPct, green)),
                        const SizedBox(width: 6),
                        Expanded(child: _segTrack(midPct, amber)),
                        const SizedBox(width: 6),
                        Expanded(child: _segTrack(highPct, red)),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Expanded(
                            child: Text(s.lblLow,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w600,
                                    color: mutedCol))),
                        Expanded(
                            child: Text(s.lblMid,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w600,
                                    color: mutedCol))),
                        Expanded(
                            child: Text(s.lblHigh,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w600,
                                    color: mutedCol))),
                      ],
                    ),
                    const SizedBox(height: 18),
                    // 2 Stat Boxes
                    Row(
                      children: [
                        Expanded(
                          child: _statBox(
                            label: s.probLbl,
                            value: s.fmtNum(
                                '${res.probabilityPercent.toStringAsFixed(1)}%'),
                            sub: s.probSub,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _statBox(
                            label: s.obsLbl,
                            value: s.fmtNum(res.observedPatientRate),
                            sub: '${s.snbPrefix}${s.fmtNum(res.observedSnbRate)}',
                            onHelp: () => _showTipDialog(s, s.obsLbl, 'obs'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        // Separate Clinical Recommendation Card
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: borderCol),
            boxShadow: [
              BoxShadow(
                color: textCol.withOpacity(0.04),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(width: 5, color: recAccent),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.recTitle(_input, res),
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: recAccent,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          s.recBody(_input, res),
                          style: const TextStyle(
                            fontSize: 13.5,
                            color: textCol,
                            height: 1.52,
                          ),
                        ),
                        if (_input.hasBbd) ...[
                          const SizedBox(height: 10),
                          _alertBox(s.bbdAlert, amber, amberBg, amberBorder),
                        ],
                        if (_input.isHighGrade) ...[
                          const SizedBox(height: 10),
                          _alertBox(
                              s.gradeAlert, purple, purpleBg, purpleBorder),
                        ],
                        if (_input.hasDmsaScarring) ...[
                          const SizedBox(height: 10),
                          _alertBox(s.dmsaAlert, red, redBg, redBorder),
                        ],
                        const SizedBox(height: 14),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            style: FilledButton.styleFrom(
                              backgroundColor: navy,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            icon: const Icon(Icons.copy_rounded, size: 17),
                            label: Text(
                              s.copyBtn,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            onPressed: () {
                              final txt = s.buildProtocolText(_input, res);
                              Clipboard.setData(ClipboardData(text: txt));
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(s.copiedToast),
                                  behavior: SnackBarBehavior.floating,
                                  backgroundColor: navy,
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _stepCard({
    required String stepNum,
    required String title,
    required String rightPill,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderCol),
        boxShadow: [
          BoxShadow(
            color: textCol.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  color: navySoft,
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: Text(
                  stepNum,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 13,
                    color: navy,
                  ),
                ),
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: navy,
                  ),
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  border: Border.all(color: borderCol),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  rightPill,
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: mutedCol,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }

  Widget _fieldHeader(
    String label,
    int pts,
    String unit, {
    String? helpKey,
    AppStrings? strings,
  }) {
    final active = pts > 0;
    return Row(
      children: [
        Expanded(
          child: helpKey != null && strings != null
              ? _labelWithHelp(
                  label, () => _showTipDialog(strings, label, helpKey))
              : Text(
                  label,
                  style: const TextStyle(
                    fontSize: 13.8,
                    fontWeight: FontWeight.w600,
                    color: textCol,
                  ),
                ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 2),
          decoration: BoxDecoration(
            color: active ? redBg : const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(999),
            border: active ? Border.all(color: redBorder) : null,
          ),
          child: Text(
            active ? '+$pts $unit' : '0 $unit',
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: active ? red : mutedCol,
            ),
          ),
        ),
      ],
    );
  }

  Widget _labelWithHelp(String label, VoidCallback onTap) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 13.8,
              fontWeight: FontWeight.w600,
              color: textCol,
            ),
          ),
        ),
        const SizedBox(width: 6),
        InkWell(
          borderRadius: BorderRadius.circular(999),
          onTap: onTap,
          child: Container(
            width: 19,
            height: 19,
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFCBD5E1)),
            ),
            alignment: Alignment.center,
            child: const Text(
              '?',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                color: navy,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _twoOptionSeg({
    required String leftLabel,
    required String rightLabel,
    required bool isRightSelected,
    required Color rightAccent,
    required ValueChanged<bool> onSelect,
  }) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        border: Border.all(color: borderCol),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: InkWell(
              borderRadius: BorderRadius.circular(9),
              onTap: () => onSelect(false),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 9, horizontal: 6),
                decoration: BoxDecoration(
                  color: !isRightSelected ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(9),
                  border: Border.all(
                    color: !isRightSelected ? navy : Colors.transparent,
                    width: 1.5,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  leftLabel,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: !isRightSelected ? navy : mutedCol,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: InkWell(
              borderRadius: BorderRadius.circular(9),
              onTap: () => onSelect(true),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 9, horizontal: 6),
                decoration: BoxDecoration(
                  color: isRightSelected
                      ? rightAccent.withOpacity(0.05)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(9),
                  border: Border.all(
                    color: isRightSelected ? rightAccent : Colors.transparent,
                    width: 1.5,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  rightLabel,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: isRightSelected ? rightAccent : mutedCol,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _segTrack(double fraction, Color color) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(999),
      child: Container(
        height: 8,
        color: const Color(0xFFE6ECF2),
        alignment: Alignment.centerLeft,
        child: FractionallySizedBox(
          widthFactor: fraction,
          child: Container(
            height: 8,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(999),
            ),
          ),
        ),
      ),
    );
  }

  Widget _statBox({
    required String label,
    required String value,
    required String sub,
    VoidCallback? onHelp,
  }) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        border: Border.all(color: borderCol),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 11.8,
                    fontWeight: FontWeight.w600,
                    color: mutedCol,
                  ),
                ),
              ),
              if (onHelp != null)
                InkWell(
                  borderRadius: BorderRadius.circular(999),
                  onTap: onHelp,
                  child: Container(
                    width: 18,
                    height: 18,
                    decoration: const BoxDecoration(
                      color: Color(0xFFE2E8F0),
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      '?',
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                        color: navy,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: navy,
              height: 1.15,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            sub,
            style: const TextStyle(fontSize: 11.5, color: mutedCol),
          ),
        ],
      ),
    );
  }

  Widget _alertBox(String text, Color fg, Color bgCol, Color bdCol) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: bgCol,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: bdCol),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12.3,
          fontWeight: FontWeight.w600,
          color: fg,
          height: 1.4,
        ),
      ),
    );
  }
}
