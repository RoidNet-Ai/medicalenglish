/// UI strings. Locale tables hold every user-visible string (no hardcoded UI text).
const kLocales = ['en', 'ar'];
const localeNames = {'en': 'English', 'ar': 'العربية'};

class S {
  S(this.code);
  final String code;
  bool get rtl => code == 'ar';
  String t(String k) => _tables[code]?[k] ?? _tables['en']![k] ?? k;
  String f(String k, Map<String, Object> v) {
    var s = t(k);
    v.forEach((a, b) => s = s.replaceAll('{$a}', '$b'));
    return s;
  }

  static Set<String> debugKeys(String l) => _tables[l]!.keys.toSet();

  static const _tables = {'en': _en, 'ar': _ar};

  static const _en = {
    'app_name': 'Medical English Starter',
    'tab_learn': 'Learn',
    'tab_practice': 'Practice',
    'tab_stats': 'Progress',
    'tab_info': 'Info',
    'tab_settings': 'Settings',
    'all': 'All',
    'sec0': 'Checklist',
    'sec1': 'Guides',
    'sec2': 'Rewrites',
    'sec3': 'Terms',
    'sounds_intro': 'Eight habits for clear, kind English with patients and colleagues. Each has a phrase you can copy.',
    'n_words': '{n} terms',
    'own_note': 'Language and communication only, written from the author\'s own knowledge: spot-check with a clinician or English teacher. Not medical advice: no diagnoses, doses or treatment. Follow your workplace protocols. Arabic text not reviewed by a native speaker.',
    'topic': 'Topic',
    'mode': 'Choose a mode',
    'mode0': 'Term to meaning (choose)',
    'mode1': 'Meaning to term (choose)',
    'mode2': 'Meaning to term (type it)',
    'mode3': 'Medical English quiz (choose)',
    'q0': 'What does this term mean?',
    'q1': 'Which term fits this meaning?',
    'q2': 'Write the term for:',
    'q3': 'Choose the best answer:',
    'type_word': 'Type the term',
    'sr_note': 'Each round starts with the items due for review, then new ones. Right answers move an item to a longer gap (1, 3, 7, 21 days). A wrong answer sends it back to the start. Typed answers ignore capitals and punctuation.',
    'check': 'Check',
    'right': 'Correct',
    'wrong': 'Not quite. Answer: {a}',
    'next': 'Next',
    'finish': 'Finish',
    'score': 'Score: {r} / {n}',
    'progress': 'Question {i} of {n}',
    'stats_h': 'Your progress',
    'stat_row': 'Seen {s} of {t}. Due now: {d}. Mastered: {m}.',
    'roundn': 'Questions per round',
    'defaults_note':
        'Ten questions a round is a starting value. Change it here.',
    'language': 'Language',
    'privacy': 'Privacy',
    'privacy_note': 'Everything stays on this phone, including your progress. No account and no sign-up.',
    'disclaimer': 'Original English-language learning material for healthcare workers and students. Independent app, not affiliated with any hospital, exam body or agency. Not medical advice.',
    'ar_note': 'The Arabic text has not yet been reviewed by a native speaker.',
    'info_title': 'About this app',
    'i1_t': 'How it works',
    'i1_b': 'Read the Checklist, then the Guides. Study the Rewrites (before and after) and the Terms. Practice them in the Practice tab.',
    'i2_t': 'Spaced repetition',
    'i2_b': 'Items sit in five boxes. A right answer moves an item up a box and delays the next review (same day, then 1, 3, 7 and 21 days). A wrong answer sends it back to the first box.',
    'i3_t': 'In this version',
    'i3_b': '8 checklist habits, 6 guides (meeting the patient, symptoms and history, body and pain words, explaining tests, talking with colleagues, difficult conversations), 4 dialogues, 40 terms and 20 quiz questions. Language only.',
    'tp_people': 'People',
    'tp_clinic': 'Clinic',
    'tp_body': 'Body',
    'tp_signs': 'Signs',
    'tp_place': 'Places',
  };

  static const _ar = {
    'app_name': 'Medical English Starter',
    'tab_learn': 'تعلّم',
    'tab_practice': 'تدريب',
    'tab_stats': 'التقدم',
    'tab_info': 'معلومات',
    'tab_settings': 'الإعدادات',
    'all': 'الكل',
    'sec0': 'قائمة التحقق',
    'sec1': 'الأدلة',
    'sec2': 'إعادة الكتابة',
    'sec3': 'المصطلحات',
    'sounds_intro': 'ثماني عادات لإنجليزية واضحة ولطيفة مع المرضى والزملاء. لكل عادة عبارة يمكنك نسخها.',
    'n_words': '{n} مصطلح',
    'own_note': 'لغة وتواصل فقط، من معرفة المؤلف: يُنصح بمراجعتها مع طبيب أو معلم إنجليزي. ليست نصيحة طبية: لا تشخيص ولا جرعات ولا علاج. اتبع بروتوكولات مكان عملك. النص العربي لم يراجعه متحدث أصلي.',
    'topic': 'الموضوع',
    'mode': 'اختر نمطاً',
    'mode0': 'من المصطلح إلى معناه (اختيار)',
    'mode1': 'من المعنى إلى المصطلح (اختيار)',
    'mode2': 'من المعنى إلى المصطلح (كتابة)',
    'mode3': 'اختبار الإنجليزية الطبية (اختيار)',
    'q0': 'ما معنى هذا المصطلح؟',
    'q1': 'أي مصطلح يناسب هذا المعنى؟',
    'q2': 'اكتب المصطلح لـ:',
    'q3': 'اختر أفضل إجابة:',
    'type_word': 'اكتب المصطلح',
    'sr_note': 'تبدأ كل جولة بالعناصر المستحقة للمراجعة ثم الجديدة. الإجابة الصحيحة تنقل العنصر إلى فاصل أطول (1 و3 و7 و21 يوماً) والخاطئة تعيده إلى البداية. الإجابات المكتوبة تتجاهل الحروف الكبيرة والعلامات فوق الحروف .',
    'check': 'تحقق',
    'right': 'صحيح',
    'wrong': 'ليس تماماً. الإجابة: {a}',
    'next': 'التالي',
    'finish': 'إنهاء',
    'score': 'النتيجة: {r} / {n}',
    'progress': 'السؤال {i} من {n}',
    'stats_h': 'تقدمك',
    'stat_row': 'شوهد {s} من {t}. المستحق الآن: {d}. المتقن: {m}.',
    'roundn': 'عدد الأسئلة في الجولة',
    'defaults_note': 'عشرة أسئلة في الجولة قيمة مبدئية. غيّرها هنا.',
    'language': 'اللغة',
    'privacy': 'الخصوصية',
    'privacy_note':
        'كل شيء يبقى على هذا الهاتف بما في ذلك تقدمك. بلا حساب وبلا تسجيل.',
    'disclaimer': 'مادة أصلية لتعلم الإنجليزية للعاملين والطلاب في المجال الصحي. تطبيق مستقل غير تابع لأي مستشفى أو جهة اختبار أو وكالة. ليس نصيحة طبية.',
    'ar_note': 'النص العربي لم يراجعه بعد متحدث أصلي.',
    'info_title': 'عن التطبيق',
    'i1_t': 'كيف يعمل',
    'i1_b': 'اقرأ قائمة التحقق ثم الأدلة. ادرس إعادة الكتابة (قبل وبعد) والمصطلحات. تدرّب عليها في تبويب التدريب.',
    'i2_t': 'التكرار المتباعد',
    'i2_b': 'تقع العناصر في خمسة صناديق. الإجابة الصحيحة ترفع العنصر صندوقاً ويتأخر الاستعراض التالي (نفس اليوم ثم 1 و3 و7 و21 يوماً). والخاطئة تنزل به إلى الصندوق الأول.',
    'i3_t': 'في هذه النسخة',
    'i3_b': '8 عادات في القائمة و6 أدلة (استقبال المريض والأعراض والتاريخ المرضي وأجزاء الجسم والألم وشرح الفحوصات والحديث مع الزملاء والمحادثات الصعبة) و4 حوارات و40 مصطلحاً و20 سؤالاً. لغة فقط.',
    'tp_people': 'الأشخاص',
    'tp_clinic': 'العيادة',
    'tp_body': 'الجسم',
    'tp_signs': 'العلامات',
    'tp_place': 'الأماكن',
  };
}
