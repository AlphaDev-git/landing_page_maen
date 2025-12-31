import 'package:flutter/material.dart';

class LandingPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _LandingPage();
  }
}

class _LandingPage extends State<LandingPage> {
  final ScrollController _scrollController = ScrollController();

  // GlobalKeys for Smooth Scrolling
  final GlobalKey _homeKey = GlobalKey();
  final GlobalKey _offersKey = GlobalKey();
  final GlobalKey _featuresKey = GlobalKey();
  final GlobalKey _faqKey = GlobalKey();
  final GlobalKey _footerKey = GlobalKey();

  // --- Original Data Lists ---
  final List<String> fIcons = [
    "assets/11.png", "assets/22.png", "assets/33.png",
    "assets/44.png", "assets/55.png", "assets/66.png",
  ];

  final List<String> subs = [
    "معلمون متخصصون \nومجازون بالسند المتصل \nإلى رسول الله ﷺ",
    "تصحيح فوري بالصوت والصورة، ومتابعة يومية لأدائك المتقن.",
    "برامج حفظ وتثبيت متدرجة خطط مخصصة تناسب مستواك وهدفك",
    "متابعة شاملة للأهل تقارير مفصلة تقدم أداء الأطفال ومدى تقدمهم",
    "مشاركة عائلية اشتراك واحد للأسرة: لتتابع تقدم أطفالك وتشاركهم رحلة الحفظ",
    "مرونة كاملة في الأوقات اختر الوقت الذي يناسبك وتعلم بأي مكان",
  ];

  void _scrollToSection(GlobalKey key) {
    if (key.currentContext == null) return;
    Scrollable.ensureVisible(
      key.currentContext!,
      duration: const Duration(seconds: 1),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 900;
        double horizontalPadding = constraints.maxWidth > 1200
            ? constraints.maxWidth * 0.12
            : 20.0;

        return Scaffold(
          backgroundColor: Colors.white,
          drawer: isMobile ? _buildDrawer() : null,
          body: Stack(
            children: [
              SingleChildScrollView(
                controller: _scrollController,
                child: Column(
                  children: [
                    const SizedBox(height: 80), // Offset for sticky nav
                    Container(key: _homeKey, child: _buildHeroSection(constraints, horizontalPadding, isMobile)),
                    const SizedBox(height: 80),
                    Container(key: _offersKey, child: _buildOffersSection(horizontalPadding)),
                    const SizedBox(height: 80),
                    Container(key: _featuresKey, child: _buildFeaturesSection(horizontalPadding, isMobile)),
                    const SizedBox(height: 15),
                    Image.asset("assets/under.png"),
                    const SizedBox(height: 80),
                    _feedback(horizontalPadding, isMobile),
                    const SizedBox(height: 80),
                    _start(horizontalPadding, isMobile),
                    const SizedBox(height: 80),
                    Container(key: _faqKey, child: _buildFAQSection(horizontalPadding)),
                    const SizedBox(height: 80),
                    Container(key: _footerKey, child: _buildFooter(horizontalPadding)),
                  ],
                ),
              ),
              _buildNavbar(horizontalPadding, isMobile),
            ],
          ),
        );
      },
    );
  }

  // --- 1. Navbar ---
  Widget _buildNavbar(double padding, bool isMobile) {
    return Container(
      height: 80,
      width: double.infinity,
      color: Colors.white.withOpacity(0.95),
      padding: EdgeInsets.symmetric(horizontal: padding),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ElevatedButton(
            onPressed: () => _scrollToSection(_footerKey),
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1E3A5F)),
            child: const Text("حمل الآن", style: TextStyle(color: Colors.white)),
          ),
          if (!isMobile)
            Row(
              children: [
                _navItem("تواصل معنا", onTap: () => _scrollToSection(_footerKey)),
                _navItem("الأسئلة", onTap: () => _scrollToSection(_faqKey)),
                _navItem("المميزات", onTap: () => _scrollToSection(_featuresKey)),
                _navItem("العروض", onTap: () => _scrollToSection(_offersKey)),
                _navItem("الرئيسية", isSelected: true, onTap: () => _scrollToSection(_homeKey)),
                const SizedBox(width: 20),
                Image.asset("assets/logo.png", height: 40),
              ],
            )
          else
            Builder(builder: (context) => IconButton(
              icon: const Icon(Icons.menu, color: Color(0xFF03304D)),
              onPressed: () => Scaffold.of(context).openDrawer(),
            )),
        ],
      ),
    );
  }

  // --- 2. Hero Section ---
  Widget _buildHeroSection(BoxConstraints constraints, double padding, bool isMobile) {
    return Stack(
      children: [
        Container(
          height: isMobile ? 600 : constraints.maxHeight * 0.9,
          width: double.infinity,
          child: Image.asset('assets/family.png', fit: BoxFit.cover, opacity: const AlwaysStoppedAnimation(0.6)),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: padding),
          child: Column(
            children: [
              const SizedBox(height: 40),
              Text("معين رفيقك في رحلتك مع القرآن إلى الإتقان",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: isMobile ? 24 : 36, fontWeight: FontWeight.bold, color: const Color(0xFF1E3A5F))),
              const Text("اجعل رحلتك مع القرآن نوراً في قلبك وطمأنينة في حياتك.. لك ولكل أفراد أسرتك",
                  textAlign: TextAlign.center, style: TextStyle(fontSize: 16, color: Colors.black54)),
              const SizedBox(height: 30),
              Wrap(
                spacing: 20,
                runSpacing: 20,
                alignment: WrapAlignment.center,
                children: [
                  Image.asset('assets/first_iphone.png', height: isMobile ? 300 : 450),
                  Image.asset('assets/secound.png', height: isMobile ? 300 : 450),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/appstore.png', height: 40),
                  const SizedBox(width: 20),
                  Image.asset('assets/googleplay.png', height: 40),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  // --- 3. Offers Section ---
  Widget _buildOffersSection(double padding) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: padding),
      child: Column(
        children: [
          const Text("العروض", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF03304D))),
          const Text("عروض جاهزة لمساعدتك تبدأ بسرعة", style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 40),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            alignment: WrapAlignment.center,
            children: [
              _offerCard("المعلم سعيد العسيري", "assets/saed.png"),
              _offerCard("المعلمة فاطمة الجابري", "assets/fatma.png"),
              _offerCard("المعلم أحمد بن محمود", "assets/ahmed.png"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _offerCard(String name, String image) {
    return Container(
      width: 300,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade200), borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Image.asset(image, fit: BoxFit.cover),
          const SizedBox(height: 10),
          Text(name, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF03304D))),
          const Text("معلم تحفيظ القرآن الكريم", style: TextStyle(fontSize: 12, color: Colors.grey)),
          const SizedBox(height: 10),
          const Text("مناقشات أسبوعية مع المعلّم", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0xFF03304D))),
          const Text("اختبارات تقييمية دورية", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0xFF03304D))),
          const Text("ورش عمل لمخارج الحروف", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0xFF03304D))),
          const Text("تقنيات التجويد الحديثة", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0xFF03304D))),
          const SizedBox(height: 10),
          const Text("رسوم البرنامج: ٥٠ ريال"),
          const SizedBox(height: 10),
          Center(child: ElevatedButton(onPressed: () {}, child: const Text("أحجز الجلسة"))),
        ],
      ),
    );
  }

  // --- 4. Features Section ---
  Widget _buildFeaturesSection(double padding, bool isMobile) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: padding),
      child: Column(
        children: [
          const Text("المميزات", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF03304D))),
          const Text("ما الذي يميز معين؟", style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 40),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isMobile ? 1 : 3,
              childAspectRatio: isMobile ? 2.0 : 1.5,
              mainAxisSpacing: 20,
              crossAxisSpacing: 20,
            ),
            itemCount: 6,
            itemBuilder: (context, index) => Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(border: Border.all(color: Colors.blueGrey.shade100), borderRadius: BorderRadius.circular(10)),
              child: Column(
                children: [
                  Image.asset(fIcons[index]),
                  const SizedBox(height: 10),
                  Text(subs[index], textAlign: TextAlign.center, style: const TextStyle(fontSize: 12, color: Color(0xFF03304D))),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- 5. Feedback Section ---
  Widget _feedback(double padding, bool isMobile) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: padding),
      child: Stack(
        children: [
          Image.asset("assets/5.png"),
          Column(
            children: [
              const Text("آراء العملاء", style: TextStyle(fontSize: 30, color: Color(0xFF03304D), fontWeight: FontWeight.bold)),
              const Text("هكذا يؤثر القرآن في القلوب", style: TextStyle(fontSize: 15, color: Colors.grey)),
              const SizedBox(height: 20),
              Flex(
                direction: isMobile ? Axis.vertical : Axis.horizontal,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset("assets/1.png", height: 60),
                      Image.asset("assets/3.png", height: 100),
                      Image.asset("assets/2.png", height: 60),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Column(
                    crossAxisAlignment: isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.end,
                    children: [
                      const Text("محمد السيد", style: TextStyle(color: Color(0xFF03304D), fontSize: 40, fontWeight: FontWeight.bold)),
                      const Text("طالب في الازهر - مصري", style: TextStyle(color: Color(0xFF03304D))),
                      const SizedBox(height: 10),
                      const Text(
                        "التصحيح الفوري للتلاوة جعلني أتقن التجويد. \nالأخطاء التي لم ألحظها اكتشفتها مع معلمي",
                        textAlign: TextAlign.right,
                        style: TextStyle(color: Color(0xFF03304D)),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          )
        ],
      ),
    );
  }

  // --- 6. Start Steps Section ---
  Widget _start(double padding, bool isMobile) {
    return Column(
      children: [
        const Text("ابدأ معنا بخطوات بسيطة", style: TextStyle(fontSize: 30, color: Color(0xFF03304D))),
        const Text("ابدأ طريق حفظك للقران الكريم في خطوات بسيطة", style: TextStyle(color: Colors.grey)),
        const SizedBox(height: 40),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: padding),
          child: isMobile
              ? Column(children: _buildStepList(isMobile))
              : Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: _buildStepList(isMobile)),
        )
      ],
    );
  }

  List<Widget> _buildStepList(bool isMobile) {
    var steps = [
      {"img": "assets/iphone1.png", "txt": "اختر هدفًا يناسب وقتك… المهم أن تبدأ"},
      {"img": "assets/iphone2.png", "txt": "سجّل حسابك بسهولة في ثوانٍ"},
      {"img": "assets/iphone3.png", "txt": "اختر البرنامج الذي يساعدك على تحقيق هدفك بسهولة."},
      {"img": "assets/iphone4.png", "txt": "ابدأ هدفك مع معلمك، واجعل رحلتك في الحفظ أسهل"},
    ];
    return List.generate(steps.length, (index) => Column(
      children: [
        Image.asset(steps[index]["img"]!, height: 250),
        Text(steps[index]["txt"]!, textAlign: TextAlign.center, style: const TextStyle(color: Color(0xFF03304D), fontSize: 12)),
        if (isMobile && index < steps.length - 1) const SizedBox(height: 40),
      ],
    ));
  }

  // --- 7. FAQ Section ---
  Widget _buildFAQSection(double padding) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: padding, vertical: 40),
      color: Colors.grey.shade50,
      child: Column(
        children: [
          const Text("الأسئلة الشائعة", style: TextStyle(fontSize: 38, fontWeight: FontWeight.bold, color: Color(0xFF03304D))),
          const SizedBox(height: 30),
          _faqTile("هل المعلمون مجازون بالفعل؟", "نعم، جميع المعلمين في معين مجازون ومرخصون ويتم التحقق من شهاداتهم."),
          _faqTile("كيف اتابع تقدم طفلي؟", "يمكنك الدخول إلى لوحة الأهل لمتابعة الجلسات والتقدم اليومي والتقارير المفصلة."),
          _faqTile("هل يمكنني الغاء الاشتراك في اي وقت", "نعم، يمكنك إلغاء الاشتراك من إعدادات الحساب في أي وقت."),
          _faqTile("هل يمكنني تجربة التطبيق قبل الاشتراك؟", "نعم، نحمي المستخدمين بجلسة تجريبية مجانية قبل الاشتراك.")
        ],
      ),
    );
  }

  // --- Helper Widgets ---
  Widget _navItem(String title, {bool isSelected = false, VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Text(title, style: TextStyle(color: isSelected ? const Color(0xFFB8860B) : Colors.black54, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
      ),
    );
  }

  Widget _faqTile(String question, String ans) {
    return Card(
      color: Colors.white,
      child: ExpansionTile(
        title: Text(question, textAlign: TextAlign.right, style: const TextStyle(fontSize: 14)),
        children: [Padding(padding: const EdgeInsets.all(16), child: Text(ans, textAlign: TextAlign.right))],
      ),
    );
  }

  Widget _buildFooter(double padding) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: padding, vertical: 60),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("support@maeen.app", style: TextStyle(color: Colors.grey)),
              const Text("معين.. حيث يزهر قلبك بكتاب الله", style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFB8860B))),
            ],
          ),
          const Divider(),
          const Text("جميع الحقوق محفوظة © ٢٠٢٥ معين | شركة أثر", style: TextStyle(color: Colors.grey, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(child: Center(child: Text("معين", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)))),
          ListTile(title: const Text("الرئيسية", textAlign: TextAlign.right), onTap: () { Navigator.pop(context); _scrollToSection(_homeKey); }),
          ListTile(title: const Text("العروض", textAlign: TextAlign.right), onTap: () { Navigator.pop(context); _scrollToSection(_offersKey); }),
          ListTile(title: const Text("المميزات", textAlign: TextAlign.right), onTap: () { Navigator.pop(context); _scrollToSection(_featuresKey); }),
          ListTile(title: const Text("الأسئلة", textAlign: TextAlign.right), onTap: () { Navigator.pop(context); _scrollToSection(_faqKey); }),
        ],
      ),
    );
  }
}