[![CI](https://github.com/demtcsre/myportofolio-mobile/actions/workflows/main.yaml/badge.svg)](https://github.com/demtcsre/myportofolio-mobile/actions/workflows/main.yaml)

# Identitas
- Nama    : Ahmad Rizki Daffaa
- NPM     : 2506543640
- Kelas   : PBP B

## Deskripsi Proyek
Aplikasi mobile berbasis flutter berisi laman portofolio pribadi untuk mata kuliah Pemrograman Berbasis Platform (PBP).

## Setup
Backend Django: https://github.com/demtcsre/myportofolio (deploy: http://ahmad-rizki53-myportofolio.pws.cs.ui.ac.id, API di `/api/v1/`).

1. Jalankan backend Django secara lokal (`python manage.py runserver`) atau pakai URL deploy di atas.
2. Pasang dependency dan buat berkas `*.g.dart` (tidak ikut di-commit):
   ```
   flutter pub get
   dart run build_runner build --delete-conflicting-outputs
   ```
3. Jalankan aplikasi. `API_BASE_URL` default `http://10.0.2.2:8000` (host PC dari emulator Android):
   ```
   flutter run
   flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8000
   flutter run --dart-define=API_BASE_URL=http://ahmad-rizki53-myportofolio.pws.cs.ui.ac.id
   ```
4. Cek kualitas kode: `dart format --output=none --set-exit-if-changed lib test`, `flutter analyze`, `flutter test`.

Daftar Project, Achievement, dan Experience bisa dilihat tanpa login. Menambah entri butuh login akun pemilik portofolio (superuser Django), karena backend hanya mengizinkan pemilik menulis.

### Tugas 7


#### Progres
- Melanjutkan proyek Flutter `myportofolio_mobile` dari tutorial 8
- Menampilkan informasi identitas diri sendiri menggunakan `InfoCard` 
- Kustomisasi warna `ItemCard`

#### AI Disclosure
Tidak menggunakan AI untuk Tugas Individu 7

#### Pertanyaan Reflektif
1. Widget tree adalah struktur hierarki yang menggambarkan susunan widget dalam aplikasi Flutter. Widget induk (parent) mengatur dan menampung widget anak (child), termasuk tata letak dan tampilannya. Contohnya, `MaterialApp` memiliki `Scaffold`, yang kemudian berisi `AppBar` dan `Column` untuk menyusun komponen halaman.
2. Widget yang digunakan dalam proyek MyPortfolio Mobile meliputi `MaterialApp` untuk konfigurasi aplikasi, `Scaffold` dan `AppBar` untuk struktur halaman, `Text` dan `TextStyle` untuk teks, `Column` dan `Row` untuk tata letak, `Container`, `Card`, dan `Material` untuk tampilan komponen, `Padding`, `SizedBox`, dan `Center` untuk pengaturan jarak serta posisi, `GridView.count` untuk menyusun menu dalam tiga kolom, `Icon` untuk menampilkan ikon, `InkWell` untuk interaksi tombol, `SnackBar` untuk pesan sementara, serta `MediaQuery` untuk menyesuaikan ukuran layar. Selain itu, terdapat widget buatan sendiri, yaitu `InfoCard` untuk menampilkan informasi pengguna dan `ItemCard` untuk menampilkan tombol menu.
3. `MaterialApp` merupakan widget utama yang menyediakan konfigurasi aplikasi berbasis Material Design, seperti judul, tema, warna, dan navigasi. Pada proyek ini, `MaterialApp` mengatur tema melalui `ThemeData` dan `ColorScheme`, serta menentukan `MyHomePage` sebagai halaman awal melalui properti `home`. Widget ini menjadi root widget karena merupakan titik awal struktur aplikasi dan menyediakan konfigurasi bagi widget di bawahnya.
4. `StatelessWidget` adalah widget yang tidak memiliki state internal yang dapat berubah, sedangkan StatefulWidget memiliki state yang dapat diperbarui selama aplikasi berjalan. `StatelessWidget` cocok untuk tampilan statis seperti teks dan kartu informasi, sementara StatefulWidget digunakan untuk komponen interaktif seperti counter dan form. Pada proyek ini, MyApp, MyHomePage, InfoCard, dan ItemCard menggunakan `StatelessWidget` karena tidak mengelola perubahan state internal.
5. `BuildContext` adalah objek yang menunjukkan posisi widget dalam widget tree dan memungkinkan widget mengakses informasi dari lingkungan sekitarnya. Dalam metode `build`, objek ini digunakan untuk mengakses tema, ukuran layar, dan navigasi. Pada proyek ini, `Theme.of(context)` digunakan untuk mengambil warna utama aplikasi, sedangkan `MediaQuery.of(context)` digunakan untuk menyesuaikan lebar kartu berdasarkan ukuran layar.
6. Hot reload memungkinkan perubahan kode diterapkan tanpa menjalankan ulang aplikasi dan tetap mempertahankan state. Sebaliknya, hot restart menjalankan ulang aplikasi dari awal sehingga state sebelumnya hilang. Hot reload cocok untuk perubahan tampilan, sedangkan hot restart diperlukan ketika perubahan membutuhkan inisialisasi ulang aplikasi. Sementara itu, full restart diperlukan untuk perubahan konfigurasi native Android/iOS, dependency tertentu, atau proses build yang tidak dapat diterapkan melalui kedua metode sebelumnya.

### Tugas 8


#### Progres
- Melanjutkan proyek Flutter `myportofolio_mobile` dari tutorial 9
- Menambahkan form experience dan achievement
- Refactor validator extract url agar dapat digunakan banyak form

#### AI Disclosure
Model AI: Claude Code Opus 5 High Effort

AI Chat Session Link: https://claude.ai/code/cshk_015m9jBAhkVQ9Vm2p8n3ZZCGTmc9p5UrVUNX3kbuAru7x3

#### Pertanyaan Reflektif
1. Navigator.push() menambah halaman baru di atas stack, sehingga halaman lama masih bisa dituju dengan tombol back. Navigator.pushReplacement() mengganti halaman aktif dengan halaman baru, jadi halaman lama hilang dari stack. Navigator.pop() menutup halaman teratas dan kembali ke halaman di bawahnya. Kartu aksi membuka formulir dengan Navigator.push() (project_card.dart), jadi back dari formulir kembali ke menu. Opsi Home di drawer memakai Navigator.pushReplacement() ke MyHomePage() (left_drawer.dart), sehingga halaman aktif diganti halaman utama dan stack tidak menumpuk.
2. Menu dan ketiga formulir memakai Scaffold dengan susunan yang sama: appBar untuk judul, drawer: const LeftDrawer() untuk navigasi, dan body untuk isi. Karena drawer berasal dari satu widget yang dipakai bersama, menunya selalu sama di setiap halaman dan cukup diubah di satu file. Contoh warna tema adalah indigo: menu memakai Theme.of(context).colorScheme.primary dari seedColor: Colors.indigo di main.dart, sedangkan AppBar dan tombol Simpan di ketiga formulir serta header drawer memakai Colors.indigo.
3. Formulir disusun sebagai Column satu kolom rata kiri di dalam SingleChildScrollView, sehingga field diisi berurutan dari atas ke bawah dan pas di layar HP yang sempit. Padding(EdgeInsets.all(8.0)) di setiap field memberi jarak antarfield dan dari tepi layar. SingleChildScrollView membuat isi bisa digulir saat layar pendek atau tertutup keyboard, sehingga tidak terjadi overflow dan tombol Simpan tetap bisa dijangkau.
4. GlobalKey<FormState> dipasang di Form agar tombol Simpan bisa mengakses state form. Setiap validator mengembalikan null jika nilai valid atau pesan error jika tidak. Saat Simpan ditekan, _formKey.currentState!.validate() menjalankan semua validator. Jika ada yang gagal, error tampil di bawah field dan dialog ringkasan tidak muncul. Contohnya, tautan www.github.com ditolak validateOptionalUrl karena tidak memakai skema http/https. keyboardType: TextInputType.url hanya mengubah tampilan keyboard, sedangkan pengguna tetap bisa mengetik atau menempelkan teks apa pun, jadi validator tetap diperlukan.

#### Penggunaan AI
Membantu membuat rencana pengerjaan Tugas Individu 8 dan mengerjakan rencana tersebut.

#### Perbaikan Manual
Tidak ada

### Assignment 9


#### Progres
- Melanjutkan proyek Flutter `myportofolio_mobile` dari tutorial 10
- Model `Achievement` dan `Experience` dengan `@JsonSerializable(fieldRename: FieldRename.snake)` sesuai `AchievementSerializer` dan `ExperienceSerializer`. Tanggal dikirim sebagai `YYYY-MM-DD`, URL opsional yang kosong dikirim `null`, dan field read-only (`id`, `category_display`) tidak ikut dikirim
- `ApiClient.getAchievements()`/`getExperiences()` (GET publik) dan `createAchievement()`/`createExperience()` (POST dengan `Authorization: Token <key>`)
- Halaman daftar dan detail pencapaian serta pengalaman, terhubung ke kartu "Lihat Pencapaian"/"Lihat Pengalaman" dan drawer
- Form pencapaian dan pengalaman meminta login lewat `ensureLoggedIn` lalu mengirim POST ke API. Token yang ditolak (401) menghapus sesi lalu membuka login lagi, error lain ditampilkan lewat SnackBar
- Logika token ditolak dipusatkan di `ApiException.isTokenRejected`, dan `project_card.dart` diganti nama menjadi `item_card.dart` karena berisi kartu semua bagian
- Widget test dengan `MockClient` untuk daftar, detail, POST, dan penanganan 401 pada Achievement dan Experience

#### AI Disclosure
Model AI: Claude Code Opus 5.5 Medium Effort

AI Chat Session Link: https://claude.ai/code/session_015m9jB9dEb3ezfVqriHK82D

#### Pertanyaan Reflektif
1. Kelas model membuat nama field dan tipenya diperiksa compiler, sedangkan `Map<String, dynamic>` mentah baru ketahuan salah saat server menolak request. `fieldRename: FieldRename.snake` mengubah `awardedAt` di Dart menjadi `awarded_at` di JSON secara otomatis, jadi tidak ada typo kunci seperti `awardedAt` yang dikirim ke DRF. `@JsonKey(includeToJson: false)` pada `id` mencegah UUID ikut dikirim di body POST, karena id dibuat oleh Django. Bug yang dicegah di model `Achievement`: `DateTime` yang di-encode default menjadi `2026-11-15T00:00:00.000`, dan `DateField` DRF menolaknya ("Date has wrong format. Use one of these formats instead: YYYY-MM-DD"). Dengan `@JsonKey(toJson: _dateToJson)` format tanggal diatur di satu tempat, bukan di setiap widget yang mengirim data.
2. `build()` bisa dipanggil berkali-kali (setState, rotasi layar, keyboard muncul, perubahan Provider). Jika Future dibuat di dalam `build()`, setiap rebuild mengirim request HTTP baru dan `FutureBuilder` kembali ke state loading, sehingga daftar berkedip dan request berlipat. `initState()` hanya dipanggil sekali, jadi Future disimpan di state dan hanya diganti saat pull-to-refresh atau Retry. `ApiClient` melempar `ApiException` karena `null` tidak membawa informasi apa pun: pemanggil tidak bisa membedakan 401 (token dicabut, harus login ulang), 403 (bukan pemilik), 400 (validasi), atau server mati. Exception juga tidak bisa diabaikan diam-diam seperti `null`; `FutureBuilder` langsung masuk `snapshot.hasError`, dan form bisa memakai `on ApiException catch (e)` lalu memeriksa `e.statusCode`.
3. `SessionAuthentication` menyimpan login di cookie `sessionid` yang otomatis dikirim browser, sehingga setiap request tulis wajib membawa token CSRF untuk mencegah situs lain memakai cookie tersebut. `TokenAuthentication` memakai header `Authorization: Token <key>` yang ditambahkan aplikasi secara eksplisit. Aplikasi Flutter tidak punya cookie jar browser dan tidak memuat halaman Django untuk mendapat `csrftoken`, sehingga token lebih sederhana dan tidak butuh CSRF (header tidak bisa ditambahkan otomatis oleh situs lain). `SessionAuthentication` tetap aktif karena halaman web Django (AJAX Tutorial 05 dan halaman API Tutorial 07) memakai sesi login browser. DRF mencoba tiap kelas autentikasi berurutan, jadi web dan mobile bisa memakai endpoint `/api/v1/` yang sama.
4. Job `build` memanggil reusable workflow `very_good_workflows/flutter_package.yml`. Di balik layar workflow ini memasang Flutter, menjalankan `flutter pub get`, menjalankan perintah `setup` (di sini `build_runner`), lalu memeriksa format dengan `dart format --set-exit-if-changed`, menjalankan `flutter analyze`, menjalankan `flutter test --coverage`, dan memeriksa batas coverage minimum. Job `build_apk` hanya berjalan jika `build` lulus (`needs: build`). Job ini membuat ulang `*.g.dart`, menjalankan `flutter build apk --release`, lalu mengunggah `app-release.apk` sebagai artefak `app-release-apk` yang bisa diunduh dari halaman Actions. `*.g.dart` di-ignore karena berkas itu hasil generasi dari kode sumber. Jika ikut di-commit, berkas bisa basi saat model diubah tanpa menjalankan `build_runner`, dan diff jadi penuh kode yang tidak ditulis tangan. CI membuat ulang berkas tersebut dari sumbernya di setiap run, sehingga yang dianalisis dan dibangun selalu cocok dengan model terbaru.

#### Penggunaan AI
Membantu menganalisis kondisi repositori terhadap checklist Tugas Individu 9, mengintegrasikan bagian Achievement (model, ApiClient, layar daftar/detail, form terautentikasi, test), menyusun README, memberi panduan dan review untuk bagian Experience, menulis test Experience, serta menguji aplikasi end-to-end terhadap server Django lokal.

#### Perbaikan Manual
Bagian Experience dikerjakan sendiri dengan meniru pola Achievement (model, ApiClient, layar daftar/detail, kartu menu, drawer), lalu di-review AI. Beberapa kesalahan dari review diperbaiki: berkas model belum diformat sehingga CI gagal di tahap format, layar detail masih berisi field Achievement hasil salin-tempel, dan kartu "Lihat Pengalaman" sempat membuka daftar Project.