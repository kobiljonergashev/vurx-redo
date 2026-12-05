import '../models/vurx_redo_model.dart';

class GlossaryItem {
  final String code;
  final String desc;
  const GlossaryItem(this.code, this.desc);
}

class AppStrings {
  final AppLanguage lang;
  const AppStrings(this.lang);

  String _t(String uz, String ru, String en) {
    switch (lang) {
      case AppLanguage.uz:
        return uz;
      case AppLanguage.ru:
        return ru;
      case AppLanguage.en:
        return en;
    }
  }

  String fmtNum(String val) =>
      lang == AppLanguage.en ? val : val.replaceAll('.', ',');

  String get appTitle => 'VURx-Redo';
  String get subtitle => _t(
        'Bolalar milliy tibbiyot markazi | PhD tadqiqot modeli asosida',
        'Национальный детский медицинский центр | На основе PhD модели',
        'National Children\'s Medical Center | PhD Clinical Prediction Model',
      );
  String get abbrBtn => _t('Qisqartmalar', 'Сокращения', 'Abbreviations');
  String get abbrTitle => _t(
        'Qisqartmalar va atamalar izohi',
        'Словарь сокращений и терминов',
        'Glossary of Abbreviations & Terms',
      );
  String get closeBtn => _t('Yopish', 'Закрыть', 'Close');
  String get resetBtn => _t('Tozalash', 'Сбросить', 'Reset');

  String get step1 => _t('Poliklinika bosqichi', 'Поликлинический этап', 'Outpatient Assessment');
  String get max4 => _t('Maks. 4 ball', 'Макс. 4 балла', 'Max 4 pts');
  String get step2 => _t('Sistoskopiya bosqichi', 'Цистоскопический этап', 'Cystoscopy Assessment');
  String get max5 => _t('Maks. 5 ball', 'Макс. 5 баллов', 'Max 5 pts');
  String get step3 => _t('Qo‘shimcha klinik ko‘rsatkichlar', 'Дополнительные клинические параметры', 'Additional Clinical Modifiers');
  String get modPill => _t('Taktik omillar', 'Тактические факторы', 'Tactical Factors');

  String get ageLbl => _t('Bemor yoshi (oylarda)', 'Возраст пациента (в месяцах)', 'Patient Age (months)');
  String get mo => _t('oy', 'мес', 'mos');
  String get yr => _t('yil', 'лет', 'yrs');
  String get ageRule => _t('> 60 oy (+1 ball)', '> 60 мес (+1 балл)', '> 60 mos (+1 pt)');

  String get sexLbl => _t('Bemor jinsi', 'Пол пациента', 'Patient Sex');
  String get male => _t('O‘g‘il bola', 'Мальчик', 'Male');
  String get female => _t('Qiz bola', 'Девочка', 'Female');

  String get opsLbl => _t('Avvalgi antireflyuks operatsiyalari', 'Предшествующие антирефлюксные операции', 'Prior Antireflux Surgeries');
  String get ops0 => _t('0–1 marta', '0–1 раз', '0–1 prior');
  String get ops2 => _t('≥ 2 marta', '≥ 2 раз', '≥ 2 prior');

  String get hydroLbl => _t('Siydik nayi og‘izchasi gidrodistensiyasi', 'Гидродистензия устья мочеточника', 'Ureteral Orifice Hydrodistention');
  String get latLbl => _t('Siydik nayi og‘izchasi lateralizatsiyasi', 'Латерализация устья мочеточника', 'Ureteral Orifice Lateralization');
  String get ortho => _t('Ortotopik', 'Ортотопическое', 'Orthotopic');
  String get later => _t('Laterallashgan', 'Латерализованное', 'Lateralized');

  String get gradeLbl => _t('QSR darajasi (MSUG)', 'Степень ПМР (МЦУГ)', 'VUR Grade (VCUG)');
  String get gradeNote => _t('Taktik omil • Ballga kirmaydi', 'Тактический фактор • Без баллов', 'Tactical modifier • Non-scored');

  String get bbdLbl => _t('Qovuq-ichak disfunksiyasi (QID / Qabziyat)', 'Дисфункция мочевого пузыря и кишечника (ДМПК)', 'Bladder & Bowel Dysfunction (BBD)');
  String get no => _t('Yo‘q', 'Нет', 'Absent');
  String get yes => _t('Mavjud', 'Есть', 'Present');

  String get dmsaLbl => _t('99mTc-DMSA buyrak chandiqlanishi (≤ 40%)', 'Нефросклероз по 99mTc-DMSA (≤ 40%)', '99mTc-DMSA Renal Scarring (≤ 40%)');
  String get dmsa0 => _t('> 40% (Normal)', '> 40% (Норма)', '> 40% (Normal)');
  String get dmsa1 => _t('≤ 40% (Chandiq)', '≤ 40% (Рубцы)', '≤ 40% (Scarring)');

  String get ptUnit => _t('ball', 'балл', 'pt');
  String get scoreLbl => _t('Xavf balli', 'Балл риска', 'Risk Score');
  String get lblLow => _t('Past (0–2)', 'Низкий (0–2)', 'Low (0–2)');
  String get lblMid => _t('O‘rta (3–5)', 'Средний (3–5)', 'Intermediate (3–5)');
  String get lblHigh => _t('Yuqori (6–9)', 'Высокий (6–9)', 'High (6–9)');

  String get probLbl => _t('Logit-model ehtimolligi (P)', 'Логит-вероятность (P)', 'Logit Model Probability (P)');
  String get probSub => _t('Binar logistik regressiya', 'Бинарная логистическая регрессия', 'Binary logistic regression');
  String get obsLbl => _t('Kogortadagi samarasizlik', 'Неэффективность в когорте', 'Observed Cohort Failure');
  String get snbPrefix => _t('SNB darajasida: ', 'На уровне МЕ: ', 'Renal unit level: ');

  String get copyBtn => _t('Protokol matnini nusxalash', 'Копировать для протокола', 'Copy Protocol Summary');
  String get copiedToast => _t('Protokol matni buferga nusxalandi!', 'Текст протокола скопирован в буфер обмена!', 'Protocol summary copied to clipboard!');
  String get footer => _t(
        'Bolalar milliy tibbiyot markazi (Toshkent) tadqiqoti asosida: n = 197 bemor (290 SNB), AUC = 0,701–0,731, Hosmer–Lemeshow p = 0,175–0,361.',
        'На основе исследования НДМЦ (Ташкент): n = 197 пациентов (290 МЕ), AUC = 0,701–0,731, Хосмер–Лемешоу p = 0,175–0,361.',
        'Based on NCMC (Tashkent) cohort: n = 197 patients (290 RUs), AUC = 0.701–0.731, Hosmer–Lemeshow p = 0.175–0.361.',
      );

  String tierTitle(RiskTier tier) {
    switch (tier) {
      case RiskTier.low:
        return _t('PAST XAVF (0–2 BALL)', 'НИЗКИЙ РИСК (0–2 БАЛЛА)', 'LOW RISK (0–2 PTS)');
      case RiskTier.intermediate:
        return _t('O‘RTA XAVF (3–5 BALL)', 'СРЕДНИЙ РИСК (3–5 БАЛЛОВ)', 'INTERMEDIATE RISK (3–5 PTS)');
      case RiskTier.high:
        return _t('YUQORI XAVF (6–9 BALL)', 'ВЫСОКИЙ РИСК (6–9 БАЛЛОВ)', 'HIGH RISK (6–9 PTS)');
    }
  }

  String zoneNote(int totalScore) {
    if (totalScore >= 7) {
      return _t(
        'Radikal qaror chegarasi (≥7 ball): O‘ziga xoslik 87,1%, Aniqlik 83,8%',
        'Порог радикального решения (≥7 баллов): Специфичность 87,1%, Точность 83,8%',
        'Definitive surgery cut-off (≥7 pts): Specificity 87.1%, Accuracy 83.8%',
      );
    } else if (totalScore >= 5) {
      return _t(
        'SNB skrining chegarasidan oshgan (≥5 ball): Sezgirlik 66,7%, O‘z.x 62,5%',
        'Превышен порог скрининга МЕ (≥5 баллов): Чувствительность 66,7%, Спец. 62,5%',
        'Exceeds RU screening cut-off (≥5 pts): Sensitivity 66.7%, Specificity 62.5%',
      );
    }
    return _t(
      'Past xavf zonasi: Salbiy prognostik qiymat NPV 94,0–96,6%',
      'Зона низкого риска: Отрицательная прогностическая ценность NPV 94,0–96,6%',
      'Low-risk zone: Negative predictive value NPV 94.0–96.6%',
    );
  }

  String recTitle(VurxRedoInput input, VurxRedoResult res) {
    if (input.isHighGrade) {
      return _t(
        'Klinik tavsiya: Radikal ochiq siydik nayi reimplantatsiyasi (IV–V daraja)',
        'Клиническая рекомендация: Открытая реимплантация мочеточника (IV–V ст.)',
        'Clinical Recommendation: Definitive Open Ureteral Reimplantation (Grade IV–V)',
      );
    }
    if (res.tier == RiskTier.low && input.isLowGrade) {
      return _t(
        'Klinik tavsiya: Faol konservativ kuzatuv yoki 1 martalik EK',
        'Клиническая рекомендация: Активное наблюдение или 1-кратная ЭК',
        'Clinical Recommendation: Active Surveillance or Single-Session EC',
      );
    }
    if (res.tier == RiskTier.intermediate) {
      return input.hasBbd
          ? _t(
              'Klinik tavsiya: QID korreksiyasi va individual tanlov',
              'Клиническая рекомендация: Коррекция ДМПК и индивидуальный выбор',
              'Clinical Recommendation: BBD Therapy & Individualized Choice',
            )
          : _t(
              'Klinik tavsiya: Individual xirurgik tanlov',
              'Клиническая рекомендация: Индивидуальный хирургический выбор',
              'Clinical Recommendation: Individualized Surgical Choice',
            );
    }
    if (res.tier == RiskTier.high) {
      return _t(
        'Klinik tavsiya: Radikal ochiq siydik nayi reimplantatsiyasi',
        'Клиническая рекомендация: Открытая реимплантация мочеточника',
        'Clinical Recommendation: Definitive Open Ureteral Reimplantation',
      );
    }
    return _t(
      'Klinik tavsiya: Endoskopik korreksiya yoki kuzatuv',
      'Клиническая рекомендация: Эндокоррекция или наблюдение',
      'Clinical Recommendation: Endoscopic Correction or Surveillance',
    );
  }

  String recBody(VurxRedoInput input, VurxRedoResult res) {
    if (input.isHighGrade) {
      return _t(
        'Yuqori darajali (IV–V) QSRda takroriy endoskopik korreksiya tavsiya etilmaydi (samarasizlik yuqori, V darajada 0%). Nefroskleroz progressiyalanishining oldini olish maqsadida radikal ochiq siydik nayi reimplantatsiyasi (Kohen / Politano-Leadbetter; samaradorlik 94,9%) mutlaq tanlov usuli hisoblanadi.',
        'При ПМР высокой степени (IV–V) эндоскопическая коррекция не рекомендуется ввиду крайне низкой эффективности (при V степени — 0%). Для профилактики нефросклероза методом выбора является радикальная открытая реимплантация мочеточника (Коэн / Политано-Ледбеттер; эффективность 94,9%).',
        'In high-grade VUR (Grades IV–V), repeat endoscopic correction is not recommended due to high failure rates (0% success in Grade V). Definitive open ureteral reimplantation (Cohen / Politano-Leadbetter; 94.9% success) is the treatment of choice to prevent renal scarring.',
      );
    }
    if (res.tier == RiskTier.low && input.isLowGrade) {
      return _t(
        'I–II darajali QSR va past xavf (0–2 ball; NPV 94,0–96,6%) sharoitida febril SYI bo‘lmasa faol konservativ kuzatuv yoki 1 martalik modifikatsiyalangan EK (HIT / HIT+STING, ≥ 0,8 ml) tavsiya etiladi.',
        'При I–II степени ПМР и низком риске (0–2 балла; NPV 94,0–96,6%) при отсутствии фебрильных ИМП рекомендуется активное наблюдение или однократная модифицированная ЭК (HIT / HIT+STING, ≥ 0,8 мл).',
        'For Grades I–II VUR with low risk (0–2 pts; NPV 94.0–96.6%), active conservative surveillance (if free of febrile UTI) or a single-session modified EC (HIT / HIT+STING, ≥ 0.8 mL) is recommended.',
      );
    }
    if (res.tier == RiskTier.intermediate) {
      return input.hasBbd
          ? _t(
              'Jarrohlikdan avval 3–6 oy davomida qovuq-ichak disfunksiyasini (QID) maqsadli korreksiya qilish zarur. So‘ngra DMSA va sistoskopiya natijalariga ko‘ra kombinatsiyalashgan EK (HIT+STING, ≥ 0,8 ml) yoki ochiq SNR individual tanlanadi.',
              'Необходима 3–6-месячная таргетная коррекция ДМПК до операции. Затем по данным DMSA и цистоскопии индивидуально выбирается комбинированная ЭК (HIT+STING, ≥ 0,8 мл) или открытая РМ.',
              'Targeted bladder & bowel dysfunction (BBD) therapy for 3–6 months prior to surgery is essential. Thereafter, tailor between combined EC (HIT+STING, ≥ 0.8 mL) or open UR based on DMSA and cystoscopy.',
            )
          : _t(
              'O‘rta xavf toifasi (3–5 ball). DMSA va sistoskopiya natijalariga ko‘ra kombinatsiyalashgan EK (HIT+STING, ≥ 0,8 ml) yoki ochiq siydik nayi reimplantatsiyasi individual tanlanadi.',
              'Средняя группа риска (3–5 баллов). По данным DMSA и цистоскопии индивидуально выбирается комбинированная ЭК (HIT+STING, ≥ 0,8 мл) или открытая реимплантация мочеточника.',
              'Intermediate risk tier (3–5 pts). Tailor between combined endoscopic correction (HIT+STING, ≥ 0.8 mL) or open ureteral reimplantation based on DMSA and cystoscopic findings.',
            );
    }
    if (res.tier == RiskTier.high) {
      return _t(
        'Samarasiz takroriy endoskopik inyeksiyalardan voz kechib, to‘g‘ridan-to‘g‘ri radikal ochiq siydik nayi reimplantatsiyasini (Kohen / Politano-Leadbetter; samaradorlik 94,9%) bajarish tavsiya etiladi.',
        'Следует отказаться от повторных неэффективных эндоинъекций в пользу радикальной открытой реимплантации мочеточника (Коэн / Политано-Ледбеттер; эффективность 94,9%).',
        'Avoid futile repeat endoscopic injections and proceed directly to definitive open ureteral reimplantation (Cohen / Politano-Leadbetter; 94.9% success).',
      );
    }
    return _t(
      'Qaytalanish xavfi past. Kam invaziv modifikatsiyalangan endoskopik korreksiya (HIT / HIT+STING, gel hajmi ≥ 0,8 ml) yoki I–II darajada faol konservativ kuzatuv tavsiya etiladi.',
      'Риск рецидива низкий. Рекомендуется малоинвазивная модифицированная эндоскопическая коррекция (HIT / HIT+STING, объем ≥ 0,8 мл) или активное наблюдение при I–II степени.',
      'Low recurrence risk. Minimally invasive modified endoscopic correction (HIT / HIT+STING, volume ≥ 0.8 mL) or active surveillance for Grades I–II is recommended.',
    );
  }

  String get bbdAlert => _t(
        'DIQQAT (QID): Jarrohlik aralashuvini 3–6 oyga kechiktirib, M-xolinoblokatorlar, biofidbek va qabziyatga qarshi maqsadli terapiya o‘tkazish shart!',
        'ВНИМАНИЕ (ДМПК): Необходимо отложить операцию на 3–6 месяцев и провести таргетную терапию (М-холиноблокаторы, БОС-терапия, лечение запоров)!',
        'ALERT (BBD): Defer surgery for 3–6 months for targeted BBD therapy (anticholinergics, biofeedback, constipation management) prior to intervention!',
      );

  String get gradeAlert => _t(
        'YUQORI DARAJALI QSR (IV–V): Takroriy EK samaradorligi keskin pasayadi (V darajada 0%), radikal ochiq siydik nayi reimplantatsiyasi afzal!',
        'ВЫСОКАЯ СТЕПЕНЬ ПМР (IV–V): Эффективность повторной ЭК резко снижается (при V степени — 0%), предпочтительна радикальная открытая реимплантация!',
        'HIGH-GRADE VUR (IV–V): Repeat endoscopic correction success drops sharply (0% in Grade V); definitive open ureteral reimplantation is preferred!',
      );

  String get dmsaAlert => _t(
        'NEFROPROTEKTIV OGOHLANTIRISH: Buyrak parenximasida chandiqlanish (DMSA ≤40%) mavjud. Yuqori darajali yoki qayta reflyuksda radikal korreksiyani kechiktirmang.',
        'НЕФРОПРОТЕКЦИЯ: Выявлен нефросклероз (DMSA ≤40%). При высокой степени или рецидиве не откладывайте радикальную коррекцию.',
        'NEPHROPROTECTION: Renal scarring present (DMSA ≤40%). Prioritize definitive reflux resolution without delaying via low-yield repeat injections.',
      );

  String tipText(String key) {
    switch (key) {
      case 'hydro':
        return _t(
          'Sistoskopik gidrodistensiya: H0 — og‘izcha ochilmaydi; H1 — faqat og‘izcha ochiladi; H2 — intramural tunnel ko‘rinadi; H3 — ekstravezikal siydik nayi ko‘rinadi.',
          'Цистоскопическая гидродистензия: H0 — устье не открывается; H1 — открывается только устье; H2 — виден интрамуральный тоннель; H3 — виден экстравезикальный мочеточник.',
          'Cystoscopic hydrodistention grade: H0 — no opening; H1 — orifice opens only; H2 — intramural tunnel visible; H3 — extravesical ureter visible.',
        );
      case 'bbd':
        return _t(
          'QID (Qovuq-ichak disfunksiyasi) — qabziyat, shoshilinch siyish, siydik tutolmaslik yoki qoldiq siydik. Jarrohlikdan avval 3–6 oy davolash shart.',
          'ДМПК (дисфункция мочевого пузыря и кишечника) — запоры, императивные позывы, недержание или остаточная моча. Требует 3–6 мес терапии до операции.',
          'BBD (Bladder & Bowel Dysfunction) — constipation, urgency, daytime incontinence, or elevated PVR. Requires 3–6 mos targeted therapy before surgery.',
        );
      case 'dmsa':
        return _t(
          '99mTc-DMSA statik nefrossintigrafiya: buyrakning differensial funksiyasi ≤40% bo‘lishi parenxima chandiqlanishini (nefroskleroz) bildiradi.',
          'Статическая нефросцинтиграфия 99mTc-DMSA: раздельная функция почки ≤40% указывает на рубцовые изменения паренхимы (нефросклероз).',
          '99mTc-DMSA static renal scintigraphy: differential renal function ≤40% indicates parenchymal scarring (reflux nephropathy).',
        );
      default:
        return _t(
          'SNB — siydik nayi birligi (har bir alohida buyrak-siydik nayi). NPV — salbiy prognostik qiymat (past xavfda operatsiya muvaffaqiyatli o‘tish ehtimoli).',
          'МЕ — мочеточниковая единица (при двустороннем ПМР у 1 ребенка 2 МЕ). NPV — отрицательная прогностическая ценность (вероятность успеха при низком риске).',
          'RU — renal unit (individual ureteral unit; bilateral VUR = 2 RUs). NPV — negative predictive value (likelihood of surgical success in low-risk scores).',
        );
    }
  }

  List<GlossaryItem> get glossary => [
        GlossaryItem(
          _t('QSR', 'ПМР', 'VUR'),
          _t(
            'Qovuq-siydik nayi reflyuksi (siydikning qovuqdan buyrakka teskari oqishi).',
            'Пузырно-мочеточниковый рефлюкс (обратный заброс мочи из мочевого пузыря в почку).',
            'Vesicoureteral reflux (retrograde flow of urine from the bladder into the upper urinary tract).',
          ),
        ),
        GlossaryItem(
          _t('MSUG', 'МЦУГ', 'VCUG'),
          _t(
            'Miksion sistouretrografiya — QSR va uning I–V darajasini aniqlovchi rentgen tekshiruvi.',
            'Микционная цистоуретрография — рентгенологический метод определения степени ПМР (I–V).',
            'Voiding cystourethrogram — standard radiographic study to grade VUR (Grades I–V).',
          ),
        ),
        GlossaryItem(
          'H0–H3',
          _t(
            'Sistoskopik gidrodistensiya darajalari: H0–H1 (yengil/norma), H2–H3 (keng ochiluvchi og‘izcha — eng kuchli xavf omili).',
            'Степени цистоскопической гидродистензии устья: H0–H1 (норма/легкая), H2–H3 (зияние устья — ведущий предиктор рецидива).',
            'Cystoscopic hydrodistention grades: H0–H1 (normal/mild), H2–H3 (patulous/golf-hole orifice — strongest predictor of recurrence).',
          ),
        ),
        GlossaryItem(
          _t('SNB', 'МЕ', 'RU'),
          _t(
            'Siydik nayi birligi (ikki tomonlama QSRda 1 bemorda 2 ta SNB hisoblanadi).',
            'Мочеточниковая единица (каждый отдельный мочеточник при расчете эффективности).',
            'Renal unit (each individual ureteral unit evaluated for reflux resolution).',
          ),
        ),
        GlossaryItem(
          _t('EK', 'ЭК', 'EC'),
          _t(
            'Endoskopik korreksiya — og‘izcha ostiga hajm hosil qiluvchi gel yuborish (STING, HIT, Double HIT).',
            'Эндоскопическая коррекция — введение объемообразующего геля под устье (STING, HIT, Double HIT).',
            'Endoscopic correction — subureteric/intraureteric bulking agent injection (STING, HIT, Double HIT).',
          ),
        ),
        GlossaryItem(
          _t('SNR', 'РМ', 'UR'),
          _t(
            'Siydik nayi reimplantatsiyasi — radikal ochiq antireflyuks operatsiyasi (Kohen, Politano-Leadbetter).',
            'Реимплантация мочеточника — радикальная открытая антирефлюксная операция (Коэн, Политано-Ледбеттер).',
            'Ureteral reimplantation — definitive open antireflux surgery (Cohen, Politano-Leadbetter).',
          ),
        ),
        GlossaryItem(
          _t('QID', 'ДМПК', 'BBD'),
          _t(
            'Qovuq-ichak disfunksiyasi (qabziyat, giperaktiv qovuq, disfunksional siyish).',
            'Дисфункция мочевого пузыря и кишечника (запоры, гиперактивный мочевой пузырь, дисфункциональное мочеиспускание).',
            'Bladder and bowel dysfunction (constipation, overactive bladder, dysfunctional voiding).',
          ),
        ),
        GlossaryItem(
          '99mTc-DMSA',
          _t(
            'Buyrak parenximasi chandiqlanishini (≤40%) baholovchi statik nefrossintigrafiya.',
            'Статическая нефросцинтиграфия для оценки рубцевания паренхимы почки (≤40%).',
            'Static renal scintigraphy used to detect renal parenchymal scarring (≤40% differential uptake).',
          ),
        ),
        GlossaryItem(
          'NPV',
          _t(
            'Salbiy prognostik qiymat — past ball to‘plagan bemorlarda muvaffaqiyatli natija ehtimoli (94,0–96,6%).',
            'Отрицательная прогностическая ценность — вероятность успешного лечения при низком балле (94,0–96,6%).',
            'Negative predictive value — probability of successful outcome in low-risk patients (94.0–96.6%).',
          ),
        ),
        GlossaryItem(
          'ROC / AUC',
          _t(
            'Prognozlash modelining aniqlik ko‘rsatkichi (0,70–0,80 — yaxshi klinik ajratish kuchi).',
            'Показатель точности прогностической модели (0,70–0,80 — хорошая клиническая дискриминация).',
            'Receiver Operating Characteristic / Area Under Curve (0.70–0.80 indicates good clinical discrimination).',
          ),
        ),
      ];

  String buildProtocolText(VurxRedoInput input, VurxRedoResult res) {
    final buf = StringBuffer();
    final probStr = fmtNum('${res.probabilityPercent.toStringAsFixed(1)}%');
    final obsPt = fmtNum(res.observedPatientRate);
    final obsSnb = fmtNum(res.observedSnbRate);

    buf.writeln('=== VURx-Redo (0–9 SCALE) ===');
    buf.writeln(
        '$ageLbl: ${input.ageMonths} $mo | $sexLbl: ${input.isFemale ? female : male} | $gradeLbl: ${VurxRedoCalculator.gradeLabel(input.vurGrade)}');
    buf.writeln(
        '$opsLbl: ${input.priorOpsGe2 ? ops2 : ops0} | H2–H3: ${input.hydrodistentionH2H3 ? "+" : "-"} | $latLbl: ${input.orificeLateralization ? later : ortho}');
    buf.writeln(
        'QID/BBD: ${input.hasBbd ? yes : no} | 99mTc-DMSA: ${input.hasDmsaScarring ? "≤40%" : ">40%"}');
    buf.writeln('----------------------------------------');
    buf.writeln('$scoreLbl: ${res.totalScore} / 9 (${tierTitle(res.tier)})');
    buf.writeln('$probLbl: $probStr | $obsLbl: $obsPt ($snbPrefix$obsSnb)');
    buf.writeln(recTitle(input, res));
    buf.write(recBody(input, res));
     if (input.isHighGrade) {
   buf.writeln();
   buf.write('[!] $gradeAlert');
 }
 if (input.hasBbd) {
   buf.writeln();
   buf.write('[!] $bbdAlert');
 }
 if (input.hasDmsaScarring) {
   buf.writeln();
   buf.write('[!] $dmsaAlert');
 }
 return buf.toString();
  }
}
