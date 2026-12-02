class VocabItem {
  final String level;
  final String en;
  final String ar;
  final String exampleEn;
  final String exampleAr;

  const VocabItem({
    required this.level,
    required this.en,
    required this.ar,
    required this.exampleEn,
    required this.exampleAr,
  });
}

class QuizQuestion {
  final String level;
  final String question;
  final List<String> options;
  final int correctIndex;

  const QuizQuestion({
    required this.level,
    required this.question,
    required this.options,
    required this.correctIndex,
  });
}

class ProphetStory {
  final String titleAr;
  final String titleEn;
  final String summaryAr;
  final String storyAr;
  final String storyEn;
  final String lessonAr;

  const ProphetStory({
    required this.titleAr,
    required this.titleEn,
    required this.summaryAr,
    required this.storyAr,
    required this.storyEn,
    required this.lessonAr,
  });
}

const List<String> cefrLevels = ['A1', 'A2', 'B1', 'B2', 'C1'];

const List<VocabItem> vocabDatabase = [
  // A1
  VocabItem(
    level: 'A1',
    en: 'Knowledge',
    ar: 'علم / معرفة',
    exampleEn: 'Seeking knowledge is a duty for every Muslim.',
    exampleAr: 'طلب العلم فريضة على كل مسلم.',
  ),
  VocabItem(
    level: 'A1',
    en: 'Patience',
    ar: 'صبر',
    exampleEn: 'Patience brings peace to the heart.',
    exampleAr: 'الصبر يجلب الطمأنينة للقلب.',
  ),
  VocabItem(
    level: 'A1',
    en: 'Mercy',
    ar: 'رحمة',
    exampleEn: 'Show mercy to those on earth.',
    exampleAr: 'ارحموا من في الأرض.',
  ),
  // A2
  VocabItem(
    level: 'A2',
    en: 'Gratitude',
    ar: 'امتنان / شكر',
    exampleEn: 'Gratitude increases blessings in life.',
    exampleAr: 'الشكر يزيد النعم في الحياة.',
  ),
  VocabItem(
    level: 'A2',
    en: 'Honesty',
    ar: 'صدق / أمانة',
    exampleEn: 'Honesty leads to righteousness.',
    exampleAr: 'الصدق يهدي إلى البر.',
  ),
  VocabItem(
    level: 'A2',
    en: 'Guidance',
    ar: 'هداية / إرشاد',
    exampleEn: 'We ask God for guidance every day.',
    exampleAr: 'نسأل الله الهداية كل يوم.',
  ),
  // B1
  VocabItem(
    level: 'B1',
    en: 'Perseverance',
    ar: 'مثابرة / ثبات',
    exampleEn: 'Success requires continuous perseverance despite obstacles.',
    exampleAr: 'يتطلب النجاح مثابرة مستمرة رغم العقبات.',
  ),
  VocabItem(
    level: 'B1',
    en: 'Contemplation',
    ar: 'تدبّر / تأمّل',
    exampleEn: 'Contemplation of the universe strengthens faith.',
    exampleAr: 'التأمل في الكون يقوي الإيمان.',
  ),
  VocabItem(
    level: 'B1',
    en: 'Humility',
    ar: 'تواضع',
    exampleEn: 'True humility elevates a person in character.',
    exampleAr: 'التواضع الحقيقي يرفع من قدر الإنسان.',
  ),
  // B2
  VocabItem(
    level: 'B2',
    en: 'Resilience',
    ar: 'مرونة نفسية / صمود',
    exampleEn: 'The prophets demonstrated remarkable resilience during trials.',
    exampleAr: 'أظهر الأنبياء صموداً مذهلاً أثناء الابتلاءات.',
  ),
  VocabItem(
    level: 'B2',
    en: 'Eloquent',
    ar: 'فصيح / بليغ',
    exampleEn: 'The Quran is renowned for its eloquent Arabic style.',
    exampleAr: 'يشتهر القرآن بأسلوبه العربي البليغ.',
  ),
  VocabItem(
    level: 'B2',
    en: 'Benevolence',
    ar: 'إحسان / جود',
    exampleEn: 'Benevolence towards neighbors builds a strong community.',
    exampleAr: 'الإحسان إلى الجيران يبني مجتمعاً متماسكاً.',
  ),
  // C1
  VocabItem(
    level: 'C1',
    en: 'Steadfastness',
    ar: 'استقامة / ثبات راسخ',
    exampleEn: 'Steadfastness in principles defines genuine leadership.',
    exampleAr: 'الثبات على المبادئ يحدد القيادة الحقيقية.',
  ),
  VocabItem(
    level: 'C1',
    en: 'Magnanimity',
    ar: 'سماحة النفس / شهامة',
    exampleEn: 'He forgave his adversaries with extraordinary magnanimity.',
    exampleAr: 'عفا عن خصومه بسماحة نفس استثنائية.',
  ),
  VocabItem(
    level: 'C1',
    en: 'Transcendence',
    ar: 'سموّ / تعالٍ روحي',
    exampleEn: 'Spiritual transcendence frees the soul from worldly anxiety.',
    exampleAr: 'السمو الروحي يحرر النفس من قلق الدنيا.',
  ),
];

const List<QuizQuestion> quizDatabase = [
  QuizQuestion(
    level: 'A1',
    question: 'ما معنى كلمة "Patience"؟',
    options: ['غضب', 'صبر', 'خوف', 'سرعة'],
    correctIndex: 1,
  ),
  QuizQuestion(
    level: 'A1',
    question: 'اختر الترجمة الصحيحة لكلمة "Mercy":',
    options: ['رحمة', 'قوة', 'حكمة', 'عدل'],
    correctIndex: 0,
  ),
  QuizQuestion(
    level: 'A2',
    question: 'ما معنى "Gratitude"؟',
    options: ['تردد', 'امتنان وشكر', 'نسيان', 'تواضع'],
    correctIndex: 1,
  ),
  QuizQuestion(
    level: 'B1',
    question: 'كلمة "Contemplation" تعني:',
    options: ['تدبّر وتأمّل', 'استعجال', 'اعتراض', 'انشغال'],
    correctIndex: 0,
  ),
  QuizQuestion(
    level: 'B2',
    question: 'ما المقصود بـ "Eloquent"؟',
    options: ['غامض', 'فصيح وبليغ', 'قصير', 'متردد'],
    correctIndex: 1,
  ),
  QuizQuestion(
    level: 'C1',
    question: 'كلمة "Magnanimity" تعبّر عن:',
    options: ['سماحة النفس والعفو', 'البخل الشديد', 'التكبر', 'الاندفاع'],
    correctIndex: 0,
  ),
];

const List<ProphetStory> prophetsStories = [
  ProphetStory(
    titleAr: 'قصة نبي الله نوح عليه السلام',
    titleEn: 'Prophet Nuh (Noah)',
    summaryAr: 'الصبر الطويل في الدعوة وبناء السفينة بأمر الله.',
    storyAr: 'دعا نبي الله نوح عليه السلام قومه إلى عبادة الله وحده تسعمائة وخمسين عاماً بالليل والنهار، سراً وجهاراً. فلم يؤمن معه إلا قليل. فأوحى الله إليه أن يصنع السفينة، فلما جاء أمر الله وفار التنور، حمل فيها من كل زوجين اثنين وأهله ومن آمن، ونجّاه الله ومن معه من الطوفان العظيم.',
    storyEn: 'Prophet Nuh called his people to worship Allah alone for nine hundred and fifty years, day and night, secretly and openly. Only a few believed in him. Allah commanded him to build an Ark. When the command of Allah came, Nuh carried onto it pairs of every creature and the believers, and Allah saved them from the great flood.',
    lessonAr: 'الدرس اللغوي والإيماني: الصبر والثبات على الحق مهما طال الزمن.',
  ),
  ProphetStory(
    titleAr: 'قصة نبي الله إبراهيم عليه السلام',
    titleEn: 'Prophet Ibrahim (Abraham)',
    summaryAr: 'التفكر في ملكوت السماوات والأرض والتوكل الكامل على الله.',
    storyAr: 'تأمّل إبراهيم عليه السلام في الكواكب والقمر والشمس ليرشد قومه بعقلهم إلى أن الخالق لا يغيب ولا يزول. وحين ألقاه قومه في النار، قال: حسبنا الله ونعم الوكيل، فجعل الله النار برداً وسلاماً عليه، ثم بنى مع ابنه إسماعيل الكعبة المشرفة.',
    storyEn: 'Ibrahim reflected upon the stars, the moon, and the sun to guide his people through reason that the true Creator never fades away. When his people threw him into the fire, he relied completely on Allah, so Allah made the fire cool and safe for him. Later, he and his son Ismail raised the foundations of the Kaaba.',
    lessonAr: 'الدرس اللغوي والإيماني: استخدام الحجة الهادئة والتوكل التام على الله.',
  ),
  ProphetStory(
    titleAr: 'قصة نبي الله يوسف عليه السلام',
    titleEn: 'Prophet Yusuf (Joseph)',
    summaryAr: 'من البئر والسجن إلى التمكين والعفو عند المقدرة.',
    storyAr: 'ابتُلي يوسف عليه السلام بإلقائه في البئر صغيراً، ثم بيعه، ثم دخوله السجن ظلماً رغم عفته وأمانته. وبفضل علمه بتأويل الرؤى وحكمته، جعله الله على خزائن الأرض، وحين جاءه إخوته محتاجين عفا عنهم قائلاً: لا تثريب عليكم اليوم يغفر الله لكم.',
    storyEn: 'Yusuf was tested by being thrown into a well as a child, sold, and unjustly imprisoned despite his integrity. Through his wisdom and ability to interpret dreams, Allah granted him authority over the land. When his brothers came in need, he forgave them gracefully.',
    lessonAr: 'الدرس اللغوي والإيماني: العفة في الشدة والتسامح عند القدرة.',
  ),
  ProphetStory(
    titleAr: 'قصة نبي الله موسى عليه السلام',
    titleEn: 'Prophet Musa (Moses)',
    summaryAr: 'مواجهة الطغيان بالحق واليقين بنصر الله.',
    storyAr: 'أرسل الله موسى عليه السلام وأخاه هارون إلى فرعون ليدعواه بقول ليّن. وعندما اشتد البلاء وحاصر فرعون وجنوده بني إسرائيل أمام البحر، قال موسى بيقين راسخ: كلا إن معي ربي سيهدين، فأوحى الله إليه أن يضرب بعصاه البحر فانفلق فكان كل فرق كالطود العظيم.',
    storyEn: 'Allah sent Musa and his brother Harun to Pharaoh to speak to him gently. When Pharaoh trapped the believers at the sea, Musa declared with absolute certainty: "No! Indeed, with me is my Lord; He will guide me." Allah commanded him to strike the sea with his staff, and it parted into towering walls of water.',
    lessonAr: 'الدرس اللغوي والإيماني: اليقين بالله يفتح أبواب الفرج في أصعب اللحظات.',
  ),
];
