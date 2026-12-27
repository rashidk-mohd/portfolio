import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

const ivory = Color(0xFFFBF8EF);
const paper = Color(0xFFFFFDF7);
const green = Color(0xFF12412F);
const ink = Color(0xFF22302A);
const gold = Color(0xFFB08D3C);
const goldText = Color(0xFF80631F);

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: green, surface: ivory),
      scaffoldBackgroundColor: ivory,
    );
    return MaterialApp(
      title: 'Muhammed Rashid K | Portfolio',
      debugShowCheckedModeBanner: false,
      theme: base.copyWith(
        textTheme: GoogleFonts.interTextTheme(base.textTheme)
            .apply(bodyColor: ink, displayColor: ink),
      ),
      home: const HomePage(),
    );
  }
}

TextStyle heading(double size, [Color color = green]) => GoogleFonts.playfairDisplay(
    fontSize: size, fontWeight: FontWeight.w700, color: color, height: 1.2);

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final keys = {
    for (final name in ['About', 'What I do', 'Experience', 'Work', 'Contact'])
      name: GlobalKey()
  };

  void goTo(String name) {
    Scrollable.ensureVisible(keys[name]!.currentContext!,
        duration: const Duration(milliseconds: 500), curve: Curves.easeInOut);
  }

  @override
  Widget build(BuildContext context) {
    final mobile = MediaQuery.sizeOf(context).width < 760;
    return Scaffold(
      body: SafeArea(
        child: Column(children: [
          menu(),
          Expanded(
            child: SingleChildScrollView(
              child: SelectionArea(
                child: Column(children: [
                  band(green, hero(mobile), mobile),
                  band(paper, numbers(mobile), mobile, pad: 30),
                  section('About', 'About me', about(), mobile),
                  section('What I do', 'What I do', skills(mobile), mobile, color: paper),
                  section('Experience', 'Experience', experience(mobile), mobile),
                  section('Work', 'Selected work', work(mobile), mobile, color: paper),
                  section('Contact', 'Get in touch', contact(), mobile, color: green),
                ]),
              ),
            ),
          ),
        ]),
      ),
    );
  }

  Widget menu() => Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
            color: green,
            border: Border(bottom: BorderSide(color: gold.withValues(alpha: 0.35)))),
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text('Muhammed Rashid K', style: heading(19, ivory)),
            Wrap(children: [
              for (final name in keys.keys)
                TextButton(
                  onPressed: () => goTo(name),
                  style: TextButton.styleFrom(foregroundColor: ivory),
                  child: Text(name),
                ),
            ]),
          ],
        ),
      );

  Widget band(Color color, Widget child, bool mobile, {double? pad}) => Container(
        width: double.infinity,
        color: color,
        padding: EdgeInsets.symmetric(
            horizontal: 22, vertical: pad ?? (mobile ? 48 : 80)),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1000),
            child: SizedBox(width: double.infinity, child: child),
          ),
        ),
      );

  Widget section(String id, String title, Widget child, bool mobile,
          {Color color = ivory}) =>
      KeyedSubtree(
        key: keys[id],
        child: band(
          color,
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: heading(mobile ? 30 : 38, color == green ? ivory : green)),
            const SizedBox(height: 12),
            Container(width: 56, height: 3, color: gold),
            const SizedBox(height: 32),
            child,
          ]),
          mobile,
        ),
      );

  Widget hero(bool mobile) {
    const arch = BorderRadius.vertical(
        top: Radius.circular(160), bottom: Radius.circular(12));
    final photo = Container(
      width: mobile ? 220 : 300,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
          borderRadius: arch, border: Border.all(color: gold, width: 1.5)),
      child: ClipRRect(
        borderRadius: arch,
        child: AspectRatio(
          aspectRatio: 0.77,
          child: Image.asset('assets/photo.png',
              fit: BoxFit.cover,
              filterQuality: FilterQuality.high,
              semanticLabel: 'Portrait of Muhammed Rashid K'),
        ),
      ),
    );
    final intro = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Muhammed\nRashid K', style: heading(mobile ? 44 : 72, ivory)),
      const SizedBox(height: 18),
      const Text('Document Controller and Project Coordinator',
          style: TextStyle(color: Color(0xFFD9BC73), fontSize: 19, fontWeight: FontWeight.w600)),
      const SizedBox(height: 16),
      ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 500),
        child: const Text(
            'I keep project documents and insurance records organised and traceable, '
            'and help teams deliver on schedule. My background covers hospital '
            'administration and software development with Flutter.',
            style: TextStyle(color: ivory, fontSize: 16, height: 1.7)),
      ),
      const SizedBox(height: 28),
      FilledButton(
        onPressed: () => goTo('Contact'),
        style: FilledButton.styleFrom(
            backgroundColor: gold,
            foregroundColor: const Color(0xFF0B261B),
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20)),
        child: const Text('Get in touch', style: TextStyle(fontWeight: FontWeight.w600)),
      ),
    ]);
    return mobile
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [Center(child: photo), const SizedBox(height: 32), intro])
        : Row(children: [Expanded(child: intro), const SizedBox(width: 40), photo]);
  }

  // Rows of equal-height items.
  Widget grid(int columns, List<Widget> items) => Column(children: [
        for (var i = 0; i < items.length; i += columns)
          Padding(
            padding: const EdgeInsets.only(bottom: 18),
            child: IntrinsicHeight(
              child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                for (var j = 0; j < columns; j++) ...[
                  if (j > 0) const SizedBox(width: 18),
                  Expanded(child: i + j < items.length ? items[i + j] : const SizedBox()),
                ]
              ]),
            ),
          ),
      ]);

  Widget numbers(bool mobile) => grid(mobile ? 2 : 4, [
        for (final n in const [
          ['6+', 'years of experience'],
          ['3', 'sectors: healthcare, fintech, e-learning'],
          ['3', 'organisations'],
          ['2023', 'Employee of the Quarter'],
        ])
          Column(children: [
            Text(n[0], style: heading(42)),
            Text(n[1], textAlign: TextAlign.center),
          ]),
      ]);

  Widget about() => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: const Text(
              'I am a document controller, project coordinator and IT professional '
              'based in Jeddah. I currently work in a hospital, handling insurance '
              'operations and documentation. Before that I managed document control '
              'for a software project and coordinated the delivery of healthcare and '
              'e-learning applications.',
              style: TextStyle(fontSize: 17, height: 1.8)),
        ),
        const SizedBox(height: 24),
        chips(['English: professional', 'Malayalam: native', 'Arabic: basic', 'Nationality: Indian', 'Iqama: transferable']),
      ]);

  Widget chips(List<String> items) => Wrap(spacing: 10, runSpacing: 10, children: [
        for (final item in items)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            decoration: BoxDecoration(
                color: ivory,
                border: Border.all(color: gold.withValues(alpha: 0.6)),
                borderRadius: BorderRadius.circular(30)),
            child: Text(item, style: const TextStyle(color: green, fontSize: 13)),
          ),
      ]);

  Widget card(String title, String body, {IconData? icon, String? role}) => HoverCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (icon != null) ...[
            CircleAvatar(radius: 24, backgroundColor: green, child: Icon(icon, color: ivory)),
            const SizedBox(height: 18),
          ],
          Text(title, style: heading(22)),
          if (role != null) ...[
            const SizedBox(height: 6),
            Text(role, style: const TextStyle(color: goldText, fontWeight: FontWeight.w600)),
          ],
          const SizedBox(height: 10),
          Text(body, style: const TextStyle(height: 1.7)),
        ]),
      );

  Widget skills(bool mobile) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        grid(mobile ? 1 : 2, [
          card('Document control', 'Numbering, revision and version control, registers, transmittals, filing and archiving for audit readiness.', icon: Icons.folder_copy_outlined),
          card('Project coordination', 'Sprint and release planning, schedules and milestones, risk and scope management, status reporting.', icon: Icons.event_note_outlined),
          card('Insurance coordination', 'Eligibility checks, approvals and pre-authorisations, claim submission and tracking.', icon: Icons.health_and_safety_outlined),
          card('App development', 'Web and mobile applications built with Flutter, Firebase and Django.', icon: Icons.phone_iphone_outlined),
        ]),
        const SizedBox(height: 14),
        chips('Jira,Primavera P6,MS Project,Trello,Asana,Confluence,Microsoft Teams,Slack,Excel,Aconex,SharePoint,Documentum,WASEEL,MyClinic,Flutter,Dart,Python,Django,Firebase,PostgreSQL,Git,Postman'.split(',')),
      ]);

  Widget experience(bool mobile) => Column(children: [
        job(mobile, 'Oct 2025 – Present', 'Document Controller cum Insurance Coordinator', 'Badr Al Thamam Hospital, Jeddah',
            '• Submit and track insurance claims through WASEEL\n• Verify eligibility and process approvals and pre-authorisations\n• Maintain patient records and insurance documents in WASEEL and MyClinic'),
        job(mobile, 'Jun 2024 – Jan 2025', 'Document Controller', 'Seclob Technologies, Kozhikode, India',
            '• Managed numbering, revision status and version control\n• Maintained document registers, change logs and release records\n• Tracked documents between development teams and stakeholders'),
        job(mobile, 'Apr 2022 – Jun 2024', 'Project Coordinator', 'Novizco Infotech, Kakkanad, India',
            '• Managed end-to-end delivery of healthcare and e-learning applications\n• Planned sprints in Jira; kept schedules in MS Project and Primavera P6\n• Handled client communication, risks and scope changes\n• Employee of the Quarter (2023); customer appreciation for on-time delivery (2024)'),
      ]);

  Widget job(bool mobile, String dates, String title, String place, String points) {
    final date = Text(dates, style: heading(18, goldText));
    final detail = HoverCard(child: card2(title, place, points));
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: mobile
          ? Column(crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [date, const SizedBox(height: 8), detail])
          : Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              SizedBox(width: 220, child: Padding(padding: const EdgeInsets.only(top: 24), child: date)),
              Expanded(child: detail),
            ]),
    );
  }

  Widget card2(String title, String place, String points) =>
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: heading(21)),
        const SizedBox(height: 4),
        Text(place, style: const TextStyle(color: goldText, fontWeight: FontWeight.w600)),
        const SizedBox(height: 12),
        Text(points, style: const TextStyle(height: 1.8)),
      ]);

  Widget work(bool mobile) => grid(mobile ? 1 : 3, [
        card('Therapy practice data app', 'A practice management app for a US project, with data collection tools and offline/online sync, using MVVM and Provider.', role: 'Flutter Lead Developer', icon: Icons.sync),
        card('Healthcare mobile app', 'A mobile app for a Canadian healthcare project, using MVVM, Provider and Firebase push notifications.', role: 'Flutter Developer', icon: Icons.medical_services_outlined),
        card('Social rewards app', 'Social media app with real-time messaging, cryptocurrency rewards and Web3 wallet integration.', role: 'Flutter Lead Developer', icon: Icons.forum_outlined),
      ]);

  Widget contact() => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Wrap(spacing: 14, runSpacing: 14, children: [
          link(Icons.mail_outline, 'rashidmhdk@gmail.com', 'mailto:rashidmhdk@gmail.com'),
          link(Icons.call_outlined, '+966 53 216 7287', 'tel:+966532167287'),
          link(Icons.link, 'LinkedIn', 'https://www.linkedin.com/in/muhammed-rashid-k-3788b5244/'),
        ]),
        const SizedBox(height: 24),
        const Text('Jeddah, Saudi Arabia',
            style: TextStyle(color: ivory, height: 1.8)),
      ]);

  Widget link(IconData icon, String label, String url) => OutlinedButton.icon(
        onPressed: () => launchUrl(Uri.parse(url)),
        icon: Icon(icon),
        label: Text(label),
        style: OutlinedButton.styleFrom(
            foregroundColor: ivory,
            side: const BorderSide(color: gold),
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18)),
      );
}

class HoverCard extends StatefulWidget {
  const HoverCard({super.key, required this.child});
  final Widget child;

  @override
  State<HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<HoverCard> {
  bool hover = false;

  @override
  Widget build(BuildContext context) => MouseRegion(
        onEnter: (_) => setState(() => hover = true),
        onExit: (_) => setState(() => hover = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: double.infinity,
          transform: Matrix4.translationValues(0, hover ? -4 : 0, 0),
          padding: const EdgeInsets.all(26),
          decoration: BoxDecoration(
            color: ivory,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: hover ? gold : gold.withValues(alpha: 0.25)),
            boxShadow: [
              BoxShadow(
                  color: green.withValues(alpha: hover ? 0.14 : 0.05),
                  blurRadius: hover ? 28 : 14,
                  offset: const Offset(0, 8)),
            ],
          ),
          child: widget.child,
        ),
      );
}
