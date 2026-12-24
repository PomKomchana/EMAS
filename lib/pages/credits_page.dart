import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../shared/constants/emas_colors.dart';
import '../shared/l10n/app_language.dart';
import '../shared/widgets/motion.dart';

/// One team member. Role and work are Thai text, shown through tr(). [_Member]
class _Member {
  const _Member({
    required this.github,
    required this.role,
    required this.mainWork,
    required this.otherWork,
  });
  final String github;
  final String role;

  /// Shown first, in bold
  final List<String> mainWork;
  final List<String> otherWork;
}

/// ============================== [Data] ==============================
/// Same team and roles as in the README [_members]
const _members = [
  _Member(
    github: 'PomKomchana',
    role: 'หัวหน้าทีมพัฒนา',
    mainWork: [
      'กำหนดทิศทางการพัฒนาแอป',
      'ตั้งค่า Firebase และฐานข้อมูล',
      'แดชบอร์ดแอดมินและกราฟ',
      'ฟอร์มแจ้งปัญหาและการปักหมุด',
    ],
    otherWork: [
      'จัดการรายการแจ้งปัญหา',
      'หน้ารายการและรายละเอียด',
      'โหมดแผนที่',
      'แผนที่หน้าหลัก',
      'ตรวจจับอาคารจากพิกัด',
      'ข้อมูลขอบเขตอาคาร',
      'สมัครสมาชิก',
      'ระบบประกาศ',
      'UI/UX',
    ],
  ),
  _Member(
    github: 'yuy02',
    role: 'นักพัฒนา',
    mainWork: [
      'หน้าหลักและเมนู',
      'หมุดรายการแจ้งและหน้าต่างรายละเอียด',
      'ระบบแจ้งเตือน (Cloud Functions)',
    ],
    otherWork: [
      'แผนที่หน้าหลัก',
      'เข้าสู่ระบบ',
      'ระบบประกาศ',
      'ซูมรูปภาพ',
      'เบอร์ฉุกเฉิน',
      'แก้ไขโปรไฟล์',
      'หน้าโหลด',
      'UI/UX',
    ],
  ),
  _Member(
    github: 'kearttisak54-cpu',
    role: 'ผู้จัดการโครงการ',
    mainWork: [
      'ไอเดียเริ่มต้นของโปรเจกต์',
      'ระบบแอดมินเวอร์ชันแรก',
    ],
    otherWork: [
      'หน้าเข้าสู่ระบบเวอร์ชันแรก',
      'เอกสาร',
      'สไลด์นำเสนอ',
      'UI/UX',
    ],
  ),
  _Member(
    github: 'praewatankun9012-bit',
    role: 'ออกแบบ UI/UX และเอกสาร',
    mainWork: [
      'ออกแบบโลโก้ EMAS',
      'เล่มรายงานวิจัย (ผู้จัดทำหลัก)',
    ],
    otherWork: [
      'หน้าโปรไฟล์เวอร์ชันแรก',
      'เอกสาร',
      'สไลด์นำเสนอ',
      'UI/UX',
    ],
  ),
];

/// About the app: version, project and the team that made it [CreditsPage]
class CreditsPage extends StatelessWidget {
  const CreditsPage({super.key});

  /// ============================== [Logic] ==============================
  Future<void> _openGithub(BuildContext context, String path) async {
    final messenger = ScaffoldMessenger.of(context);
    var opened = false;
    try {
      opened = await launchUrl(
        Uri.parse('https://github.com/$path'),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {}

    if (!opened) {
      messenger.showSnackBar(SnackBar(content: Text(tr('เปิดลิงก์ไม่ได้'))));
    }
  }

  /// ============================== [Build] ==============================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: emasColor,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: Text(
          tr('ผู้จัดทำแอป'),
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            FadeSlideIn(child: _buildAppCard()),
            const SizedBox(height: 24),
            Text(
              tr('ทีมผู้พัฒนา'),
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            for (final (i, member) in _members.indexed)
              FadeSlideIn(index: i + 1, child: _buildMemberCard(context, member)),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: emasColorDarker,
                side: const BorderSide(color: emasColor),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              icon: const Icon(Icons.code_rounded, size: 20),
              label: Text(tr('ดูซอร์สโค้ดบน GitHub')),
              onPressed: () => _openGithub(context, 'PomKomchana/EMAS'),
            ),
            const SizedBox(height: 20),
            Text(
              tr('พัฒนาด้วย Flutter และ Firebase'),
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12, color: Color(0xFF777777)),
            ),
          ],
        ),
      ),
    );
  }

  /// ============================== [Widgets] ==============================
  /// Logo, version and what the project is [_buildAppCard]
  Widget _buildAppCard() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          // The logo file has wide empty margins, so show only its middle part
          ClipRect(
            child: Align(
              heightFactor: 0.3,
              alignment: const Alignment(0, -0.107),
              child: Image.asset('assets/images/emas_logo.png', width: 280),
            ),
          ),
          const SizedBox(height: 8),
          const AppVersionText(),
          const SizedBox(height: 14),
          Text(
            tr('แอปแจ้งและติดตามปัญหาอาคารสถานที่ภายในมหาวิทยาลัย'),
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 14, height: 1.5),
          ),
          const SizedBox(height: 4),
          Text(
            tr('โปรเจกต์ทีมตอนเรียนชั้นปีที่ 1 วิศวกรรมคอมพิวเตอร์'),
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 13, height: 1.5, color: Color(0xFF777777)),
          ),
        ],
      ),
    );
  }

  /// Role, GitHub name and work of one member. Tap opens their GitHub. [_buildMemberCard]
  Widget _buildMemberCard(BuildContext context, _Member member) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => _openGithub(context, member.github),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '@${member.github}',
                        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        tr(member.role),
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: emasColorDarker,
                        ),
                      ),
                      const SizedBox(height: 6),
                      _buildWorkText(member),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                const Icon(Icons.open_in_new_rounded, size: 18, color: Color(0xFFBBBBBB)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// All work as one sentence, with the main work in bold [_buildWorkText]
  Widget _buildWorkText(_Member member) {
    final main = member.mainWork.map(tr).join(', ');
    final other = member.otherWork.map(tr).join(', ');

    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: main[0].toUpperCase() + main.substring(1),
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              color: Color(0xFF333333),
            ),
          ),
          TextSpan(text: ', $other'),
        ],
      ),
      style: const TextStyle(fontSize: 13, height: 1.5, color: Color(0xFF666666)),
    );
  }
}

/// "Version 1.1.0", read from the installed app (set in pubspec.yaml) [AppVersionText]
class AppVersionText extends StatefulWidget {
  const AppVersionText({super.key});

  @override
  State<AppVersionText> createState() => _AppVersionTextState();
}

class _AppVersionTextState extends State<AppVersionText> {
  String? _version;

  @override
  void initState() {
    super.initState();
    _loadVersion();
  }

  Future<void> _loadVersion() async {
    try {
      final info = await PackageInfo.fromPlatform();
      if (mounted) setState(() => _version = info.version);
    } catch (e) {
      debugPrint('Load app version error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final version = _version;
    return Text(
      version == null ? '' : tr('เวอร์ชัน {0}', [version]),
      style: const TextStyle(fontSize: 13, color: Color(0xFF777777)),
    );
  }
}
