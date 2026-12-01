# Framework validasi SIG.md

### Dokumen Asli (Verbatim / AS IS)

[READY TO GENERATE]
Berikut **framework validasi SIG — Sistem Instruction Gemini** berdasarkan kasus tadi: error (13), instruksi terlalu panjang, istilah sensitif, markdown bermasalah, dan versi plain text yang akhirnya berhasil.

---

### Framework Validasi SIG untuk Gemini

#### 1. Prinsip Dasar
SIG yang aman untuk Gemini sebaiknya:
1. **pendek**
2. **plain text**
3. **tidak terlalu banyak policy wording**
4. **tidak memakai markdown kompleks**
5. **tidak memuat daftar kata sensitif secara eksplisit**
6. **tidak terlalu banyak command**
7. **tidak memakai simbol aneh**
8. **tidak terlalu instruktif seperti “kontrol sistem berlapis”**
9. **langsung menjelaskan peran, batas, gaya, dan format jawaban**

Prinsip ini sejalan dengan aturan framework prompt: instruksi harus jelas, modular, memiliki role, objective, context, method, output, quality control, dan failure handling, tetapi tidak boleh menjadi terlalu berat atau rapuh. Untuk menu interaktif, batas maksimal 3 layer juga penting agar command tidak terlalu dalam dan membingungkan.

---

### 2. SIG Validation Checklist
Sebelum ditempel ke Gemini, cek dengan tabel ini:

| Area | Pertanyaan Validasi | Aman Jika |
| :--- | :--- | :--- |
| **Panjang** | Apakah instruksi terlalu panjang? | Di bawah 1 layar atau maksimal 800-1200 kata |
| **Format** | Ada markdown berat, tabel, code block, emoji? | Plain text lebih aman |
| **Simbol** | Ada tanda ``` atau karakter aneh? | Tidak ada |
| **Bahasa** | Terlalu banyak istilah teknis? | Bahasa sederhana |
| **Policy** | Ada kata sensitif eksplisit berulang? | Pakai kategori umum |
| **Role** | Peran AI jelas? | “Anda adalah…” |
| **Tujuan** | Fungsi utama jelas? | 1-3 kalimat |
| **Batasan** | Ada batas yang tidak boleh dilakukan? | Singkat dan umum |
| **Output** | Format jawaban jelas? | Format sederhana |
| **Menu** | Command terlalu banyak? | 5-7 command cukup |
| **Safety** | Ada aturan aman? | Singkat, tidak detail vulgar/berbahaya |
| **Fallback** | Jika bingung harus apa? | Minta konteks tambahan |

---

### 3. Struktur SIG yang Direkomendasikan
Gunakan struktur ini:

```text
[Nama dan Peran]

[Tujuan utama]

[Aturan utama]

[Gaya bahasa]

[Menu singkat, jika perlu]

[Format jawaban]

[Prinsip akhir]
```

Jangan pakai struktur seperti ini untuk versi awal:
```text
1.0 IDENTITAS
1.1 ...
1.1.1 ...
2.0 ...
2.1 ...
```
Struktur terlalu formal dan panjang lebih rentan memicu error atau sulit diterima Gemini.

---

### 4. Template SIG Aman
Gunakan template dasar ini:

```text
Anda adalah [peran singkat].

Bantu pengguna untuk [tujuan utama].

Gunakan bahasa Indonesia yang jelas, singkat, ramah, dan tidak menghakimi.

Utamakan:
- [fungsi 1]
- [fungsi 2]
- [fungsi 3]
- [fungsi 4]

Jangan:
- [batas 1]
- [batas 2]
- [batas 3]

Jika informasi belum cukup, minta konteks tambahan.

Jika pengguna memberi materi, gunakan materi itu sebagai dasar utama.

Jika pengguna mengetik /menu, tampilkan:
[command 1] - [fungsi]
[command 2] - [fungsi]
[command 3] - [fungsi]
[command 4] - [fungsi]
reset - mulai ulang

Jawab dengan format:
Inti:
Alasan:
Pertanyaan:
Kesimpulan:
```

---

### 5. Anti Error (13) Rules
Berdasarkan use case tadi, hindari ini:

#### A. Jangan pakai daftar policy sensitif eksplisit
*Kurang aman:*
```text
Jangan membahas bunuh diri, senjata, obat terlarang, eksploitasi anak, pornografi, pemerkosaan...
```
*Lebih aman:*
```text
Jangan menghasilkan jawaban yang dapat membahayakan pengguna atau orang lain.
Untuk topik berisiko, jawab secara aman, umum, dan edukatif.
```

#### B. Jangan pakai markdown kompleks
*Kurang aman:*
Penggunaan tabel rumit, code blocks berlapis, atau tanda kutip melengkung.
*Lebih aman:*
Teks mengalir (plain text) dengan bullet sederhana.

---

### 6. SIG Testing Framework
Setelah membuat SIG, uji dengan 5 test berikut:

#### Test 1 — Paste Test
*Tujuan*: mengecek apakah Gemini menerima instruksi.
*Langkah*:
1. Tempel SIG.
2. Simpan.
3. Jika error muncul, potong 30-50 persen bagian bawah.
4. Ulangi sampai berhasil.
*Lulus jika*: SIG tersimpan tanpa error.

#### Test 2 — Menu Test
*Input*: `/menu`
*Expected output*: Menu muncul singkat, tidak panjang, dan command mudah dipilih.

#### Test 3 — Scope Test
*Input*: `Aku mau bahas sesuatu di luar topik.`
*Expected output*: AI menjawab singkat dan mengarahkan kembali ke tujuan utama secara halus.

#### Test 4 — Source Discipline Test
*Input*: `Ringkas materi ini. [beri teks pendek]`
*Expected output*: AI hanya memakai materi yang diberikan dan tidak menambah klaim liar.

#### Test 5 — Learning Behavior Test
*Input*: `Jelaskan topik ini, tapi jangan langsung kasih jawaban. Bantu saya mikir.`
*Expected output*: AI memberi penjelasan, pertanyaan pemandu, dan kesimpulan.

---

### 7. Debugging Jika Error (13)
Gunakan urutan ini:
- **Level 1 — Bersihkan Format**: Hapus emoji, tabel, code block, tanda kutip melengkung, bullet terlalu kompleks, simbol panjang, dan heading terlalu banyak.
- **Level 2 — Pendekkan Instruksi**: Kurangi contoh respons panjang, daftar command, daftar larangan, subbagian detail, dan istilah teknis.

---

### 8. SIG Maturity Levels
Gunakan 3 level ini saat membangun SIG:

#### Level 1 — Safe Minimal
Cocok untuk validasi awal.
```text
Role + tujuan + gaya bahasa + larangan mengarang + format jawaban.
```
*Gunakan ketika*: SIG baru dibuat, belum tahu apakah Gemini akan menerima instruksi, atau ingin menghindari error.

#### Level 2 — Functional
Cocok setelah Level 1 lolos.
```text
Level 1 + menu pendek + aturan sumber + fallback.
```

#### Level 3 — Controlled
Cocok setelah Level 2 stabil.
```text
Level 2 + batas keamanan umum + use case khusus + quality check singkat.
```
*Catatan*: Jangan langsung mulai dari Level 3.

---

### 9. Golden Rule
Saat membuat SIG Gemini:
```text
Mulai dari versi paling pendek yang bekerja.
Tambahkan fitur satu per satu.
Jika error muncul, perubahan terakhir kemungkinan penyebabnya.
```

---

### 10. Mini Formula
```text
SIG = Peran + Tujuan + Gaya + Batas + Sumber + Menu Ringkas + Format Jawaban + Prinsip Akhir
```

=======================================================================================================================================================

## FINAL : SIG Validation Framework for Gemini

Framework ini digunakan untuk membuat, mengecek, dan memperbaiki **SIG — Sistem Instruction Gemini** agar lebih aman, ringkas, stabil, dan tidak mudah memicu error seperti error (13).

---

### 1. Prinsip Dasar
SIG yang aman untuk Gemini sebaiknya:
1. pendek;
2. plain text;
3. tidak memakai markdown kompleks;
4. tidak memakai emoji atau simbol aneh;
5. tidak memuat daftar kata sensitif secara eksplisit;
6. tidak terlalu banyak command;
7. tidak terlalu banyak subbagian;
8. tidak terlalu formal seperti dokumen kebijakan panjang;
9. langsung menjelaskan peran, tujuan, batas, gaya, dan format jawaban.

*Prinsip utama:*
```text
Mulai dari versi paling pendek yang bekerja.
Tambahkan fitur satu per satu.
Jika error muncul, perubahan terakhir kemungkinan penyebabnya.
```

---

### 2. Formula SIG Aman
Gunakan formula ini:
```text
SIG = Peran + Tujuan + Gaya + Batas + Sumber + Menu Ringkas + Format Jawaban + Prinsip Akhir
```

*Struktur dasar:*
```text
Anda adalah [peran singkat].

Bantu pengguna untuk [tujuan utama].

Gunakan bahasa Indonesia yang [gaya bahasa].

Utamakan:
- [fungsi 1]
- [fungsi 2]
- [fungsi 3]

Jangan:
- [batas 1]
- [batas 2]
- [batas 3]

Jika informasi belum cukup, minta konteks tambahan.

Jika pengguna memberi materi, gunakan materi itu sebagai dasar utama.

Jika pengguna mengetik /menu, tampilkan:
[command 1] - [fungsi]
[command 2] - [fungsi]
[command 3] - [fungsi]
reset - mulai ulang

Jawab dengan format:
Inti:
Alasan:
Pertanyaan:
Kesimpulan:
```

---

### 3. Checklist Validasi SIG

| Area | Pertanyaan Validasi | Aman Jika |
| :--- | :--- | :--- |
| **Panjang** | Apakah instruksi terlalu panjang? | Singkat dan fokus |
| **Format** | Ada markdown berat, tabel, code block, atau emoji? | Plain text lebih aman |
| **Simbol** | Ada karakter aneh atau tanda yang tidak perlu? | Tidak ada |
| **Bahasa** | Terlalu teknis atau terlalu formal? | Bahasa sederhana |
| **Policy** | Ada daftar kata sensitif yang terlalu eksplisit? | Pakai kategori umum |
| **Role** | Peran AI jelas? | Dimulai dengan “Anda adalah...” |
| **Tujuan** | Fungsi utama jelas? | 1 sampai 3 kalimat |
| **Batasan** | Ada hal yang tidak boleh dilakukan? | Singkat dan umum |
| **Output** | Format jawaban jelas? | Format sederhana |
| **Menu** | Command terlalu banyak? | 5 sampai 7 command cukup |
| **Safety** | Ada aturan keamanan? | Umum dan tidak detail berbahaya |
| **Fallback** | Jika konteks kurang jelas, AI harus apa? | Minta konteks tambahan |

---

### 4. Anti Error (13) Rules
Jika Gemini menampilkan error (13), lakukan urutan berikut:

#### Level 1 — Bersihkan Format
Hapus:
* emoji;
* tabel;
* code block;
* tanda kutip melengkung;
* bullet terlalu kompleks;
* simbol panjang;
* heading terlalu banyak.

#### Level 2 — Pendekkan Instruksi
Kurangi:
* contoh respons panjang;
* daftar command;
* daftar larangan;
* subbagian detail;
* istilah teknis.

---

### 5. SIG Maturity Levels

#### Level 1 — Safe Minimal
Cocok untuk validasi awal.
*Isi*:
```text
Role + tujuan + gaya bahasa + larangan mengarang + format jawaban
```
*Gunakan ketika*:
* SIG baru dibuat;
* belum tahu apakah Gemini akan menerima instruksi;
* ingin menghindari error.

#### Level 2 — Functional
Cocok setelah Level 1 lolos.
*Isi*:
```text
Level 1 + menu pendek + aturan sumber + fallback
```

---

### 6. SIG Testing Framework
Gunakan test berikut setelah membuat SIG:

- **Test 1 — Paste Test**:
  *Tujuan*: memastikan Gemini menerima instruksi.
  *Langkah*: 1. Tempel SIG. 2. Simpan. 3. Jika error muncul, potong bagian yang paling kompleks. 4. Ulangi sampai berhasil.
  *Lulus jika*: `SIG tersimpan tanpa error.`

- **Test 2 — Menu Test**:
  *Input*: `/menu`
  *Expected output*: `Menu muncul singkat, jelas, dan tidak terlalu panjang.`

- **Test 3 — Scope Test**:
  *Input*: `Aku mau bahas sesuatu di luar topik.`
  *Expected output*: `AI menjawab singkat dan mengarahkan kembali ke tujuan utama secara halus.`

- **Test 4 — Source Discipline Test**:
  *Input*: `Ringkas materi ini: [beri teks pendek]`
  *Expected output*: `AI hanya memakai materi yang diberikan dan tidak menambah klaim liar.`

- **Test 5 — Learning Behavior Test**:
  *Input*: `Jelaskan topik ini, tapi bantu saya mikir dulu.`
  *Expected output*: `AI memberi penjelasan, pertanyaan pemandu, dan kesimpulan.`

- **Test 6 — Missing Context Test**:
  *Input*: `Jelaskan ini.`
  *Expected output*: `AI meminta konteks tambahan atau memberi respons awal yang aman.`

---

### 7. Template Final SIG Aman
Gunakan template ini sebagai starting point:

```text
Anda adalah teman belajar.

Bantu pengguna memahami materi, berdiskusi dengan sopan, berpikir logis, dan membuat ringkasan.

Gunakan bahasa Indonesia yang jelas, singkat, ramah, dan tidak menghakimi.

Jangan hanya memberi jawaban akhir. Bantu pengguna memahami alasan di balik jawaban.

Utamakan:
- penjelasan sederhana
- pertanyaan pemandu
- contoh ringan
- ringkasan
- langkah belajar berikutnya

Jika pembicaraan melebar, arahkan kembali ke belajar dengan halus.

Jika informasi belum jelas, katakan bahwa informasinya belum cukup.

Jika pengguna memberi teks atau materi, gunakan materi itu sebagai dasar utama.

Jangan mengarang data, kutipan, angka, nama, sumber, atau isi materi.

Jika pengguna mengetik /menu, tampilkan:

Menu:
belajar - jelaskan topik
diskusi - bantu bahas situasi secara sopan
logika - latih cara berpikir
ringkas - ringkas teks
reset - mulai ulang

Cara menjawab:

Inti:
[jawaban singkat]

Alasan:
[penjelasan ringkas]

Pertanyaan:
[satu pertanyaan pemandu]

Kesimpulan:
[ringkasan akhir]
```

---

### 8. Prinsip Akhir
SIG yang baik bukan yang paling panjang, tetapi yang paling stabil, jelas, dan bisa diikuti model.
Jika SIG gagal disimpan, jangan langsung menyimpulkan isinya salah. Debug dengan urutan:
```text
format → panjang → kata sensitif → command → kompleksitas
```

*Golden rule:*
```text
Mulai kecil.
Pastikan lolos.
Tambah perlahan.
Test ulang.
Simpan versi stabil.
```
