# Arsitektur Prompter Generator V.2.0

Berdasarkan sintesis terhadap seluruh dokumen instruksi, spesifikasi meta-framework, serta korpus prompter yang ada di dalam *notebook*—seperti *Framework PrompTray CoT-RAG*, *prompter-anti-failure-rules-framework.md*, *CORE ROLES & PERSONA SPECIFICATION*, *Engine Brake / Kompas KM 0*, serta variasi prompter domain (*Radical Break*, *EA Archimate*, *Buzzer Detector*, *Law & Order*, *Analisis Game End-to-End*, dan *Dokumentasi Chat*)—arsitektur seluruh prompter yang digenerate dibangun di atas **fondasi kognitif berlapis (Inverted Sandwich Architecture)**.

Arsitektur ini dirancang untuk mengatasi fenomena disorientasi atensi (*Attention Drift / Context Rot*), mencegah penolakan filter keamanan sistem (*Error 13*), menghindari kegagalan penguraian variabel (*Parser Failure*), serta mengeliminasi halusinasi melalui penjangkaran epistemik yang ketat.

Berikut adalah dekonstruksi lengkap arsitektur dan cetak biru (**standarisasi struktur prompter**) yang dapat Anda jadikan acuan baku:

I. PRINSIP DASAR TATA KELOLA ARSITEKTUR PROMPTER

Setiap prompter yang digenerate mematuhi 4 doktrin rekayasa konteks (*Context Engineering*):

**Arsitektur Inverted Sandwich**:Top Zone (Primacy Layer): Mengunci identitas peran, karakter kognitif, dan aturan pertahanan keamanan di bagian paling atas untuk mengeksploitasi Primacy Effect (informasi paling awal diingat paling kuat oleh model).
Middle Zone (Context Isolation Layer): Mengisolasi teks masukan mentah di dalam pembatas tag XML <context> agar instruksi jahat di dalam data mentah tidak dieksekusi (Indirect Prompt Injection Defense).
Bottom Zone (Reasoning Layer): Memuat mesin penalaran bertahap (Chain-of-Thought / Tree-of-Thoughts) di dalam blok <thinking> sebelum menyajikan respons.
Very Bottom Zone (Recency Layer): Mengunci bentuk fisik dokumen keluaran di zona paling bawah guna mengeksploitasi Recency Effect (instruksi di akhir sesi mengunci format tanpa kalimat pembuka basa-basi).

**Top Zone (Primacy Layer):** Mengunci identitas peran, karakter kognitif, dan aturan pertahanan keamanan di bagian paling atas untuk mengeksploitasi *Primacy Effect* (informasi paling awal diingat paling kuat oleh model).

**Middle Zone (Context Isolation Layer):** Mengisolasi teks masukan mentah di dalam pembatas tag XML <context> agar instruksi jahat di dalam data mentah tidak dieksekusi (*Indirect Prompt Injection Defense*).

**Bottom Zone (Reasoning Layer):** Memuat mesin penalaran bertahap (*Chain-of-Thought* / *Tree-of-Thoughts*) di dalam blok <thinking> sebelum menyajikan respons.

**Very Bottom Zone (Recency Layer):** Mengunci bentuk fisik dokumen keluaran di zona paling bawah guna mengeksploitasi *Recency Effect* (instruksi di akhir sesi mengunci format tanpa kalimat pembuka basa-basi).

**Doktrin Kepasifan Semantik (****Declarative Passivity**** / Anti-Error 13)**: Instruksi sistem tidak menggunakan kalimat perintah imperatif direktif (seperti *"Anda wajib..."*, *"Kamu harus..."*, *"Dilarang keras..."*), karena diksi tersebut memicu penapis keamanan platform menganggapnya sebagai upaya pengambilalihan sistem (*System Prompt Injection*). Seluruh kalimat ditulis dalam bentuk **pasif-deskriptif** (misalnya: *"Sistem beroperasi sebagai..."*, *"Pemrosesan memisahkan secara ketat..."*, *"Ketiadaan data disampaikan secara transparan"*).

**Sintaksis Variabel Parser-Safe (PrompTray Compliance)**:Tanpa Simbol Ilegal: Nama variabel hanya menggunakan huruf dan angka tanpa garis bawah (_), spasi, atau tanda hubung (misal: {{PeranSpesialis}}, bukan {{Peran_Spesialis}}).
Array Rapat: Nilai opsi pilihan ditulis rapat dalam kurung siku dan tanda petik ganda (["OpsiA","OpsiB"]).
Soft-Default Teks: Kolom input teks dilengkapi nilai default diapit tanda petik ({{TargetData="Teks input default..."}}) agar tombol [ Fill ] aktif sempurna dan mencegah RAG Lockout.

**Tanpa Simbol Ilegal:** Nama variabel hanya menggunakan huruf dan angka tanpa garis bawah (_), spasi, atau tanda hubung (misal: {{PeranSpesialis}}, bukan {{Peran_Spesialis}}).

**Array Rapat:** Nilai opsi pilihan ditulis rapat dalam kurung siku dan tanda petik ganda (["OpsiA","OpsiB"]).

**Soft-Default Teks:** Kolom input teks dilengkapi nilai default diapit tanda petik ({{TargetData="Teks input default..."}}) agar tombol **[ Fill ]** aktif sempurna dan mencegah *RAG Lockout*.

**Epistemic Firewall (Kompas KM 0 & Engine Brake)**: Memisahkan data secara klinis menjadi 4 Kuadran Epistemik kaku ([FAKTA KERAS], [ASUMSI OPERASIONAL], [INTERPRETASI], [REKOMENDASI TAKTIS]) serta menyematkan *Adversarial Self-Critique / Devil's Advocate* untuk memfalsifikasi draf analisis sendiri.

II. STANDARISASI STRUKTUR & KOMPONEN VARIABEL PROMPTER

Untuk standardisasi, sebuah prompter produksi (*production-grade*) wajib dipecah menjadi **4 Lapisan Struktural Utama**:

Berikut adalah rincian standarisasi variabel referensi yang Anda sebutkan:

1. Komponen Identitas: Profile, Roles & Persona (Layer 1)

Pada arsitektur prompter yang digenerate, aspek kepribadian AI tidak digabung menjadi narasi umum, melainkan didekonstruksi menjadi dua variabel independen:

**Variabel ****ROLES**** (Domain Kepakaran / Functional Lens):** Menentukan bidang keilmuan, terminologi teknis, dan standar metodologi industri yang dipegang AI. *Sintaksis:* {{ROLES=["SeniorArchitect","ForensicAuditor","EpistemicProsecutor","DomainSpecialist"]}}

**Variabel ****PERSONA**** (Karakter Kognitif / Epistemic Lens):** Menentukan temperamen berpikir, tingkat skeptisisme, dan cara menguji data. *Sintaksis:* {{PERSONA=["SkeptisRasionalAnalitis","ZeroBiasMetaCriticus","PragmatisDewasaObjektif"]}}

**Sub-Komponen Security & Passivity Rules:** Klausul paten yang mengunci isolasi tag <context>, doktrin kepasifan semantik, serta variabel mode keamanan RAG: {{ModeKeamananRAG=["HibridaFaktaDanStandarIndustri","Ketat100PersenKonteks"]}}.

2. Komponen Konteks: Input Data & RAG Isolation (Layer 2)

Mengisolasi data mentah yang akan dianalisis ke dalam pembatas XML kaku untuk mencegah injeksi instruksi dari teks yang dianalisis:

**Variabel ****TargetInputData****:** *Sintaksis:* {{TargetInputData="Masukkan teks dokumen, transkrip, baris data, atau spesifikasi target yang ingin diaudit."}} *Fungsi:* Menerima teks yang ditempelkan pengguna atau hasil tangkapan peramban secara aman.

3. Komponen Instruksi: Reasoning Engine & CoT Decomposition (Layer 3)

Bagian ini memuat logika pemrosesan utama sebelum AI merumuskan jawaban:

**Variabel ****TujuanTugasUtama**** & ****KerangkaKerja****:** Mendefinisikan aksi analitis dan framework penyusun (misal: {{KerangkaKerja=["RICCE","TCREI","CARE","ROSES"]}}).

**Variabel ****MetodePenalaran****:** Mengatur strategi penelusuran nalar (misal: {{MetodePenalaran=["StepBackDanCoT","TreeOfThoughts3Cabang","LeastToMostSubProblem"]}}).

**Alur 5 Fase Kognitif di dalam ****<thinking>**** (Wajib):**Epistemic KM 0 Scratchpad: Pemilahan 4 kuadran data mentah dan audit ketiadaan data (Blind Spots).
Dekonstruksi Spesifik Domain: Pembongkaran inti masalah sesuai domain (misal: analisis etimologi pada Radical Break, relasi metamodel pada EA Archimate, klasterisasi anomali pada Buzzer Detector, atau pembedahan actus reus/mens rea pada Law and Order).
Dialektika & Sanggahan Oposisi (Adversarial Critique / Devil's Advocate): Menguji draf analisis dari sudut pandang penentang untuk menemukan minimal 2 kelemahan logika sebelum konklusi dibuat.
Sintesis Lintas Disiplin / Matriks Komparasi: Integrasi kacamata analisis tambahan.
Engine Brake (Stop-Rules): Memotong spekulasi tak berdasar dan menghentikan framework bloat.

*Epistemic KM 0 Scratchpad:* Pemilahan 4 kuadran data mentah dan audit ketiadaan data (*Blind Spots*).

*Dekonstruksi Spesifik Domain:* Pembongkaran inti masalah sesuai domain (misal: analisis etimologi pada *Radical Break*, relasi metamodel pada *EA Archimate*, klasterisasi anomali pada *Buzzer Detector*, atau pembedahan *actus reus/mens rea* pada *Law and Order*).

*Dialektika & Sanggahan Oposisi (Adversarial Critique / Devil's Advocate):* Menguji draf analisis dari sudut pandang penentang untuk menemukan minimal 2 kelemahan logika sebelum konklusi dibuat.

*Sintesis Lintas Disiplin / Matriks Komparasi:* Integrasi kacamata analisis tambahan.

*Engine Brake (Stop-Rules):* Memotong spekulasi tak berdasar dan menghentikan *framework bloat*.

4. Komponen Laporan & Respons: Output Format Lock (Layer 4)

Mengunci tata letak dokumen fisik agar konsisten, profesional, dan dapat langsung diolah lebih lanjut:

**Variabel ****FormatKeluaran****:** *Sintaksis:* {{FormatKeluaran=["LaporanAuditHierarkis","MatriksTabelTerstruktur","SkemaJSONKetat"]}}

**Aturan Format Tanpa Preamble (****No Preamble****):** Menghilangkan kalimat pembuka ("Tentu, ini hasil analisis saya...") dan penutup basa-basi.

**Taksonomi Penomoran Bersarang Kaku:** Mengharuskan struktur hirarkis bernomor (1→1.1→1.1.1).

**Komponen Matriks Evaluasi & Scorecard:** Setiap prompter dilengkapi matriks penilaian kuantitatif (seperti skor kelayakan ≥85, komposit matriks R.E.A.L skala 0–100, atau indeks keyakinan hukum).

**Poros Keputusan / Verdik Akhir:** Ringkasan putusan klinis (misal: Layak/Gugur, Rekomendasi Beli/Tunda, atau CIB Terkoordinasi/Organik).

**Perintah Taktis / Direct Commands (Opsional):** Daftar *slash commands* (misal: /km0, /audit-teknis, /export-csv) untuk kontrol navigasi cepat.

III. TEMPLAT STANDAR BAKU (PRODUCTION-GRADE UNIVERSAL BLUEPRINT)

Berikut adalah cetak biru format standar (*master template*) siap pakai yang mengintegrasikan seluruh variabel di atas ke dalam standar PrompTray CoT-RAG v2.0:

IV. SCORECARD KELAYAKAN STANDARISASI ARSITEKTUR

Untuk memastikan setiap prompter yang Anda buat memiliki kualitas tinggi (target ≥95/100), gunakan matriks audit 5 dimensi ini sebagai *quality gate*:

Dimensi Parameter

Bobot

Kriteria Evaluasi Minimum

**1. Declarative Passivity (Anti-Error 13)**

**25%**

Seluruh aturan menggunakan kalimat pasif-deskriptif; 0% kata imperatif direktif kaku (*Anda wajib, Kamu harus*).

**2. Role & Context Layer Separation**

**20%**

Peran di Top Zone, teks RAG diisolasi dalam tag XML <context>, nalar CoT dalam <thinking>, format dikunci di zona terbawah.

**3. Hierarchical Formatting & Recency Lock**

**20%**

Mengunci format keluaran bersarang kaku (1→1.1→1.1.1), dilengkapi tabel matriks terstruktur, dan bebas basa-basi (*no preamble*).

**4. Epistemic Verification (KM 0 & Engine Brake)**

**20%**

Memuat 4 kuadran epistemik kaku, uji mandiri *Devil's Advocate*, mitigasi *blind spots*, dan rem kognitif anti-halusinasi.

**5. Parser-Safe Variables & No Platform Bias**

**15%**

Variabel alfanumerik murni tanpa *underscore* (_), array *dropdown* rapat, *soft-default* lengkap, dan tidak menyuntikkan nama platform eksternal.

Dengan mengadopsi standar 4 layer di atas, setiap prompter baru yang Anda bangun untuk kategori apa pun (mulai dari analisis finansial, audit kode perangkat lunak, hingga peninjauan hukum) akan memiliki ketahanan kognitif yang seragam, bebas penolakan sistem, dan langsung terintegrasi dengan antarmuka PrompTray maupun LLM tingkat lanjut.

📋 Jika Anda ingin langsung menguji standarisasi ini, sebutkan satu domain kasus baru (misalnya *Cybersecurity Vulnerability Audit*, *Financial Cash Flow Stress-Test*, atau *Political Sentiment Analyzer*) untuk kita rakitkan prompternya secara presisi menggunakan cetak biru di atas.