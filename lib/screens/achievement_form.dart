import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/achievement.dart';
import 'package:myportofolio_mobile/screens/achievement_detail_screen.dart';
import 'package:myportofolio_mobile/screens/achievement_list_screen.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:myportofolio_mobile/validators.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';
import 'package:provider/provider.dart';

class AchievementFormPage extends StatefulWidget {
  const AchievementFormPage({super.key});

  @override
  State<AchievementFormPage> createState() => _AchievementFormPageState();
}

class _AchievementFormPageState extends State<AchievementFormPage> {
  final _formKey = GlobalKey<FormState>();

  // Field mengikuti AchievementSerializer di Django.
  String _title = "";
  String _organizer = "";
  DateTime? _awardedAt;
  String _certificate = "";
  bool _isSubmitting = false;

  // Controller untuk menampilkan tanggal hasil showDatePicker() di field.
  final _awardedController = TextEditingController();

  @override
  void dispose() {
    _awardedController.dispose();
    super.dispose();
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (!await ensureLoggedIn(context) || !mounted) return;
    final auth = context.read<AuthState>();
    final api = context.read<ApiClient>();
    setState(() {
      _isSubmitting = true;
    });
    try {
      // trim() seperti CharField Django; sertifikat kosong dikirim null.
      final certificate = _certificate.trim();
      final created = await api.createAchievement(
        Achievement(
          title: _title.trim(),
          organizer: _organizer.trim(),
          awardedAt: _awardedAt!,
          certificate: certificate.isEmpty ? null : certificate,
        ),
        token: auth.token!,
      );
      if (!mounted) return;
      _showSuccessDialog(created);
    } on ApiException catch (e) {
      if (!mounted) return;
      if (e.isTokenRejected) {
        await auth.logout();
        if (!mounted) return;
        _showSnackBar('Sesi berakhir, silakan login ulang.');
        await ensureLoggedIn(context);
      } else {
        _showSnackBar('Gagal menyimpan pencapaian (${e.statusCode}).');
      }
    } catch (_) {
      if (mounted) _showSnackBar('Tidak dapat terhubung ke server.');
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  void _resetForm() {
    _formKey.currentState!.reset();
    _awardedController.clear();
    // reset() tidak memanggil onChanged, jadi variabel dikosongkan manual.
    setState(() {
      _title = "";
      _organizer = "";
      _awardedAt = null;
      _certificate = "";
    });
  }

  void _showSuccessDialog(Achievement achievement) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Pencapaian berhasil ditambahkan!'),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Judul: ${achievement.title}'),
                Text('Penyelenggara: ${achievement.organizer}'),
                Text('Tanggal: ${formatDate(achievement.awardedAt)}'),
                Text('Sertifikat: ${achievement.certificate ?? '-'}'),
              ],
            ),
          ),
          actions: [
            TextButton(
              child: const Text('OK'),
              onPressed: () {
                Navigator.pop(dialogContext);
                _resetForm();
              },
            ),
            // Daftar dimuat ulang dari API, jadi entri baru langsung muncul.
            TextButton(
              child: const Text('Lihat Daftar'),
              onPressed: () {
                Navigator.pop(dialogContext);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AchievementListScreen(),
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Center(child: Text('Add Achievement Form')),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      drawer: const LeftDrawer(),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // === Title ===
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: "Judul Pencapaian",
                    labelText: "Judul Pencapaian",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                  onChanged: (String? value) {
                    setState(() {
                      _title = value!;
                    });
                  },
                  validator: (String? value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Judul pencapaian tidak boleh kosong!";
                    }
                    if (value.trim().length > 255) {
                      return "Judul pencapaian maksimal 255 karakter!";
                    }
                    return null;
                  },
                ),
              ),

              // === Organizer ===
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: "Nama penyelenggara (opsional)",
                    labelText: "Penyelenggara",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                  onChanged: (String? value) {
                    setState(() {
                      _organizer = value!;
                    });
                  },
                  validator: (String? value) {
                    if (value != null && value.trim().length > 255) {
                      return "Penyelenggara maksimal 255 karakter!";
                    }
                    return null;
                  },
                ),
              ),

              // === Awarded At ===
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  controller: _awardedController,
                  readOnly: true,
                  decoration: InputDecoration(
                    hintText: "Pilih tanggal diraih",
                    labelText: "Tanggal Diraih",
                    suffixIcon: const Icon(Icons.calendar_today),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                  onTap: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: _awardedAt ?? DateTime.now(),
                      firstDate: DateTime(1900),
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) {
                      setState(() {
                        _awardedAt = picked;
                        _awardedController.text = formatDate(picked);
                      });
                    }
                  },
                  validator: (String? value) {
                    if (_awardedAt == null) {
                      return "Tanggal diraih tidak boleh kosong!";
                    }
                    return null;
                  },
                ),
              ),

              // === Certificate ===
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  keyboardType: TextInputType.url,
                  decoration: InputDecoration(
                    hintText: "URL sertifikat (opsional)",
                    labelText: "Tautan Sertifikat",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                  onChanged: (String? value) {
                    setState(() {
                      _certificate = value!;
                    });
                  },
                  validator: validateOptionalUrl,
                ),
              ),

              // === Tombol Simpan ===
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(Colors.indigo),
                    ),
                    onPressed: _isSubmitting ? null : _submit,
                    child: const Text(
                      "Save",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
