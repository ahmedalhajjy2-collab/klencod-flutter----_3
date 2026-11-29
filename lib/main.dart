import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(const RashfatQahwaApp());
}

class RashfatQahwaApp extends StatelessWidget {
  const RashfatQahwaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'رشفة قهوة',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF8F4EF),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4A2C2A),
          primary: const Color(0xFF3E2219),
          secondary: const Color(0xFFC68B59),
          surface: const Color(0xFFFFFFFF),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF2C1810),
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
        ),
      ),
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },
      home: const HomeScreen(),
    );
  }
}

class CoffeeRecipe {
  final String id;
  final String name;
  final String englishName;
  final String category;
  final String prepTime;
  final int timerSeconds;
  final String difficulty;
  final String ratio;
  final String description;
  final IconData icon;
  final Color badgeColor;
  final List<String> ingredients;
  final List<String> steps;
  final String baristaTip;

  CoffeeRecipe({
    required this.id,
    required this.name,
    required this.englishName,
    required this.category,
    required this.prepTime,
    required this.timerSeconds,
    required this.difficulty,
    required this.ratio,
    required this.description,
    required this.icon,
    required this.badgeColor,
    required this.ingredients,
    required this.steps,
    required this.baristaTip,
  });
}

final List<CoffeeRecipe> coffeeRecipes = [
  CoffeeRecipe(
    id: 'arabic_coffee',
    name: 'القهوة العربية الأصيلة',
    englishName: 'Arabic Dallah Coffee',
    category: 'القهوة العربية',
    prepTime: '15 دقيقة',
    timerSeconds: 720,
    difficulty: 'متوسط',
    ratio: '3 ملاعق بن / 1 لتر ماء',
    description:
        'القهوة العربية التقليدية بنكهة الهيل والزعفران الأصيلة، رمز الضيافة والكرم.',
    icon: Icons.emoji_food_beverage,
    badgeColor: const Color(0xFF9C6615),
    ingredients: [
      '1 لتر ماء نقي بدرجة حرارة الغرفة',
      '3 ملاعق كبيرة بن عربي مطحون خشن (تحميص أشقر أو وسط)',
      '1 ملعقة كبيرة هيل (حبهان) مطحون طازج',
      'نصف ملعقة صغيرة زعفران أصلي (اختياري)',
      '3 حبات قرنفل (مسمار) لإضافة عطر دافئ',
    ],
    steps: [
      'ضع الماء في إبريق الغلي (المفواح) على نار متوسطة حتى يصل لمرحلة الغليان.',
      'اخفض النار تماماً وأضف البن العربي المطحون مع التحريك بهدوء حتى يمتزج.',
      'اترك القهوة تغلي على نار هادئة جداً لمدة 12 إلى 15 دقيقة حتى تنضج وتأخذ لونها الذهبي.',
      'ارفع الإبريق عن النار واتركه جانباً لمدة دقيقتين حتى يترسب تفل القهوة في القاع.',
      'ضع الهيل المطحون والزعفران والقرنفل داخل الدلة النظيفة.',
      'اسكب القهوة الصافية من الإبريق إلى الدلة بهدوء مع إبقاء الرواسب في الأسفل.',
      'أغلق غطاء الدلة واتركها دقيقتين لتتجانس نكهة الهيل والزعفران قبل التقديم.',
    ],
    baristaTip:
        'لا تغلِ الهيل على النار مباشرة مع القهوة لأن الحرارة العالية تُفقد الهيل زيوته العطرية وتجعله مائلًا للمرارة.',
  ),
  CoffeeRecipe(
    id: 'turkish_coffee',
    name: 'القهوة التركية بالرغوة',
    englishName: 'Turkish Coffee',
    category: 'القهوة العربية',
    prepTime: '5 دقائق',
    timerSeconds: 180,
    difficulty: 'سهل',
    ratio: '2 ملعقة صغيرة بن / فنجان ماء',
    description:
        'قهوة غنية ذات قوام كثيف ورغوة مخملية تُحضّر ببطء في الركوة (الكنكة).',
    icon: Icons.coffee,
    badgeColor: const Color(0xFF6F4E37),
    ingredients: [
      '1 فنجان (70 مل) ماء بارد نقي',
      '2 ملعقة صغيرة ممتلئة بن تركي مطحون ناعم جداً',
      'سكر حسب الرغبة (سادة، وسط، أو حلو)',
      'رشة هيل ناعم (اختياري)',
    ],
    steps: [
      'اسكب الماء البارد في الركوة النحاسية أو الفولاذية.',
      'أضف البن التركي والسكر وحركهما جيداً على البارد حتى يذوب البن تماماً.',
      'ضع الركوة على أقل شعلة نار متوفرة لديك وتجنب التحريك بعد وضعها على النار.',
      'راقب ارتفاع الرغوة الذهبية على الأطراف؛ وقبل أن تفور القهوة ارفعها عن النار.',
      'اسكب القهوة ببطء في الفنجان من حافة منخفضة للحفاظ على طبقة الرغوة الكثيفة.',
    ],
    baristaTip:
        'استخدام الماء البارد في البداية يبطئ عملية التسخين مما يمنح البن وقتاً أطول لاستخلاص النكهة وتكوين رغوة غنية.',
  ),
  CoffeeRecipe(
    id: 'iraqi_jikleetiya',
    name: 'القهوة الجكليتية',
    englishName: 'Creamy Toffee Coffee',
    category: 'القهوة العربية',
    prepTime: '6 دقائق',
    timerSeconds: 240,
    difficulty: 'سهل',
    ratio: 'قوام كريمي بطعم الكراميل',
    description:
        'مشروب قهوة كريمي دافئ بنكهة التوفي والحليب، مثالي لأوقات الاسترخاء والضيافة.',
    icon: Icons.local_cafe,
    badgeColor: const Color(0xFFB07236),
    ingredients: [
      '1 كوب حليب سائل كامل الدسم (أو 3 ملاعق حليب مجفف مذابة في كوب ماء)',
      '1.5 ملعقة صغيرة قهوة سريعة الذوبان',
      '2 حبة جكليت (توفي بالحليب) أو ملعقة كبيرة حليب مكثف محلى',
      'رشة خفيفة من الهيل المطحون',
    ],
    steps: [
      'ضع الحليب السائل في إبريق على نار هادئة.',
      'أضف حبات الجكليت أو الحليب المكثف وحرك باستمرار حتى تذوب تماماً وتمتزج بالحليب.',
      'أضف القهوة سريعة الذوبان ورشة الهيل واستمر بالتحريك حتى تتكون رغوة خفيفة.',
      'ارفعها عن النار قبل الغليان الكامل واسكبها في فنجان التقديم دافئة.',
    ],
    baristaTip:
        'يمكنك خفق المزيج بالمضرب اليدوي الصغير لمدة 10 ثوانٍ قبل السكب للحصول على رغوة كريمية مضاعفة.',
  ),
  CoffeeRecipe(
    id: 'espresso',
    name: 'الإسبريسو',
    englishName: 'Classic Espresso',
    category: 'مشتقات الإسبريسو',
    prepTime: '3 دقائق',
    timerSeconds: 30,
    difficulty: 'متقدم',
    ratio: '18 غرام بن -> 36 مل استخلاص',
    description:
        'أساس جميع مشروبات القهوة المختصة؛ جرعة مركزة تعلوها طبقة كريما ذهبية.',
    icon: Icons.coffee_maker,
    badgeColor: const Color(0xFF3E2219),
    ingredients: [
      '18 غرام بن مختص مطحون بدرجة ناعمة مخصصة للإسبريسو',
      'ماء مفلتر بدرجة حرارة 92 - 94 مئوية',
    ],
    steps: [
      'سخّن مقبض الاستخلاص (البورتافلتر) وجففه جيداً.',
      'ضع 18 غرام من البن المطحون ووزّعه بالتساوي داخل السلة.',
      'اكبس البن (Tamping) بضغط مستقيم ومتوازن لتكوين سطح مستوٍ.',
      'ركّب المقبض في ماكينة الإسبريسو وابدأ الاستخلاص فوراً.',
      'استخلص 36 مل من القهوة خلال 25 إلى 30 ثانية للحصول على توازن مثالي.',
    ],
    baristaTip:
        'إذا نزل الإسبريسو سريعاً (أقل من 20 ثانية) فاجعل الطحنة أنعم، وإذا كان بطيئاً جداً فاجعلها أخشن قليلاً.',
  ),
  CoffeeRecipe(
    id: 'cappuccino',
    name: 'الكابتشينو',
    englishName: 'Cappuccino',
    category: 'مشتقات الإسبريسو',
    prepTime: '5 دقائق',
    timerSeconds: 60,
    difficulty: 'متوسط',
    ratio: 'ثلث إسبريسو + ثلث حليب + ثلث رغوة',
    description:
        'توازن كلاسيكي بين قوة الإسبريسو وحلاوة الحليب المبخر مع طبقة رغوة كثيفة.',
    icon: Icons.local_cafe,
    badgeColor: const Color(0xFF7B4B3A),
    ingredients: [
      '1 شوت إسبريسو (30 مل)',
      '120 مل حليب بارد كامل الدسم',
      'رشة بودرة كاكاو أو قرفة للتزيين (اختياري)',
    ],
    steps: [
      'استخلص شوت الإسبريسو في كوب الكابتشينو الدافئ (سعة 150 - 180 مل).',
      'اسكب الحليب البارد في إبريق التبخير المعدني (البيتشر).',
      'أدخل عصا التبخير تحت سطح الحليب بقليل لإدخال الهواء وتكوين رغوة كثيفة لمدة 5 ثوانٍ.',
      'اخفض العصا قليلاً لتسخين الحليب وتدويره حتى تصل حرارته إلى 60 - 65 درجة مئوية.',
      'اسكب الحليب المبخر مع الرغوة في منتصف كوب الإسبريسو بحركة دائرية.',
    ],
    baristaTip:
        'اطرق إبريق التبخير برفق على الطاولة بعد الانتهاء لإزالة الفقاعات الكبيرة والحصول على رغوة ناعمة.',
  ),
  CoffeeRecipe(
    id: 'caffe_latte',
    name: 'الكافيه لاتيه',
    englishName: 'Caffè Latte',
    category: 'مشتقات الإسبريسو',
    prepTime: '5 دقائق',
    timerSeconds: 60,
    difficulty: 'متوسط',
    ratio: '1 إسبريسو : 4 حليب مبخر',
    description:
        'مشروب ناعم وكريمي يغلب عليه طعم الحليب المبخر مع طبقة رغوة خفيفة للرسم.',
    icon: Icons.local_cafe,
    badgeColor: const Color(0xFFA47148),
    ingredients: [
      '1 أو 2 شوت إسبريسو (30 - 40 مل)',
      '180 مل حليب طازج بارد',
    ],
    steps: [
      'حضّر جرعة الإسبريسو في كوب واسع السعة (220 - 250 مل).',
      'بخّر الحليب البارد بإدخال كمية هواء أقل من الكابتشينو للحصول على قوام مخملي (Microfoam).',
      'حرّك إبريق الحليب بشكل دائري لدمج الرغوة الناعمة مع الحليب السائل.',
      'أمل الكوب قليلاً واسكب الحليب من ارتفاع متوسط ثم اقترب من السطح لإنهاء الصب.',
    ],
    baristaTip:
        'الحليب الطازج كامل الدسم يعطي أفضل حلاوة طبيعية وقوام مثالي للرسم على سطح اللاتيه.',
  ),
  CoffeeRecipe(
    id: 'flat_white',
    name: 'الفلات وايت',
    englishName: 'Flat White',
    category: 'مشتقات الإسبريسو',
    prepTime: '4 دقائق',
    timerSeconds: 45,
    difficulty: 'متوسط',
    ratio: 'دبل ريستريتو + حليب مخملي رقيق',
    description:
        'مشروب أسترالي المنشأ يبرز نكهة القهوة القوية المغلفة بطبقة حليب مخملية رقيقة.',
    icon: Icons.coffee,
    badgeColor: const Color(0xFF5C3A21),
    ingredients: [
      '2 شوت ريستريتو أو دبل إسبريسو مركز (40 مل)',
      '110 مل حليب بارد كامل الدسم',
    ],
    steps: [
      'استخلص دبل شوت إسبريسو مركز في كوب سعته 150 مل.',
      'بخّر الحليب مع إدخال أقل قدر ممكن من الهواء للحصول على رغوة رقيقة جداً ولامعة.',
      'اسكب الحليب مباشرة في منتصف الكوب ليمتزج بعمق مع القهوة ويكوّن سطحاً مستوياً.',
    ],
    baristaTip:
        'الفرق الأساسي بين الفلات وايت واللاتيه هو حجم الكوب الأصغر وتركيز القهوة الأعلى مع طبقة رغوة رقيقة جداً.',
  ),
  CoffeeRecipe(
    id: 'caffe_mocha',
    name: 'الكافيه موكا',
    englishName: 'Caffè Mocha',
    category: 'مشتقات الإسبريسو',
    prepTime: '6 دقائق',
    timerSeconds: 90,
    difficulty: 'سهل',
    ratio: 'إسبريسو + شوكولاتة + حليب',
    description:
        'مزيج رائع لعشاق الشوكولاتة والقهوة يجمع بين مرارة الإسبريسو وحلاوة الكاكاو.',
    icon: Icons.auto_awesome,
    badgeColor: const Color(0xFF4E2A1E),
    ingredients: [
      '1 شوت إسبريسو (30 مل)',
      '1.5 ملعقة كبيرة صوص شوكولاتة داكنة أو 15 غرام شوكولاتة مذابة',
      '160 مل حليب طازج',
      'رشة كاكاو للتزيين',
    ],
    steps: [
      'ضع صوص الشوكولاتة في قاع الكوب.',
      'استخلص شوت الإسبريسو الساخن مباشرة فوق الشوكولاتة وحركهما حتى يتجانسا تماماً.',
      'بخّر الحليب حتى يصبح دافئاً وكريمياً.',
      'اسكب الحليب فوق خليط القهوة والشوكولاتة وزينه برشة كاكاو خفيفة.',
    ],
    baristaTip:
        'استخدام الشوكولاتة الداكنة (نسبة كاكاو 60% فأكثر) يمنحك طعماً متوازناً غير مفرط الحلاوة.',
  ),
  CoffeeRecipe(
    id: 'americano',
    name: 'الأمريكانو',
    englishName: 'Caffè Americano',
    category: 'مشتقات الإسبريسو',
    prepTime: '3 دقائق',
    timerSeconds: 30,
    difficulty: 'سهل',
    ratio: '1 إسبريسو : 3 ماء ساخن',
    description:
        'قهوة سوداء صافية وخفيفة مقارنة بالإسبريسو مع الحفاظ على نكهته الغنية.',
    icon: Icons.coffee_maker,
    badgeColor: const Color(0xFF3A2618),
    ingredients: [
      '1 دبل شوت إسبريسو (40 مل)',
      '120 - 150 مل ماء ساخن بدرجة حرارة 85 - 90 مئوية',
    ],
    steps: [
      'اسكب الماء الساخن أولاً في الكوب.',
      'استخلص دبل شوت الإسبريسو مباشرة فوق الماء الساخن (طريقة اللونغ بلاك) للحفاظ على طبقة الكريما الذهبية.',
      'قدّمه ساخناً بدون إضافات أو مع القليل من الحليب البارد حسب الرغبة.',
    ],
    baristaTip:
        'سكب الإسبريسو فوق الماء الساخن يحافظ على طبقة الكريما الذهبية سليمة على الوجه.',
  ),
  CoffeeRecipe(
    id: 'cold_brew',
    name: 'الكولد برو (التقطير البارد)',
    englishName: 'Cold Brew Coffee',
    category: 'القهوة الباردة',
    prepTime: '1
