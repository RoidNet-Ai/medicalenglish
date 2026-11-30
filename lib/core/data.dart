/// Language packs. Each pack: sounds, graded lessons, dialogues, vocabulary and
/// a grammar quiz, explained in Arabic and English. Original content.
class Letter {
  const Letter(this.up, this.lo, this.en, this.ar, this.ex, this.exAr, this.exEn);
  final String up, lo, en, ar, ex, exAr, exEn;
}

class Lesson {
  const Lesson(this.titleEn, this.titleAr, this.en, this.ar, this.ex);
  final String titleEn, titleAr;
  final List<String> en, ar;
  final List<List<String>> ex; // [target, arabic, english]
}

class Dialog {
  const Dialog(this.titleEn, this.titleAr, this.lines);
  final String titleEn, titleAr;
  final List<List<String>> lines; // [target, arabic, english]
}

class Word {
  const Word(this.t, this.ar, this.en, this.topic);
  final String t, ar, en, topic;
}

class Gq {
  const Gq(this.stemEn, this.stemAr, this.opts, this.ok, this.explEn, this.explAr);
  final String stemEn, stemAr, explEn, explAr;
  final List<String> opts;
  final int ok;
}

class Pack {
  const Pack(this.id, this.nameEn, this.nameAr, this.sourceNote, this.letters, this.lessons,
      this.dialogues, this.words, this.quiz);
  final String id, nameEn, nameAr, sourceNote;
  final List<Letter> letters;
  final List<Lesson> lessons;
  final List<Dialog> dialogues;
  final List<Word> words;
  final List<Gq> quiz;
}

const packs = [craft];

const craft = Pack(
  'me',
  'Medical English Starter',
  'الإنجليزية الطبية للمبتدئين',
  'Own knowledge, spot-check; no fetched reference.',
  [
    Letter('Greet and introduce yourself|حيِّ وعرّف بنفسك', '', 'Say your name and role first, and ask how the patient would like to be called. "Hello, I am Dr Amal. How would you like me to call you?"', 'قل اسمك ودورك أولاً واسأل بماذا يحب المريض أن تناديه. \u2066"Hello, I am Dr Amal. How would you like me to call you?"\u2069', 'Hello, I am Nour, your nurse.', 'مرحباً، أنا نور ممرضتك.', 'Opening'),
    Letter('Ask open questions first|ابدأ بأسئلة مفتوحة', '', 'Start with "What brings you in today?" before closed questions. Let the patient finish.', 'ابدأ بـ \u2066"What brings you in today?"\u2069 قبل الأسئلة المغلقة. دع المريض يكمل كلامه.', 'What brings you in today?', 'ما الذي جاء بك اليوم؟', 'Questions'),
    Letter('Use plain words|استخدم كلمات بسيطة', '', 'Say "high blood pressure" with patients and "hypertension" with colleagues. Choose the word your listener knows.', 'قل \u2066"high blood pressure"\u2069 مع المرضى و\u2066"hypertension"\u2069 مع الزملاء. اختر الكلمة التي يعرفها المستمع.', 'Heart attack, not myocardial infarction', 'نوبة قلبية بدل احتشاء عضلة القلب', 'Clarity'),
    Letter('Describe pain clearly|صف الألم بوضوح', '', 'Ask where, how long, how strong (0 to 10), and what kind: sharp, dull, burning, throbbing.', 'اسأل أين ومنذ متى وما شدته (من 0 إلى 10) وما نوعه: حاد أو خفيف أو حارق أو نابض.', 'Where does it hurt?', 'أين يؤلمك؟', 'Symptoms'),
    Letter('Check you understood|تأكد أنك فهمت', '', 'Repeat back what you heard: "So the pain started two days ago, is that right?"', 'كرر ما سمعت: \u2066"So the pain started two days ago, is that right?"\u2069', 'Is that right?', 'هل هذا صحيح؟', 'Checking'),
    Letter('Be kind and calm|كن لطيفاً وهادئاً', '', 'Use a calm voice and short sentences. Say "I understand" and "Take your time".', 'استخدم نبرة هادئة وجملاً قصيرة. قل \u2066"I understand"\u2069 و\u2066"Take your time"\u2069.', 'Take your time.', 'خذ وقتك.', 'Empathy'),
    Letter('Teach-back|اطلب من المريض أن يعيد', '', 'After explaining, ask the patient to say it in their own words: "Can you tell me how you will take this?"', 'بعد الشرح اطلب من المريض أن يقولها بكلماته: \u2066"Can you tell me how you will take this?"\u2069', 'In your own words, please.', 'بكلماتك أنت من فضلك.', 'Checking'),
    Letter('Respect privacy and culture|احترم الخصوصية والثقافة', '', 'Ask permission before touching. Offer a same-gender clinician or an interpreter if the patient wants one. Follow your workplace rules.', 'اسأل الإذن قبل اللمس. اعرض طبيباً من الجنس نفسه أو مترجماً إن رغب المريض. اتبع قواعد مكان عملك.', 'May I examine you?', 'هل لي أن أفحصك؟', 'Respect'),
  ],
  [
    Lesson('Meeting the patient', 'استقبال المريض', ['Greet, give your name and role, check the patient\'s name and date of birth, and explain what will happen.', 'Useful phrases: "Please have a seat", "I will ask a few questions", "You can stop me at any time".', 'Use polite forms: "Could you...", "Would you mind...", "May I...".', 'This pack teaches language only. It is not medical advice. Follow your workplace protocols.'], ['حيِّ وعرّف باسمك ودورك وتأكد من اسم المريض وتاريخ ميلاده واشرح ما سيحدث.', 'عبارات مفيدة: \u2066"Please have a seat"\u2069 و\u2066"I will ask a few questions"\u2069 و\u2066"You can stop me at any time"\u2069.', 'استخدم صيغ التأدب: \u2066"Could you..."\u2069 و\u2066"Would you mind..."\u2069 و\u2066"May I..."\u2069.', 'هذه الحزمة لتعليم اللغة فقط وليست نصيحة طبية. اتبع بروتوكولات مكان عملك.'], [['Hello, I am Dr Amal. What brings you in today?', 'مرحباً، أنا الدكتورة أمل. ما الذي جاء بك اليوم؟', 'Opening'], ['Could you tell me your date of birth?', 'هل يمكنك إخباري بتاريخ ميلادك؟', 'ID check']]),
    Lesson('Symptoms and history', 'الأعراض والتاريخ المرضي', ['Ask about the symptom: "When did it start?", "How often does it happen?", "Does anything make it better or worse?"', 'Ask about history: "Do you have any allergies?", "Are you taking any medicines?", "Any operations before?"', 'Tenses: present perfect for how long ("I have had a cough for three days"), past simple for when ("It started on Monday").', 'Check numbers and units twice, and write them down.'], ['اسأل عن العرض: \u2066"When did it start?"\u2069 و\u2066"How often does it happen?"\u2069 و\u2066"Does anything make it better or worse?"\u2069', 'اسأل عن التاريخ: \u2066"Do you have any allergies?"\u2069 و\u2066"Are you taking any medicines?"\u2069 و\u2066"Any operations before?"\u2069', 'الأزمنة: المضارع التام للمدة (\u2066"I have had a cough for three days"\u2069) والماضي البسيط للوقت (\u2066"It started on Monday"\u2069).', 'تحقق من الأرقام والوحدات مرتين واكتبها.'], [['I have had a headache since yesterday.', 'أعاني من صداع منذ أمس.', 'Present perfect + since'], ['It started two days ago.', 'بدأ قبل يومين.', 'Past simple + ago']]),
    Lesson('Body parts and pain words', 'أجزاء الجسم وكلمات الألم', ['Learn common body words: head, chest, stomach, back, arm, leg, throat, knee.', 'Pain words: sharp, dull, burning, throbbing, stabbing, cramping. Ask "Is it constant or does it come and go?"', 'Use "ache" for a dull pain: headache, stomachache, toothache.', 'Pronounce carefully: "stomach" (STUM-ak), "chest" (chest, not "shest").'], ['تعلّم كلمات الجسم الشائعة: \u2066head\u2069 و\u2066chest\u2069 و\u2066stomach\u2069 و\u2066back\u2069 و\u2066arm\u2069 و\u2066leg\u2069 و\u2066throat\u2069 و\u2066knee.\u2069', 'كلمات الألم: \u2066sharp\u2069 و\u2066dull\u2069 و\u2066burning\u2069 و\u2066throbbing\u2069 و\u2066stabbing\u2069 و\u2066cramping.\u2069 اسأل \u2066"Is it constant or does it come and go?"\u2069', 'استخدم \u2066"ache"\u2069 للألم الخفيف: \u2066headache\u2069 و\u2066stomachache\u2069 و\u2066toothache.\u2069', 'انطق بعناية: \u2066stomach\u2069 (ستَمَك) و\u2066chest\u2069 (تشست).'], [['My chest feels tight.', 'أشعر بضيق في صدري.', 'Feel + adjective'], ['The pain comes and goes.', 'الألم يأتي ويذهب.', 'Phrase']]),
    Lesson('Explaining tests and next steps', 'شرح الفحوصات والخطوات التالية', ['Use simple steps: "First we will take a blood sample. Then we will wait for the result."', 'Future with will for plans: "The results will be ready tomorrow". Use "going to" for decided plans.', 'Avoid jargon. If you must use a term, explain it once: "an X-ray, a picture of the bones".', 'End with "Do you have any questions?" and use teach-back.'], ['استخدم خطوات بسيطة: \u2066"First we will take a blood sample. Then we will wait for the result."\u2069', 'المستقبل بـ \u2066will\u2069 للخطط: \u2066"The results will be ready tomorrow"\u2069. استخدم \u2066"going to"\u2069 للخطط المقررة.', 'تجنب المصطلحات الصعبة. إن استخدمت مصطلحاً فاشرحه مرة: \u2066"an X-ray, a picture of the bones"\u2069.', 'اختم بـ \u2066"Do you have any questions?"\u2069 واستخدم طلب إعادة الشرح.'], [['We will take a blood sample.', 'سنأخذ عينة دم.', 'Future'], ['Do you have any questions?', 'هل لديك أي أسئلة؟', 'Closing']]),
    Lesson('Talking with colleagues', 'الحديث مع الزملاء', ['Handover tools: situation, background, assessment, recommendation. Keep it short and clear. Check your own workplace\'s required format.', 'Say numbers slowly and repeat them back: "Bed twelve, that is one-two."', 'Ask for help clearly: "Could you check this with me?"', 'Never guess in clinical communication: ask again when unsure.'], ['أدوات التسليم: الوضع والخلفية والتقييم والتوصية. اجعله قصيراً وواضحاً. راجع الصيغة التي يطلبها مكان عملك.', 'انطق الأرقام ببطء وأعدها: \u2066"Bed twelve, that is one-two."\u2069', 'اطلب المساعدة بوضوح: \u2066"Could you check this with me?"\u2069', 'لا تخمن في التواصل السريري: أعد السؤال عند الشك.'], [['Could you repeat that, please?', 'هل يمكنك أن تكرر ذلك من فضلك؟', 'Clarify'], ['Let me check that I understood.', 'دعني أتأكد أنني فهمت.', 'Confirm']]),
    Lesson('Difficult conversations', 'المحادثات الصعبة', ['Warn before hard news: "I am afraid I have some difficult news."', 'Pause, give space, and use simple words. Offer support: "Is there someone we can call for you?"', 'Do not promise what you cannot know. Say "We will do our best" only when true.', 'Follow your hospital\'s guidance for breaking bad news and for interpreters. This pack covers language only.'], ['مهّد قبل الأخبار الصعبة: \u2066"I am afraid I have some difficult news."\u2069', 'توقف وامنح مساحة واستخدم كلمات بسيطة. اعرض الدعم: \u2066"Is there someone we can call for you?"\u2069', 'لا تعد بما لا تعلم. قل \u2066"We will do our best"\u2069 فقط عندما يكون صحيحاً.', 'اتبع إرشادات مستشفاك لإبلاغ الأخبار الصعبة وللمترجمين. هذه الحزمة للغة فقط.'], [['I am afraid I have some difficult news.', 'أخشى أن لدي أخباراً صعبة.', 'Warning'], ['Is there someone we can call?', 'هل هناك من نتصل به؟', 'Support']]),
  ],
  [
    Dialog('Dialogue: first visit', 'حوار: الزيارة الأولى', [['Dr: Hello, I am Dr Amal. What brings you in today?', 'الطبيبة: مرحباً أنا الدكتورة أمل. ما الذي جاء بك اليوم؟', 'Open question'], ['Patient: I have had a cough for three days.', 'المريض: أعاني من سعال منذ ثلاثة أيام.', 'Present perfect'], ['Dr: Does anything make it better or worse?', 'الطبيبة: هل يوجد ما يحسّنه أو يزيده سوءاً؟', 'Follow-up'], ['Patient: It is worse at night.', 'المريض: يزداد سوءاً في الليل.', 'Comparative']]),
    Dialog('Dialogue: pain', 'حوار: الألم', [['Nurse: Where does it hurt?', 'الممرضة: أين يؤلمك؟', 'Where'], ['Patient: Here, in my back.', 'المريض: هنا في ظهري.', 'Location'], ['Nurse: How strong is the pain from 0 to 10?', 'الممرضة: ما شدة الألم من 0 إلى 10؟', 'Scale'], ['Patient: About six.', 'المريض: نحو ستة.', 'Answer']]),
    Dialog('Dialogue: explaining a test', 'حوار: شرح فحص', [['Dr: We will take a blood sample now.', 'الطبيب: سنأخذ عينة دم الآن.', 'Future'], ['Patient: Will it hurt?', 'المريض: هل سيؤلم؟', 'Question'], ['Dr: You may feel a small pinch.', 'الطبيب: قد تشعر بوخزة صغيرة.', 'Possibility'], ['Dr: Do you have any questions?', 'الطبيب: هل لديك أي أسئلة؟', 'Closing']]),
    Dialog('Dialogue: asking to repeat', 'حوار: طلب التكرار', [['Patient: I did not understand.', 'المريض: لم أفهم.', 'Patient speaks'], ['Dr: Of course. Let me explain it again.', 'الطبيب: بالتأكيد. دعني أشرحها مرة أخرى.', 'Offer'], ['Dr: Can you tell me in your own words?', 'الطبيب: هل يمكنك أن تقولها بكلماتك؟', 'Teach-back'], ['Patient: Yes, I take it after food.', 'المريض: نعم أتناوله بعد الطعام.', 'Repeat']]),
  ],
  [
    Word('patient', 'مريض', 'A person receiving care', 'people'),
    Word('doctor', 'طبيب', 'A person trained to treat illness', 'people'),
    Word('nurse', 'ممرض', 'A person who cares for patients', 'people'),
    Word('pharmacist', 'صيدلاني', 'A person who prepares medicines', 'people'),
    Word('specialist', 'أخصائي', 'A doctor with training in one area', 'people'),
    Word('interpreter', 'مترجم', 'A person who translates speech', 'people'),
    Word('symptom', 'عَرَض', 'A sign that something is wrong', 'clinic'),
    Word('appointment', 'موعد', 'A time booked to see a doctor', 'clinic'),
    Word('referral', 'تحويل', 'A letter sending a patient to a specialist', 'clinic'),
    Word('prescription', 'وصفة طبية', 'A written order for a medicine', 'clinic'),
    Word('allergy', 'حساسية', 'A strong body reaction to something', 'clinic'),
    Word('history', 'تاريخ مرضي', 'Past illness and treatment', 'clinic'),
    Word('examination', 'فحص', 'A check of the body by a clinician', 'clinic'),
    Word('test', 'فحص مخبري', 'A check such as blood or urine', 'clinic'),
    Word('result', 'نتيجة', 'What a test shows', 'clinic'),
    Word('follow-up', 'متابعة', 'A later visit to check progress', 'clinic'),
    Word('consent', 'موافقة', 'Permission given after understanding', 'clinic'),
    Word('head', 'رأس', 'Top part of the body', 'body'),
    Word('throat', 'حلق', 'Passage at the back of the mouth', 'body'),
    Word('chest', 'صدر', 'Front of the upper body', 'body'),
    Word('stomach', 'معدة', 'Organ and area of the belly', 'body'),
    Word('back', 'ظهر', 'The rear part of the body', 'body'),
    Word('joint', 'مفصل', 'Where two bones meet', 'body'),
    Word('skin', 'جلد', 'The outer covering of the body', 'body'),
    Word('heart', 'قلب', 'The organ that pumps blood', 'body'),
    Word('lungs', 'رئتان', 'Organs used for breathing', 'body'),
    Word('fever', 'حمى', 'High body temperature', 'signs'),
    Word('cough', 'سعال', 'Air forced out of the throat', 'signs'),
    Word('headache', 'صداع', 'Pain in the head', 'signs'),
    Word('rash', 'طفح جلدي', 'Red marks on the skin', 'signs'),
    Word('dizzy', 'دوار', 'Feeling that things are spinning', 'signs'),
    Word('nausea', 'غثيان', 'Feeling that you may vomit', 'signs'),
    Word('swelling', 'تورم', 'A part of the body becoming larger', 'signs'),
    Word('tired', 'متعب', 'Needing rest', 'signs'),
    Word('sharp', 'حاد', 'Sudden and strong, of pain', 'signs'),
    Word('dull', 'خفيف مستمر', 'Not strong but steady, of pain', 'signs'),
    Word('ward', 'جناح', 'A hospital area for patients', 'place'),
    Word('clinic', 'عيادة', 'A place for outpatient care', 'place'),
    Word('pharmacy', 'صيدلية', 'A place for medicines', 'place'),
    Word('emergency', 'طوارئ', 'A sudden serious situation', 'place'),
  ],
  [
    Gq('Which opening is best for a first question?', 'أي افتتاح أفضل لأول سؤال؟', ['What brings you in today?', 'Do you have a fever, a cough and a sore throat today?', 'Is it your stomach that hurts?', 'You have pain, yes or no?'], 0, 'Open questions let the patient speak.', 'الأسئلة المفتوحة تتيح للمريض أن يتكلم.'),
    Gq('Which sentence uses the present perfect correctly for duration?', 'أي جملة تستخدم المضارع التام للمدة بشكل صحيح؟', ['I have a cough since yesterday ago.', 'I have had a cough for three days.', 'I had a cough since three days until today.', 'I am having a cough for three days ago.'], 1, 'have + past participle with for or since.', '\u2066have\u2069 + التصريف الثالث مع \u2066for\u2069 أو \u2066since.\u2069'),
    Gq('Which word means a dull pain?', 'أي كلمة تعني ألماً خفيفاً مستمراً؟', ['burn out', 'crack', 'ache', 'stab'], 2, 'Headache, stomachache.', '\u2066Headache\u2069 و\u2066stomachache.\u2069'),
    Gq('How do you ask permission before an examination?', 'كيف تطلب الإذن قبل الفحص؟', ['Take off your shirt now and lie down on the bed.', 'You must lie down.', 'I will examine you anyway.', 'May I examine you?'], 3, 'Polite forms show respect.', 'صيغ التأدب تُظهر الاحترام.'),
    Gq('What does teach-back mean?', 'ما معنى \u2066teach-back\u2069؟', ['The patient repeats the instructions in their own words', 'The doctor repeats everything twice and then leaves the room quickly', 'The patient reads the whole leaflet aloud to the nurse in the room', 'The nurse writes the notes for the patient'], 0, 'It checks understanding.', 'تتحقق من الفهم.'),
    Gq('Which is plain language for "hypertension" with a patient?', 'ما اللغة البسيطة لـ \u2066hypertension\u2069 مع المريض؟', ['a heart noise', 'high blood pressure', 'low sugar level', 'fast breathing'], 1, 'Choose the word the listener knows.', 'اختر الكلمة التي يعرفها المستمع.'),
    Gq('Which phrase asks how strong the pain is?', 'أي عبارة تسأل عن شدة الألم؟', ['Why do you feel pain?', 'Who gave you the pain?', 'How strong is the pain from 0 to 10?', 'Where exactly did the pain begin on your body?'], 2, 'Use a number scale.', 'استخدم مقياساً رقمياً.'),
    Gq('What do you say before hard news?', 'ماذا تقول قبل خبر صعب؟', ['Good news, everyone, nothing to worry about!', 'Do not worry, it is nothing.', 'Please sign here now.', 'I am afraid I have some difficult news.'], 3, 'Warn, pause, support.', 'مهّد وتوقف وادعم.'),
    Gq('Which is the correct future for a plan: the results ... tomorrow', 'أي صيغة مستقبل صحيحة: \u2066the results ... tomorrow\u2069', ['will be ready', 'are being ready', 'is going ready', 'will be readying'], 0, 'Will + be + adjective.', '\u2066will\u2069 + \u2066be\u2069 + صفة.'),
    Gq('What should you do if you did not hear a number?', 'ماذا تفعل إن لم تسمع رقماً؟', ['Skip it to save time', 'Ask the person to repeat and read it back', 'Guess the number from the context of the chart', 'Write the number you expect'], 1, 'Never guess in clinical communication.', 'لا تخمن في التواصل السريري.'),
    Gq('Which word means a red mark on the skin?', 'أي كلمة تعني بقعة حمراء على الجلد؟', ['joint', 'ward', 'rash', 'cough'], 2, 'Rash is a skin sign.', '\u2066Rash\u2069 علامة جلدية.'),
    Gq('Which sentence is a polite request?', 'أي جملة طلب مهذب؟', ['Date of birth, now.', 'Say your birthday fast.', 'You give me your birthday.', 'Could you tell me your date of birth?'], 3, 'Could you... is polite.', '\u2066Could you...\u2069 مهذبة.'),
    Gq('Which place sells or prepares medicines?', 'أي مكان يصرف الأدوية؟', ['pharmacy', 'ward', 'ambulance', 'waiting room'], 0, 'Pharmacy.', '\u2066Pharmacy.\u2069'),
    Gq('What is a referral?', 'ما التحويل \u2066referral\u2069؟', ['A type of test result', 'A letter sending a patient to a specialist', 'A bill for the visit', 'A list of allergies'], 1, 'It sends care onward.', 'ينقل الرعاية إلى جهة أخرى.'),
    Gq('Which question asks about allergies?', 'أي سؤال يتعلق بالحساسية؟', ['Do you have a car?', 'Do you have a job?', 'Do you have any allergies?', 'Do you have any siblings?'], 2, 'Always ask about allergies in history.', 'اسأل دائماً عن الحساسية في التاريخ المرضي.'),
    Gq('What is the best way to handle a word you do not know?', 'ما أفضل طريقة للتعامل مع كلمة لا تعرفها؟', ['Pretend that you understood it all and carry on', 'Use a different word randomly', 'Ignore the patient', 'Ask for it to be explained or checked'], 3, 'Ask again.', 'أعد السؤال.'),
    Gq('Which sentence says when pain started?', 'أي جملة تقول متى بدأ الألم؟', ['It started two days ago.', 'It is starting two days.', 'It has started tomorrow.', 'It starts since two days.'], 0, 'Past simple with ago.', 'ماضٍ بسيط مع \u2066ago.\u2069'),
    Gq('Why offer an interpreter?', 'لماذا نعرض مترجماً؟', ['To replace the clinician', 'Understanding is safer and the patient feels respected', 'To make the visit longer', 'To avoid speaking to the patient'], 1, 'Follow your workplace rules.', 'اتبع قواعد مكان عملك.'),
    Gq('What does "follow-up" mean?', 'ماذا تعني \u2066follow-up\u2069؟', ['A kind of medicine', 'A hospital kitchen', 'A later visit to check progress', 'The first visit ever'], 2, 'A later check.', 'فحص لاحق.'),
    Gq('Which phrase checks understanding at the end?', 'أي عبارة تتحقق من الفهم في النهاية؟', ['Goodbye now.', 'That is all, thanks.', 'See you never.', 'Do you have any questions?'], 3, 'End with a question.', 'اختم بسؤال.'),
  ],
);
