import 'package:flutter/material.dart';
import 'login_screen.dart';

const _blue = Color(0xff0858dd);
const _ink = Color(0xff101e44);

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool notifications = true;
  String name = 'Siti Amelia';
  String phone = '0812 3456 7890';

  Future<void> editProfile() async {
    final form = GlobalKey<FormState>();
    var nextName = name;
    var nextPhone = phone;
    final save = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: const Text('Edit Profil'),
        scrollable: true,
        content: Form(
          key: form,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                initialValue: name,
                decoration: const InputDecoration(labelText: 'Nama Lengkap'),
                validator: (v) => v!.trim().isEmpty ? 'Masukkan nama' : null,
                onSaved: (v) => nextName = v!.trim(),
              ),
              TextFormField(
                initialValue: phone,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: 'Nomor WhatsApp'),
                validator: (v) => v!.trim().isEmpty ? 'Masukkan nomor' : null,
                onSaved: (v) => nextPhone = v!.trim(),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () {
              if (form.currentState!.validate()) {
                form.currentState!.save();
                Navigator.pop(dialog, true);
              }
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
    if (mounted && save == true) {
      setState(() {
        name = nextName;
        phone = nextPhone;
      });
    }
  }

  void message(String title, String body) {
    showDialog<void>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(title),
        content: Text(body),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const divider = Divider(height: 1, color: Color(0xffe1e6ef));
    return Scaffold(
      backgroundColor: const Color(0xffedf5ff),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: false,
        toolbarHeight: 42,
        titleSpacing: 20,
        backgroundColor: _blue,
        foregroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        title: const Text(
          'Profil Staff',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 550),
            child: ListView(
              padding: const EdgeInsets.all(11),
              children: [
                header(),
                panel([
                  const Text(
                    'Informasi Akun',
                    style: TextStyle(
                      color: _ink,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  line(Icons.person_outline, 'Nama Lengkap', value: name),
                  divider,
                  line(Icons.chat_outlined, 'Nomor WhatsApp', value: phone),
                  divider,
                  line(
                    Icons.storefront_outlined,
                    'Cabang',
                    value: 'SmartLaundry Pusat',
                  ),
                  const SizedBox(height: 6),
                  action(
                    'Edit Profil',
                    Icons.edit_outlined,
                    _blue,
                    editProfile,
                  ),
                ]),
                panel([
                  line(
                    Icons.lock_outline,
                    'Ubah Kata Sandi',
                    onTap: () => message(
                      'Ubah Kata Sandi',
                      'Fitur ubah kata sandi belum tersedia.',
                    ),
                  ),
                  divider,
                  line(
                    Icons.notifications_none,
                    'Notifikasi',
                    trailing: SizedBox(
                      width: 42,
                      height: 32,
                      child: FittedBox(
                        child: Switch(
                          activeTrackColor: _blue,
                          activeThumbColor: Colors.white,
                          value: notifications,
                          onChanged: (v) => setState(() => notifications = v),
                        ),
                      ),
                    ),
                  ),
                  divider,
                  line(
                    Icons.help_outline,
                    'Bantuan',
                    onTap: () => message(
                      'Bantuan',
                      'Pilih Edit Profil untuk memperbarui nama dan nomor WhatsApp. Hubungi admin cabang jika data cabang perlu diubah.',
                    ),
                  ),
                ], vertical: 3),
                action(
                  'Keluar dari Akun',
                  Icons.logout,
                  const Color(0xffe51320),
                  () => Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute<void>(
                      builder: (_) => const LoginScreen(),
                    ),
                    (_) => false,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget header() => Container(
    margin: const EdgeInsets.only(bottom: 11),
    clipBehavior: Clip.antiAlias,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(13),
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomCenter,
        colors: [Color(0xff347ff4), _blue, Color(0xff0451d8)],
      ),
    ),
    child: Stack(
      alignment: Alignment.center,
      children: [
        for (final offset in const [
          Offset(-78, -118),
          Offset(225, -90),
          Offset(260, -143),
        ])
          Positioned(
            left: offset.dx,
            bottom: offset.dy,
            child: Transform.rotate(
              angle: -.52,
              child: Container(
                width: 260,
                height: 160,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.center,
                    colors: [Color(0x354cb2ff), Color(0x004cb2ff)],
                  ),
                ),
              ),
            ),
          ),
        Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            children: [
              const CircleAvatar(
                radius: 43,
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: 41,
                  backgroundImage: ResizeImage(
                    AssetImage('assets/staff.png'),
                    width: 260,
                  ),
                ),
              ),
              const SizedBox(height: 3),
              Text(
                name,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Container(
                margin: const EdgeInsets.symmetric(vertical: 3),
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xffdeefff),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Text(
                  'Staff / Kasir',
                  style: TextStyle(
                    fontSize: 11,
                    color: _blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Wrap(
                spacing: 6,
                alignment: WrapAlignment.center,
                children: [
                  Icon(Icons.mail_outline, size: 15, color: Colors.white),
                  Text(
                    'siti@smartlaundry.id',
                    style: TextStyle(fontSize: 11, color: Colors.white),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );

  Widget panel(List<Widget> children, {double vertical = 10}) => Container(
    margin: const EdgeInsets.only(bottom: 11),
    padding: EdgeInsets.symmetric(horizontal: 11, vertical: vertical),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(11),
      boxShadow: const [
        BoxShadow(
          color: Color(0x19034390),
          offset: Offset(0, 3),
          blurRadius: 7,
        ),
      ],
    ),
    child: Material(
      color: Colors.transparent,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    ),
  );

  Widget line(
    IconData icon,
    String label, {
    String? value,
    Widget? trailing,
    VoidCallback? onTap,
  }) => InkWell(
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 30),
        child: Row(
          children: [
            Icon(icon, size: 19, color: const Color(0xff354461)),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(fontSize: 12, color: _ink),
              ),
            ),
            if (value != null)
              Flexible(
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    value,
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: _ink,
                    ),
                  ),
                ),
              )
            else
              trailing ??
                  const Icon(Icons.chevron_right, size: 19, color: _ink),
          ],
        ),
      ),
    ),
  );

  Widget action(
    String label,
    IconData icon,
    Color color,
    VoidCallback onPressed,
  ) => OutlinedButton.icon(
    onPressed: onPressed,
    icon: Icon(icon, size: 18),
    label: Text(label),
    style: OutlinedButton.styleFrom(
      backgroundColor: Colors.white,
      foregroundColor: color,
      side: BorderSide(color: color, width: 1.3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      minimumSize: const Size(0, 34),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      textStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
    ),
  );
}
