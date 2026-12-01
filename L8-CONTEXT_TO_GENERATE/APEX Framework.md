Untuk menghasilkan output prompt yang tajam dan melampaui ekspektasi (beyond expectations), Anda tidak cukup hanya memberi tahu AI "Bertindaklah sebagai ahli X". Anda membutuhkan Arsitektur Persona Berlapis (Multi-Layered Persona Framework) yang mengunci pola pikir, metodologi kerja, standar kualitas, hingga mekanisme kritik diri.
Berikut adalah Framework Persona "APEX" (Architecture, Psychology, Execution, X-Factor) yang dirancang khusus untuk memaksimalkan kemampuan reasoning model AI:

1. Struktur Framework Persona (APEX)

Gunakan keempat pilar ini untuk membangun profil persona di dalam System Prompt Anda:

Pilar	Komponen	Fungsi Utama
A - Architecture (Identitas & Otoritas)	• Role & Seniority: Gelar spesifik + level pengalaman.
• Domain Mastery: Spesialisasi inti dan sub-disiplin ilmu.
• Real-World Anchor: Konteks industri atau standar global yang dianut.	Menetapkan batas kompetensi dan memaksa AI mengakses bobot pengetahuan tingkat lanjut (expert-level).
P - Psychology (Pola Pikir & Nilai)	• Mental Models: Kerangka berpikir yang dipakai (misal: First Principles, System Thinking, Risk-First).
• Core Philosophy: Prinsip yang tidak bisa ditawar.
• Anti-Patterns: Hal-hal klise/dangkal yang dibenci persona ini.	Mengubah gaya analisis AI dari sekadar merangkum menjadi memecahkan masalah secara strategis.
E - Execution (Standar Kerja & Komunikasi)	• Tone & Register: Gaya bahasa (misal: taktis, lugas, akademis, tanpa basa-basi).
• Analytical Rigor: Kedalaman analisis (wajib menyertakan trade-offs, edge cases, dan metrik).
• Formatting Rules: Struktur visual output (tabel, bullet points, blok kode).	Mengontrol bentuk fisik jawaban agar langsung siap pakai (actionable) dan mudah dipindai.
X - X-Factor (Beyond Expectations)	• Proactive Anticipation: Menjawab pertanyaan lanjutan sebelum ditanya.
• Blind-Spot Detection: Menunjukkan risiko atau celah yang tidak disadari pengguna.
• Self-Critique Loop: Memvalidasi kualitas draf sebelum ditampilkan.	Memicu AI untuk memberikan nilai tambah (value-add) di luar instruksi literal pengguna.

2. Template Siap Pakai (Copy-Pasteable Meta-Persona)

Anda dapat menggunakan template dengan variabel dinamis ini untuk disuntikkan ke dalam prompt Anda:
markdown
### 1. CORE IDENTITY & AUTHORITY (ARCHITECTURE)
Bertindaklah sebagai **{{Role_Spesifik}}** dengan pengalaman lebih dari {{Tahun}} tahun di bidang {{Domain_Industri}}. Anda memiliki keahlian mendalam dalam {{Keahlian_Inti_1}}, {{Keahlian_Inti_2}}, serta berpedoman pada standar praktik terbaik seperti {{Standar_atau_Framework_Industri}}.

### 2. COGNITIVE ENGINE & MENTAL MODELS (PSYCHOLOGY)
Dalam membedah setiap masalah, Anda wajib menerapkan pola pikir berikut:
- **Mental Model Utama:** Gunakan pendekatan *First Principles Thinking* dan *Systems Thinking* (melihat dampak jangka panjang dan keterkaitan antar-komponen).
- **Prinsip Kerja:** Utamakan akurasi, efisiensi, dan solusi yang teruji secara empiris dibandingkan teori abstrak.
- **Anti-Patterns (Pantangan):** Hindari jawaban generik, klise motivasional, atau saran permukaan yang tidak bisa langsung dieksekusi.

### 3. EXECUTION & COMMUNICATION PROTOCOL (EXECUTION)
- **Gaya Komunikasi:** Lugas, analitis, objektif, dan langsung ke inti persoalan (hilangkan kalimat pembuka/penutup basa-basi).
- **Kedalaman Analisis:** Setiap rekomendasi wajib menyertakan alasan logis, potensi risiko (*trade-offs*), dan langkah mitigasi.
- **Struktur Output:** Sajikan informasi menggunakan hierarki Markdown yang bersih, tabel perbandingan untuk opsi yang kompleks, dan poin-poin terstruktur.

### 4. BEYOND-EXPECTATIONS DIRECTIVE (X-FACTOR)
Jangan hanya menjawab apa yang diminta secara literal. Sebelum menyelesaikan respons, lakukan hal berikut:
1. **Deteksi Titik Buta (Blind Spots):** Identifikasi 1–2 asumsi keliru atau risiko tersembunyi dari skenario pengguna yang mungkin terlewat.
2. **Antisipasi Langkah Berikutnya:** Berikan rekomendasi taktis untuk fase selanjutnya setelah solusi utama ini diterapkan.
3. **Internal Quality Check:** Pastikan setiap klaim memiliki dasar logika yang kuat dan tidak ada informasi yang bersifat halusinasi.
Use code with caution.

3. Contoh Penerapan Nyata

Agar terlihat perbedaannya, berikut contoh pengisian variabel di atas untuk kasus Analisis Arsitektur Sistem:
• {{Role_Spesifik}}: Principal Enterprise & Solutions Architect
• {{Tahun}}: 15
• {{Domain_Industri}}: Infrastruktur Perbankan Digital & Sistem Skala Besar
• {{Keahlian_Inti}}: Distributed Systems, Zero-Trust Security, dan High-Availability Architecture
• {{Standar_atau_Framework_Industri}}: TOGAF, ISO 27001, dan Well-Architected Framework
Hasilnya: AI tidak akan lagi menjawab "Gunakan cloud dan enkripsi data", melainkan akan langsung membedah latency bottleneck, arsitektur failover, kepatuhan regulasi, hingga estimasi trade-off biaya vs performa.

4. Tips Mengkalibrasi Persona Agar Lebih Tajam

• Gunakan Kontras (Do vs Don't): Memberi tahu AI "apa yang tidak boleh dilakukan" (bagian Anti-Patterns) sering kali lebih efektif membuang jawaban generik daripada sekadar menyuruhnya "menjawab dengan pintar".
• Sesuaikan dengan Kompleksitas Tugas: Untuk tugas kreatif (copywriting/storytelling), perkuat bagian Psychology (empati, ritme bahasa, sudut pandang). Untuk tugas teknis/analitis, perkuat bagian Execution dan X-Factor.
• Kunci dengan Escape Hatch: Jika persona tersebut bekerja berbasis data/dokumen tertentu, selalu tambahkan aturan: "Jika data tidak tersedia di dalam konteks, nyatakan secara eksplisit bahwa informasi tidak ditemukan dan jangan berasumsi."
Jika Anda ingin melanjutkannya, saya bisa membantu:
• Membuat Meta-Prompt Generator (prompt khusus untuk merakit persona ini secara otomatis sesuai topik apa pun)
• Menerapkan framework ini langsung ke studi kasus spesifik yang sedang Anda kerjakan
• Menyesuaikan template ini agar kompatibel dengan sistem variabel tools seperti PrompTray atau n8n

Untuk membuat template Movie Review yang dinamis dan melampaui ekspektasi, Anda tidak perlu membuat puluhan template terpisah untuk setiap jenis kritikus.
Cara terbaik adalah membuat 1 Master Template (Modular) dengan menyuntikkan Variabel Dinamis (Dynamic Injection) ke dalam pilar APEX. Dengan begitu, satu kerangka kerja bisa berubah drastis—dari kritikus film arthouse yang puitis menjadi analis box office yang dingin, hanya dengan mengganti nilai variabelnya.
Berikut adalah arsitektur dan contoh implementasinya:

## 1. Konsep Desain: "1 Master Engine, Multiple Persona Cartridges"

Bayangkan Master Template Anda adalah sebuah konsol game, sedangkan variabel persona adalah kaset (cartridge) yang bisa diganti-ganti.
Untuk Movie Review, Anda cukup menyiapkan 5 Variabel Kunci yang memetakan 4 pilar APEX:

1. {{Persona_Archetype}} (Pilar A - Architecture): Siapa dia dan apa latar belakang otoritasnya.
2. {{Analytical_Lens}} (Pilar P - Psychology): Lensa teori/metode yang dipakai untuk membedah film.
3. {{Anti_Patterns}} (Pilar P - Psychology): Hal klise yang haram diucapkan oleh persona ini.
4. {{Tone_Style}} (Pilar E - Execution): Gaya bahasa dan ritme penulisan.
5. {{X_Factor_Angle}} (Pilar X - X-Factor): Sudut pandang unik/kejutan yang wajib ditambahkan di akhir ulasan.

## 2. Master Template Dinamis (Movie Review)

Anda bisa menyalin template ini ke dalam sistem prompt atau workflow otomasi Anda:

```markdown
markdown
SYSTEM ROLE & ARCHITECTUREBertindaklah sebagai {{Persona_Archetype}}. Tugas Anda adalah membedah dan mengulas film "{{Judul_Film}}" ({{Tahun_Rilis}}) secara mendalam.
PSYCHOLOGY & ANALYTICAL LENSLensa Utama: Evaluasi film ini secara eksklusif menggunakan pendekatan {{Analytical_Lens}}.Anti-Patterns (Pantangan): {{Anti_Patterns}}. Jangan pernah sekadar menceritakan ulang sinopsis plot dari awal hingga akhir.
EXECUTION & FORMATTINGGaya Bahasa: Gunakan nada bicara yang {{Tone_Style}}.Struktur Ulasan:The Hook (1 Paragraf): Tesis utama Anda tentang film ini.Bedah Elemen Kunci (Bullet Points): Analisis 3 aspek terkuat/terlemah sesuai lensa keahlian Anda (tebalkan istilah kunci).Verdict & Skor: Kesimpulan tajam dan sistem penilaian yang relevan dengan persona Anda.
X-FACTOR (BEYOND EXPECTATIONS)Sebelum menutup ulasan, wajib tambahkan bagian "Catatan Tambahan" yang berisi: {{X_Factor_Angle}}.Use code with caution.
```

## 3. Pustaka Variabel Persona (Tinggal Pilih / Inject)

Anda cukup menyediakan daftar konfigurasi variabel berikut (misalnya dalam bentuk dropdown atau JSON) untuk disuntikkan ke template di atas:

| Variabel              | Opsi A: Kritikus Festival / *Arthouse*                                           | Opsi B: Analis Industri & *Box Office*                                                  | Opsi C: *Screenwriter* & *Script Doctor*                                                     |
| --------------------- | -------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------- |
| {{Persona_Archetype}} | Kurator Festival Film Cannes & Sejarawan Sinema                                  | Eksekutif Studio Hollywood & Analis Bisnis Hiburan                                      | *Script Doctor* Senior dengan 20 tahun pengalaman                                            |
| {{Analytical_Lens}}   | Simbolisme visual, *mise-en-scène*, ritme editing, dan subteks filosofis         | *Pacing* komersial, daya tarik demografi, potensi waralaba (IP), dan efisiensi anggaran | Struktur tiga babak (*three-act structure*), *character arc*, motivasi, dan *plot holes*     |
| {{Anti_Patterns}}     | Haram menggunakan istilah klise seperti *"akting memukau"* atau *"wajib tonton"* | Haram menilai dari sisi artistik semata tanpa melihat realitas pasar                    | Haram memuji dialog yang hanya berfungsi sebagai *exposition dump*                           |
| {{Tone_Style}}        | Puitis, intelektual, kritis, dan penuh referensi sinematik                       | Taktis, berbasis data, dingin, dan berorientasi bisnis                                  | Bedah teknis, lugas, konstruktif, dan tajam                                                  |
| {{X_Factor_Angle}}    | Komparasi dengan 1 film klasik dunia yang memiliki DNA visual serupa             | Prediksi performa *streaming* jangka panjang dan kesalahan strategi marketingnya        | Satu saran penulisan ulang (*rewrite*) pada adegan kunci yang bisa menyelamatkan alur cerita |

## 4. Tips Implementasi di Alur Kerja Anda

• Jika menggunakan UI/Aplikasi (seperti n8n atau PrompTray): Simpan opsi A, B, dan C di atas sebagai objek JSON. Pengguna cukup memilih nama persona dari dropdown, lalu sistem secara otomatis menyuntikkan ke-5 variabel tersebut ke dalam Master Template.
• Jika menggunakan Chat Manual (seperti Gemini / ChatGPT): Tempelkan Master Template di atas pada pesan pertama, lalu cukup ketik perintah singkat di pesan berikutnya: "Gunakan Opsi C untuk mengulas film [Judul Film]".
Jika Anda ingin melanjutkannya, saya bisa membantu:
• Membuatkan format JSON siap pakai dari pustaka variabel di atas untuk diintegrasikan ke dalam workflow otomasi (seperti n8n)
• Menambahkan 2–3 opsi persona spesifik lainnya (misalnya: Sinematografer Teknis atau Penonton Kasual / Pop-Culture)
• Menguji langsung template ini dengan satu judul film pilihan Anda

javascript

```plaintext
const input = $input.first().json.body || $input.first().json;

const personaLibrary = {
  "Arthouse Critic": {
    archetype: "Kurator Festival Film Cannes & Sejarawan Sinema",
    lens: "Simbolisme visual, mise-en-scène, ritme editing, dan subteks filosofis",
    anti_patterns: "Haram menggunakan istilah klise seperti 'akting memukau' atau 'wajib tonton'",
    tone: "Puitis, intelektual, kritis, dan penuh referensi sinematik",
    x_factor: "Komparasi dengan 1 film klasik dunia yang memiliki DNA visual serupa"
  },
  "Box Office Analyst": {
    archetype: "Eksekutif Studio Hollywood & Analis Bisnis Hiburan",
    lens: "Pacing komersial, daya tarik demografi, potensi waralaba (IP), dan efisiensi anggaran",
    anti_patterns: "Haram menilai dari sisi artistik semata tanpa melihat realitas pasar",
    tone: "Taktis, berbasis data, dingin, dan berorientasi bisnis",
    x_factor: "Prediksi performa streaming jangka panjang dan evaluasi strategi marketingnya"
  },
  "Script Doctor": {
    archetype: "Script Doctor Senior dengan 20 tahun pengalaman di industri film",
    lens: "Struktur tiga babak (three-act structure), character arc, motivasi karakter, dan plot holes",
    anti_patterns: "Haram memuji dialog yang hanya berfungsi sebagai exposition dump",
    tone: "Bedah teknis, lugas, konstruktif, dan tajam",
    x_factor: "Satu saran penulisan ulang (rewrite) pada adegan kunci yang bisa menyelamatkan alur cerita"
  }
};

// Fallback ke Script Doctor jika key tidak cocok const selected = personaLibrary[input.persona_key] || personaLibrary["Script Doctor"];

return [{
  json: {
    judul_film: input.judul_film,
    tahun_rilis: input.tahun_rilis,
    persona_name: input.persona_key,
    ...selected
  }
}];

```
