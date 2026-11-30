import 'package:material_ui/material_ui.dart';

void main() => runApp(const UngDung());

const mauNen = Color(0xFFF8FAFC);
const mauToi = Color(0xFF0F172A);
const mauXam = Color(0xFF64748B);
const mauChu = Color(0xFF334155);
const mauVien = Color(0xFFE2E8F0);
const mauNhat = Color(0xFFF1F5F9);

BoxDecoration kieuThe(double boGoc) => BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.circular(boGoc),
  border: Border.all(color: mauNhat),
  boxShadow: const [
    BoxShadow(color: Color(0x0D0F172A), blurRadius: 12, offset: Offset(0, 4)),
  ],
);

class TieuDeMuc extends StatelessWidget {
  const TieuDeMuc(this.noiDung, {super.key});
  final String noiDung;

  @override
  Widget build(BuildContext context) {
    return Text(
      noiDung,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: mauToi,
        height: 21 / 18,
      ),
    );
  }
}

class NutVuong extends StatelessWidget {
  const NutVuong({super.key, required this.bieuTuong});
  final IconData bieuTuong;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: mauVien),
      ),
      child: Icon(bieuTuong, size: 20, color: mauToi),
    );
  }
}

class MucThongKe extends StatelessWidget {
  const MucThongKe(this.giaTri, this.nhan, {super.key});
  final String giaTri, nhan;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            giaTri,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: mauToi,
              height: 24 / 20,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            nhan,
            style: const TextStyle(fontSize: 13, color: mauXam, height: 15 / 13),
          ),
        ],
      ),
    );
  }
}

class ThanhKyNang extends StatelessWidget {
  const ThanhKyNang(this.bieuTuong, this.nhan, this.mauNenChip, this.mauChuChip,
      {super.key});
  final IconData bieuTuong;
  final String nhan;
  final Color mauNenChip, mauChuChip;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 32,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: mauNenChip,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(bieuTuong, size: 16, color: mauChuChip),
          const SizedBox(width: 6),
          Text(
            nhan,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: mauChuChip,
              height: 16 / 13,
            ),
          ),
        ],
      ),
    );
  }
}

class TheDuAn extends StatelessWidget {
  const TheDuAn(this.duongDanAnh, this.tieuDe, this.moTa, {super.key});
  final String duongDanAnh, tieuDe, moTa;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 145,
      clipBehavior: Clip.antiAlias,
      decoration: kieuThe(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Image.asset(
              duongDanAnh,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tieuDe,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: mauToi,
                    height: 16 / 14,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  moTa,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    color: mauXam,
                    height: 16 / 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class DongLienHe extends StatelessWidget {
  const DongLienHe(this.bieuTuong, this.noiDung, {this.inDam = false, super.key});
  final IconData bieuTuong;
  final String noiDung;
  final bool inDam;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 62,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: mauNhat,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(bieuTuong, size: 20, color: const Color(0xFF475569)),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                noiDung,
                style: TextStyle(
                  fontSize: 14,
                  height: 17 / 14,
                  fontWeight: inDam ? FontWeight.bold : FontWeight.normal,
                  color: inDam ? mauToi : mauChu,
                ),
              ),
            ),
            const SizedBox(
              width: 20,
              height: 20,
              child: Icon(Icons.chevron_right, size: 20, color: mauXam),
            ),
          ],
        ),
      ),
    );
  }
}

class ThanhTren extends StatelessWidget {
  const ThanhTren({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 48,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          NutVuong(bieuTuong: Icons.arrow_back_ios_new),
          Text(
            'Profile',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: mauToi,
            ),
          ),
          NutVuong(bieuTuong: Icons.share),
        ],
      ),
    );
  }
}

class PhanDauHoSo extends StatelessWidget {
  const PhanDauHoSo({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        children: [
          SizedBox(
            width: 140,
            height: 140,
            child: Stack(
              children: [
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    border: Border.all(color: mauVien, width: 3),
                  ),
                  child: const CircleAvatar(
                    radius: 64,
                    backgroundImage: AssetImage('images/avatar.png'),
                  ),
                ),
                Positioned(
                  right: 4,
                  bottom: 4,
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: const Color(0xFF0284C7),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: const Icon(
                      Icons.check,
                      size: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Alex Rivers',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: mauToi,
              height: 29 / 24,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Lead Mobile Engineer',
            style: TextStyle(fontSize: 15, color: mauXam, height: 18 / 15),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: mauNhat,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: mauVien),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.location_on, size: 14, color: mauChu),
                SizedBox(width: 8),
                Text(
                  'Tokyo, Japan',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: mauChu,
                    height: 16 / 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TheThongKe extends StatelessWidget {
  const TheThongKe({super.key});

  @override
  Widget build(BuildContext context) {
    final duongKe = Container(width: 1, height: 28, color: mauVien);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      decoration: kieuThe(20),
      child: Row(
        children: [
          const MucThongKe('148', 'Projects'),
          duongKe,
          const MucThongKe('9 Yrs', 'Experience'),
          duongKe,
          const MucThongKe('4.9', 'Rating'),
        ],
      ),
    );
  }
}

class GioiThieu extends StatelessWidget {
  const GioiThieu({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TieuDeMuc('About Me'),
        SizedBox(height: 8),
        Text(
          'Passionate Lead Mobile Engineer specialized in Flutter, Dart, and '
          'building high-performance cross-platform applications. Focused on '
          'elegant architecture, intuitive UX, and design systems.',
          style: TextStyle(fontSize: 14, color: Color(0xFF475569), height: 1.5),
        ),
      ],
    );
  }
}

class KyNang extends StatelessWidget {
  const KyNang({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TieuDeMuc('Skills & Expertise'),
        SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 8,
          children: [
            ThanhKyNang(
              Icons.flutter_dash,
              'Flutter',
              Color(0xFFE0F2FE),
              Color(0xFF0369A1),
            ),
            ThanhKyNang(
              Icons.code,
              'Dart',
              Color(0xFFDCFCE7),
              Color(0xFF15803D),
            ),
            ThanhKyNang(
              Icons.layers,
              'Clean Arch',
              Color(0xFFFFE4E6),
              Color(0xFFBE123C),
            ),
            ThanhKyNang(
              Icons.design_services,
              'UI/UX',
              Color(0xFFF3E8FF),
              Color(0xFF7E22CE),
            ),
            ThanhKyNang(
              Icons.local_fire_department,
              'Firebase',
              Color(0xFFFEF3C7),
              Color(0xFFB45309),
            ),
          ],
        ),
      ],
    );
  }
}

class DuAnNoiBat extends StatelessWidget {
  const DuAnNoiBat({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TieuDeMuc('Featured Projects'),
        SizedBox(height: 19),
        Row(
          children: [
            Expanded(
              child: TheDuAn(
                'images/project_eshop.png',
                'E-Shop Flutter',
                'Mobile App • 2026',
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: TheDuAn(
                'images/project.png',
                'Crypto Vault',
                'Finance • Clean Arch',
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class TheLienHe extends StatelessWidget {
  const TheLienHe({super.key});

  @override
  Widget build(BuildContext context) {
    const duongNgang = Divider(height: 1, thickness: 1, color: mauNhat);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 1),
      decoration: kieuThe(20),
      child: const Column(
        children: [
          DongLienHe(Icons.alternate_email, 'Contact Information', inDam: true),
          duongNgang,
          DongLienHe(Icons.email, 'alex.rivers@email.com'),
          duongNgang,
          DongLienHe(Icons.phone, '+81 (90) 1234-5678'),
        ],
      ),
    );
  }
}

class TrangHoSo extends StatelessWidget {
  const TrangHoSo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE5E5E5),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: Container(
              width: 390,
              color: mauNen,
              padding: const EdgeInsets.fromLTRB(24, 48, 24, 49),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  ThanhTren(),
                  SizedBox(height: 20),
                  PhanDauHoSo(),
                  SizedBox(height: 20),
                  TheThongKe(),
                  SizedBox(height: 20),
                  GioiThieu(),
                  SizedBox(height: 20),
                  KyNang(),
                  SizedBox(height: 20),
                  DuAnNoiBat(),
                  SizedBox(height: 20),
                  TheLienHe(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class UngDung extends StatelessWidget {
  const UngDung({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TrangHoSo(),
    );
  }
}