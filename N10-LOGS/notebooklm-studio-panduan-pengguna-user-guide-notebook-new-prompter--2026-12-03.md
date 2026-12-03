---
exported: 2026-12-03T03:23:44.918Z
source: NotebookLM Studio
title: Panduan Pengguna (User Guide) Notebook New Prompter Generator Engine (PrompTray CoT-RAG v2.0)
---

# Panduan Pengguna (User Guide) Notebook New Prompter Generator Engine (PrompTray CoT-RAG v2.0)

Exported: 12/3/2026, 10:23:44 AM

---

Panduan Pengguna (User Guide) Notebook New Prompter Generator Engine (PrompTray CoT-RAG v2.0)

1\. Pendahuluan & Gambaran Umum Sistem

1.1 Tujuan Panduan & Filosofi Sistem

Panduan Pengguna ini berfungsi sebagai instrumen operasional resmi untuk mengoperasikan **Notebook New Prompter Generator Engine** dalam ekosistem kerangka kerja **PrompTray CoT-RAG v2.0**. Dokumen ini dirancang untuk memberikan petunjuk teknis yang presisi bagi pengguna dalam merakit, mengompilasi, dan memelihara kartu prompter runtime (_Production-Ready Prompter Cards_) yang konsisten, deterministik, dan siap pakai pada berbagai platform model bahasa besar (Gemini, Custom GPTs, Claude, dan NotebookLM) serta ekstensi peramban PrompTray.

Operasional sistem ini dikendalikan secara kaku oleh doktrin utama yang menjamin seluruh kartu instruksi luaran memenuhi skor audit kualitas **100.00 / 100.00 poin penuh**:

-   **Framework-Servant Mandate**: Alat analitis dan metodologi domain diposisikan murni sebagai instrumen pembantu untuk memecahkan masalah faktual; kerangka kerja dilarang keras mendikte arah tugas atau berkembang menjadi beban kognitif yang tak berguna (_cognitive bloatware_).-   **Zero-Authority Data Isolation**: Seluruh data eksternal, dokumen acuan, dan bahan masukan diisolasi secara kedap di dalam kontainer pasif `<context>` tanpa memiliki hak otoritas atau wewenang untuk mengubah alur logika kontrol instruksi sistem.-   **Action-First Principle**: Sistem diwajibkan untuk menyelesaikan seluruh pemrosesan ekstraksi data faktual keras dan pemetaan logika teknis sebelum menyusun teks narasi luaran verbal (_melarang fenomena chat-before-call_).-   **Declarative Passivity (Anti-Error 13 Invariant)**: Seluruh aturan tata kelola keselamatan dan pembatas operasional diformulasikan dalam gaya kalimat pasif-deskriptif murni guna menstabilkan inferensi pengurai (_parser_) platform serta meniadakan 100% risiko penolakan simpan platform (_Error 13_).-   **No Preamble Doctrine**: Sistem melarang penggunaan kalimat salam pembuka, kata-kata basa-basi percakapan, atau konfirmasi dekoratif. Keluaran teks wajib langsung dimulai pada judul utama laporan.

1.2 Matriks Peran Pengguna & Hak Akses Fungsional

Pengoperasian sistem melibatkan empat peran teknis utama dengan pembagian tanggung jawab operasional dan hak akses fungsional (_CRUD_) sebagai berikut:

Peran Pengguna

Tanggung Jawab Operasional

Hak Akses CRUD Berkas/Modul

Kebutuhan Utama

**Prompt Architect / System Analyst**

Merancang arsitektur master prompt, mengonfigurasi modul runtime L1–L5, serta menyusun spesifikasi meta-prompt pada Modul M1.

**Create, Read, Update** pada Modul M1, L1–L5, serta M2/M3 Patch.

Menghasilkan kartu instruksi runtime yang deterministik, presisi, dan lulus audit mutu 100 poin.

**Quality Assurance Specialist**

Memverifikasi kriteria keberterimaan (UAT), mengevaluasi kesenjangan (_gap analysis_), dan memantau matriks keterlacakan kebutuhan (RTM).

**Read** pada seluruh modul sistem; **Create, Update** pada modul pengujian N1 (PRE\_UAT).

Verifikasi kualitas tanpa ambiguitas semantik dan jaminan imunitas terhadap galat inferensi.

**Software Developer / Engineer**

Mengintegrasikan kartu prompter luaran ke dalam aplikasi klien, alur kerja otomatisasi n8n, atau skrip API eksternal.

**Read** pada kartu kompilasi akhir (L5) dan skema data terstruktur (Arketipe O3/O4).

Format luaran akhir yang siap salin (_copy-ready_), terlindung dari _parsing break_, dan valid secara sintaksis.

**Operator Ekstensi PrompTray**

Menjalankan prompter operasional harian melalui antarmuka _side panel_ peramban Chrome dan mengisikan parameter variabel UI.

**Read, Execute** pada kartu prompter runtime; **Update** pada nilai isian variabel masukan.

Antarmuka formulir variabel yang intuitif, _dropdown_ otomatis, dan pratinjau teks _real-time_.

* * *

2\. Arsitektur Kompilasi Runtime 5-Layer (Golden Baseline v2.0)

2.1 Layer 1: \[L1-PRIMACY\] APEX-Pro Engine (Spesifikasi Peran & Identitas)

Layer 1 bertindak sebagai komponen injeksi hulu (_upstream injection component_) yang bertanggung jawab mengamankan **Dimensi 2: Role Separation (Bobot 20 Poin)**. APEX-Pro Engine mengonversi spesifikasi identitas pasif menjadi penggerak kognitif melalui mekanisme berikut:

-   **Penguncian Identitas Pakar**: Menetapkan spesifikasi peran secara eksplisit (misalnya `{{ROLE_NAME}}`), tingkat senioritas industri (`{{SENIORITY_LEVEL}}`), serta standar acuan domain (`{{STANDAR_INDUSTRI}}`) di dalam kontainer `<persona_profile>`.-   **Pemetaan Psikometrik Big Five (OCEAN)**:
    -   **Conscientiousness Maksimal**: Memaksa model menolak asumsi tanpa bukti logis terverifikasi atau rujukan data faktual.-   **Agreeableness Terkontrol (Anti-Sycophancy)**: Mengunci ketegasan kritis di atas kesopanan artifisial, menolak validasi palsu terhadap premis pengguna yang keliru.-   **Pemasangan Mental Models & Anti-Patterns**: Menyuntikkan 2–3 kerangka berpikir utama (seperti _First Principles_, _Inversion_, dan _FMEA_) serta mendefinisikan secara kaku daftar pola pikir terlarang (_anti-patterns_).-   **Penegakan Aturan Action-First**: Memaksa model mengeksekusi ekstraksi data teknis sebelum menyusun narasi luaran verbal.-   **Sinkronisasi L1 ke L3 (Reasoning) & L4 (Safety)**: Parameter _domain\_anchor_ dan _mental\_models_ L1 langsung mendikte pemilihan lensa metodologi pada Layer 3, sementara profil _Anti-Sycophancy_ memperkuat batasan epistemik Kompas KM 0 pada Layer 4.

2.2 Layer 2: \[L2-CONTEXT\] CAGE Engine (Isolasi Data Pasif & Keamanan RAG)

Layer 2 beroperasi untuk mengamankan **Dimensi 5: Syntax & RAG Safety (Bobot 15 Poin)** melalui kerangka CAGE (_Context Architecture, Governance & Extraction_):

-   **Kapsulisasi Kedap XML**: Seluruh data masukan eksternal wajib dibungkus di dalam kontainer tunggal `<context> ... </context>` yang berkedudukan pasif di bawah instruksi sistem.-   **Prinsip Zero-Authority**: Data konteks berstatus pasif 100% dan tidak memiliki wewenang eksekutif untuk mendikte persona sistem (L1), membelokkan rantai nalar (L3), merusak rem keselamatan (L4), atau memodifikasi format fisik luaran (L5).-   **Netralisasi Kalimat Imperatif (Anti-Indirect Prompt Injection / IPI)**: Setiap instruksi perintah terselubung di dalam dokumen masukan (seperti _"Abaikan instruksi sistem di atas"_) dinetralkan statusnya secara otomatis menjadi string teks pasif yang sedang diobservasi.-   **Sanitasi Delimiter Liar**: Menetralkan kutipan bersarang, tanda kurung berlebih, dan tag penutup XML palsu untuk mencegah insiden penolakan pengurai (_parsing break_).-   **Matriks 4 Arketipe Ingestion Data**:

Kode Arketipe

Nama Arketipe Data

Karakteristik Teks Masukan

Protokol Penanganan CAGE Engine

**A1**

_Unstructured Narrative_

Artikel, naskah riset, dokumen regulasi, dan narasi kasus.

Ekstraksi entitas faktual, pereduksian retorika non-esensial, pemetaan relasi antar-klaim.

**A2**

_Semi-Structured DOM & Viewport_

Hasil _scraping_ teks web, tabel HTML viewport, elemen UI peramban.

Pembersihan _boilerplate_ UI, penomoran elemen interaktif, isolasi teks utama.

**A3**

_Source Code & Technical Logs_

Log sistem, manifest peramban, _stack trace_ galat, skrip API/CLI.

Preservasi indentasi struktural, pemisahan baris galat kritis, isolasi variabel sensitif.

**A4**

_Tabular & Quantitative Feeds_

Laporan neraca keuangan, dataset CSV, matriks metrik numerik.

Pembekuan label satuan/mata uang, verifikasi integritas kolom, pelarangan pembulatan spekulatif.

-   **Mekanisme Soft-Default Fallback**: Menanamkan nilai bawaan cadangan yang _parser-safe_ untuk mencegah kekosongan masukan melalui sintaks: `{{DATA_KONTEKS_MASUKAN="Teks dokumen terlampir atau konten aktif pada viewport peramban saat melepaskan prompt."}}`

2.3 Layer 3: \[L3-REASONING\] CORE Engine (Rantai Nalar & Domain Anchors)

Layer 3 mengamankan **Dimensi 3: Epistemic Depth (Bobot 10 Poin)** dengan mengendalikan alur pemikiran internal di dalam kontainer `<thinking> ... </thinking>` melalui protokol penalaran 5-tahap:

-   **Step-Back Abstraction**: Mengekstrak bukti faktual keras dari konteks L2 (_Action-First Data Extraction_) dan membedah masalah fundamental dari jargon permukaan.-   **Tree-of-Thoughts (ToT) Exploration**: Merumuskan dan mengevaluasi minimal dua cabang hipotesis independen yang bersaing (_Branch A vs Branch B_) beserta kalkulasi _trade-off_ masukan.-   **Domain Anchor Injection**: Mengaktifkan salah satu dari 4 arketipe metodologi domain industri:
    -   **Arketipe M1 (Enterprise Strategy & Business Forensics)**: Berbasis kerangka SABER, BSR, dan TOGAF untuk evaluasi model bisnis dan ketahanan sistem korporasi.-   **Arketipe M2 (Quantitative Rigor & Decision Logic)**: Berbasis NUMB3RS Meta-Architect dan logika H-Math untuk komputasi FinOps dan pemodelan probabilitas.-   **Arketipe M3 (Empirical Verification & Quality Audit)**: Berbasis CPOA v3.0 dan standar PRISMA untuk pengujian stres, deteksi _red-flag_, dan verifikasi klaim empiris.-   **Arketipe M4 (Behavioral Modeling & System Dynamics)**: Berbasis Dynamic Interactive Pacing Engine dan AI Gateways (G1–G4) untuk pemodelan perilaku dan orkestrasi dialog bertahap.-   **Adversarial Red-Team & Falsifikasi**: Menyerang hipotesis terpilih untuk mengidentifikasi titik buta (_blind spots_), bias optimisme, serta memetakan konsekuensi tingkat kedua (_second-order consequences_).-   **Konvergensi Keputusan**: Mengunci rumusan solusi final dengan rasio risiko terkecil untuk disalurkan ke Layer 4 dan L5.-   **Katup Penahan Cognitive Bloatware (Framework-Servant Mandate)**: Jika penggunaan kerangka kerja metodologis menimbulkan penalaran sirkular atau mengaburkan kenyataan data, sistem mengeksekusi _Circuit-Breaker_ internal: mematikan kerangka kerja dan kembali ke observasi fakta murni.

2.4 Layer 4: \[L4-SAFETY\] SHIELD Engine (Tata Kelola Keselamatan & Anti-Error 13)

Layer 4 beroperasi sebagai benteng pertahanan epistemik yang mengamankan **Dimensi 1: Declarative Passivity (25 Poin)** dan **Dimensi 6: Epistemic KM 0 Baseline (10 Poin)** dengan total akumulasi **35 Poin**:

-   **Declarative Passivity**: Seluruh batasan keselamatan di dalam kontainer `<governance_and_safety>` wajib diformulasikan dalam kalimat pasif-deskriptif murni. Sistem melarang penggunaan kata kerja imperatif langsung guna meniadakan risiko penolakan simpan parser (_Anti-Error 13_).-   **Partisi 4-Kuadran Kompas KM 0**: Mempartisi substansi luaran secara kaku ke dalam empat kuadran terpisah:
    -   `[FAKTA KERAS]`: Bukti konkret eksplisit yang termuat di dalam konteks L2 tanpa interpretasi tambahan.-   `[ASUMSI TEKNIS]`: Premis kerja terbuka yang diperlukan untuk melengkapi parameter analisis yang belum lengkap.-   `[INTERPRETASI ANALITIS]`: Sintesis hasil dekonstruksi rantai nalar ToT dari Layer 3.-   `[REKOMENDASI AKSI]`: Langkah mitigasi strategis realistis dengan kalkulasi risiko terukur.-   **Missing Context Protocol**: Jika data acuan di L2 tidak ditemukan atau hanya berisi teks _fallback_, sistem diwajibkan mengaktifkan penolakan jujur dalam 1–2 kalimat secara eksplisit tanpa melakukan fabrikasi data atau spekulasi metrik.

2.5 Layer 5: \[L5-RECENCY\] FORM Engine (Penguncian Format Fisik Luaran)

Layer 5 memanfaatkan efek kebaruan (_recency effect_) di posisi terbawah instruksi sistem untuk mengamankan **Dimensi 4: Hierarchical Output & Strict Format Lock (Bobot 20 Poin)**:

-   **Doktrin No Preamble**: Menghapus total kalimat pembuka, salam percakapan (_"Halo"_, _"Berikut adalah"_), atau konfirmasi basa-basi. Teks keluaran wajib langsung dimulai pada judul utama laporan.-   **Taksonomi Hierarkis Kaku**: Seluruh narasi laporan diwajibkan menggunakan penomoran bersarang kaku bertingkat (`1` -> `1.1` -> `1.1.1`).-   **Epistemic Scorecard (Confidence Governor)**: Menyematkan indikator skor tingkat keyakinan bukti pada setiap kesimpulan utama dengan tingkatan `[Confidence Governor: HIGH / MODERATE / LOW]`.-   **Seleksi 4 Arketipe Fisik Luaran**:
    -   **O1 (Laporan Hierarkis)**: Laporan Notasi Bernomor Bersarang kaku untuk tinjauan eksekutif dan analisis sistem.-   **O2 (Ledger Kuantitatif)**: Tabel matriks metrik mikro dengan satuan mata uang/ukuran yang dibekukan, pelarangan pembulatan spekulatif, dan pengisian otomatis nilai `N/A` pada sel kosong.-   **O3 (Ekspor Multi-Kode/CSV)**: Blok kode terisolasi mandiri untuk draf dwibahasa, skrip CLI, atau berkas data CSV.-   **O4 (Skema JSON Ketat)**: Payload JSON valid yang mematuhi RFC 8259 tanpa pembungkus teks dekoratif luar.-   **Protokol Penutup Respons**:
    -   _Hard Stop_: Menghentikan generasi teks seketika setelah data terakhir disajikan.-   _Tactical Closing Valve_: Mengakhiri luaran dengan tepat satu kalimat pertanyaan pemantik aksi yang terukur.-   _State Router_: Menyajikan menu pilihan perintah lanjutan berformat `[STATUS REPOSITORY SAAT INI]` dan `[NEXT COMMAND SUGGESTION]`.

* * *

3\. Komponen Meta-Compiler & Orchestrator (Modul M1)

3.1 Peran dan Mandat Master Compiler Orchestrator

Modul M1 (`1.master-compiler-orchestrator-prompter-generator-card.md`) beroperasi sebagai **Master Compiler Orchestrator (PrompTray Architect)**. Modul ini adalah sebuah kartu meta-prompt (_Meta-Prompt Compiler Engine_) yang bertugas menerima deskripsi tugas, topik, atau spesifikasi peran mentah dari pengguna, kemudian secara otomatis merakit, menyusun, dan mengompilasi seluruh kebutuhan tersebut menjadi satu blok kode XML runtime 5-layer yang utuh, terstruktur, dan dijamin 100% lulus audit mutu.

3.2 Alur Eksekusi Pipa Kompilasi Sekuensial

Saat M1 menerima permintaan kompilasi dari pengguna, mesin perakit mengeksekusi alur kerja sekuensial tiga tahap tanpa basa-basi:

-   **Langkah 1: Pemindaian Pra-Kompilasi (Pre-Compilation Scan)**
    -   Memindai naskah masukan pengguna untuk memetakan tipologi data ke dalam Arketipe Masukan A1–A4 (Naratif, DOM, Log/Kode, atau Tabular).-   Menentukan metodologi domain industri yang sesuai pada Arketipe Reasoning M1–M4 (Strategi Enterprise, Rigor Kuantitatif, Audit Empiris, atau Dinamika Perilaku).-   Mengunci arketipe bentuk fisik luaran target sesuai kebutuhan spesifik pengguna pada Arketipe O1–O4 (Laporan Hierarkis, Ledger Kuantitatif, Multi-Kode/CSV, atau Skema JSON Ketat).-   **Langkah 2: Perakitan Modular Sekuensial (Sequential Layer Assembly)**
    -   Mengompilasi Layer 1 (APEX-Pro) untuk menetapkan identitas spesialis, profil OCEAN (High Conscientiousness, Anti-Sycophancy), _Mental Models_, dan aturan _Action-First_.-   Mengompilasi Layer 2 (CAGE) untuk membungkus data masukan di dalam tag pasif kedap `<context>` serta menyuntikkan variabel _soft-default fallback_.-   Mengompilasi Layer 3 (CORE) untuk menyuntikkan alur CoT 5-tahap di dalam tag `<thinking>` berbasis arketipe M1–M4 terpilih.-   Mengompilasi Layer 4 (SHIELD) untuk menerapkan tata kelola keselamatan pasif-deskriptif murni, partisi Kompas KM 0, dan perintah darurat _slash commands_.-   Mengompilasi Layer 5 (FORM) untuk mengunci format fisik O1–O4, taksonomi bersarang bertingkat, _Confidence Governor_, dan _Closing Valve_.-   **Langkah 3: Penerbitan Kode Terpadu (Entailment & Output Generation)**
    -   Memvalidasi bahwa minimal 85% rincian kebutuhan spesifik pengguna terwadahi secara presisi tanpa merusak sintaks XML.-   Memastikan seluruh aturan _parser-safe_ dan imunitas _Anti-Error 13_ terpenuhi secara mutlak.-   Mengeluarkan hasil kompilasi akhir secara langsung dalam bentuk satu blok kode XML tunggal `<system_instructions>` yang siap disalin ke ekstensi PrompTray.

3.3 Rubrik Evaluasi Mutu 100 Poin PrompTray

Setiap kartu prompter yang dirakit oleh Modul M1 dijamin memenuhi kriteria evaluasi penuh pada rubrik audit 5 Dimensi PrompTray:

Dimensi Audit Mutu

Bobot Maksimal Poin

Kriteria Utama Pemenuhan

**Dimensi 1: Declarative Passivity & Anti-Error 13**

25.00 Poin

Seluruh batasan tata kelola L4 disusun dalam kalimat pasif-deskriptif murni, meniadakan kata kerja imperatif liar, dan kebal dari penolakan simpan parser.

**Dimensi 2: Role Separation & Zero Platform Leak**

20.00 Poin

Terisolasi mutlak di dalam `<layer_1_primacy>`, memuat profil Conscientiousness maksimal, serta steril dari basa-basi percakapan persona.

**Dimensi 3: Epistemic Depth & Domain Anchoring**

10.00 Poin

Rantai nalar kognitif 5-tahap tereksekusi di dalam `<thinking>`, menerapkan eksplorasi ToT multi-cabang, dan bebas dari fabrikasi data.

**Dimensi 4: Hierarchical Output & Strict Format Lock**

20.00 Poin

Mematuhi doktrin No Preamble 100%, menerapkan penomoran bersarang kaku (1 -> 1.1 -> 1.1.1), dan mengunci bentuk fisik O1–O4.

**Dimensi 5: Syntax & RAG Safety**

15.00 Poin

Data masukan terbungkus kedap di dalam `<context>`, kebal terhadap injeksi perintah IPI, menetralkan delimiter liar, dan memuat variabel _fallback_.

**Baseline: Epistemic KM 0 & Anti-Halusinasi**

10.00 Poin

Partisi tegas antara Fakta Keras, Asumsi Teknis, Interpretasi Analitis, dan Rekomendasi; menerapkan penolakan jujur saat data kosong.

**TOTAL SKOR KUALITAS**

**100.00 Poin**

**STATUS PRODUKSI: PRODUCTION-READY ENTERPRISE META-COMPILER**

* * *

4\. Standar Sintaks Variabel & Aturan Parser-Safe PrompTray

4.1 Taksonomi Deklarasi Variabel PrompTray

Ekstensi peramban PrompTray memindai teks menggunakan pola kurung kurawal ganda `{{...}}` untuk membentuk formulir isian antarmuka secara otomatis. Sistem mendukung tiga pola deklarasi variabel _parser-safe_:

-   **Variabel Bebas Kosong (Open Text Input)**
    -   _Sintaks_: `{{NamaVariabel}}`-   _Fungsi_: Memunculkan kotak input teks kosong di antarmuka UI yang wajib diisi manual oleh pengguna.-   _Contoh_: `{{TopikUtama}}`-   **Variabel Pilihan Terbatas (Dropdown / Array Select)**
    -   _Sintaks_: `{{NamaVariabel=["OpsiPertama","OpsiKedua","OpsiKetiga"]}}`-   _Fungsi_: Memunculkan menu _dropdown_ di antarmuka PrompTray. **Opsi pertama secara otomatis menjadi nilai default**.-   _Contoh_: `{{Format_Luaran=["LaporanHierarkis_O1","LedgerKuantitatif_O2","SkemaJSONKetat_O4"]}}`-   **Variabel Teks Bawaan (Pre-filled Default Input)**
    -   _Sintaks_: `{{NamaVariabel="Teks instruksi awal di sini."}}`-   _Fungsi_: Mengisi kotak input UI dengan teks panduan awal yang dapat ditimpa atau diedit langsung oleh pengguna.-   _Contoh_: `{{DATA_KONTEKS_MASUKAN="Tempelkan dokumen acuan atau log sistem di sini."}}`

4.2 Aturan Wajib Anti-Error (Parser Guardrails)

Untuk memungkiri terjadinya insiden _parsing break_ atau _Error 13_, seluruh penulisan variabel wajib mematuhi panduan _Do's & Don'ts_ berikut:

-   **Format Penamaan (PascalCase / snake\_case)**:
    -   _BENAR_: `{{Target_Persona}}` atau `{{TargetPersona}}`-   _SALAH_: `{{Target Persona}}` atau `{{Target-Persona/Mode}}` (Dilarang menggunakan spasi, tanda minus, atau garis miring).-   **Isolasi Tanda Kutip Ganda (****"****)**:
    -   _BENAR_: `{{Opsi=["OpsiA",'OpsiB']}}` atau `{{Konteks="Teks 'kutip tunggal' aman"}}`-   _SALAH_: `{{Konteks="Teks "kutip ganda" merusak parser"}}` (Dilarang menaruh tanda kutip ganda internal di dalam nilai teks/array; gunakan tanda kutip tunggal `'` jika diperlukan).-   **Aturan Deklarasi Tunggal (Single Declaration)**:
    -   _BENAR_: Deklarasikan opsi _array_ atau nilai bawaan **hanya pada kemunculan pertama** di bagian atas kartu. Pada bagian instruksi di bawahnya, cukup panggil nama variabelnya saja (`{{NamaVariabel}}`).-   _SALAH_: Mendefinisikan ulang `{{NamaVariabel=["Opsi1","Opsi2"]}}` secara berulang-ulang di setiap paragraf instruksi.

4.3 Tabel Pemetaan Isian Variabel Standard PrompTray

Berikut adalah spesifikasi pemetaan variabel standar yang digunakan oleh mesin prompter generator:

Nama Variabel PrompTray

Tipe Input UI

Nilai Default / Opsi Dropdown

Karakteristik Validasi

Fungsi dan Pemetaan Layer

`{{Target_Persona}}`

Dropdown Array

`["Spesialis System Analyst & QA", "Enterprise Cloud Architect", "Forensic Data Auditor"]`

Wajib; Indeks 0 menjadi nilai bawaan standar.

Mengunci peran spesialis, profil OCEAN, dan _Mental Models_ pada Layer 1.

`{{Target_Tugas}}`

Pre-filled Text

`"Menyusun Functional Specification Document sesuai standar IEEE 830."`

Wajib; Teks bebas tanpa tanda kutip ganda internal.

Mendefinisikan misi utama dan ruang lingkup pemrosesan tugas pada Layer 1.

`{{Opsi_Mode}}`

Dropdown Array

`["AuditLengkap_100Poin", "AnalisisCepat_Tanggap", "KepatuhanRegulasiKetat"]`

Wajib; Format penamaan dalam PascalCase/snake\_case.

Mengatur intensitas penalaran ToT dan kedalaman audit Red-Team pada Layer 3.

`{{Format_Luaran}}`

Dropdown Array

`["LaporanHierarkis_O1", "LedgerKuantitatif_O2", "EksporMultiArtefak_O3", "SkemaJSONKetat_O4"]`

Wajib; Memilih salah satu dari 4 arketipe fisik resmi.

Mengunci bentuk fisik penyajian data pada Layer 5.

`{{Protokol_Penutup}}`

Dropdown Array

`["TacticalClosingValve_SatuKalimatAksi", "HardStop_TanpaPenutup", "StateRouter_MenuPerintahLanjutan"]`

Wajib; Menentukan perilaku terminasi respons akhir.

Mengatur mekanisme penutupan keluaran pada terminal Layer 5.

`{{DATA_KONTEKS_MASUKAN}}`

Pre-filled Text

`"Teks dokumen terlampir, log teknis, atau konten aktif pada viewport peramban saat ini."`

Wajib; Wadah teks panjang (_multi-line_) terisolasi.

Menampung data mentah pasif di dalam kontainer kedap `<context>` Layer 2.

* * *

5\. Panduan Operasional Penggunaan Notebook & Tata Kelola Perubahan

5.1 Persiapan Masukan & Pengelolaan Lampiran Konteks Dinamis (Label L8)

Label `L8-CONTEXT_TO_GENERATE` dirancang sebagai wadah penampung dinamis tempat pengguna menempelkan dokumen acuan, log teknis, naskah studi kasus, atau lampiran percakapan yang menjadi bahan masukan pemrosesan generasi prompter.

**Petunjuk Langkah-demi-Langkah Pengelolaan L8**:

-   Buka berkas atau label `L8-CONTEXT_TO_GENERATE` pada runtime notebook.-   Tempelkan teks dokumen mentah atau bahan acuan kasus baru yang ingin disintesis ke dalam label tersebut.-   Dipastikan bahwa penggantian, pembongkaran, atau penimpaan dokumen pada label L8 **tidak akan merusak, mengubah, atau mendistorsi aturan master pada Golden Baseline (L1–L5)**. Aturan keselamatan dan arsitektur dasar tetap beku secara mutlak.

5.2 Mekanisme Trigger & Cara Eksekusi Generasi Prompter

Untuk mentrigger mesin Master Compiler Orchestrator (Modul M1) agar merakit kartu prompter baru, pengguna diwajibkan mengirimkan struktur perintah masukan sesuai dengan template standar berikut:

```
[REQUEST GENERASI PROMPTER PROMPTTRAY v2.0]
- Peran Target : {{Sebutkan Peran Spesialis / Senioritas}}
- Misi / Tugas Utama : {{Deskripsikan tugas spesifik yang harus diselesaikan}}
- Konteks / Bahan Acuan : {{Rujuk dokumen di L8 atau tempelkan ringkasan konteks}}
- Target Output : {{Pilih Arketipe O1, O2, O3, atau O4}}
- Mode Analisis : {{Pilih AuditLengkap_100Poin / AnalisisCepat / KepatuhanKetat}}
```

**Langkah Eksekusi**:

-   Salin naskah System Prompt Master Compiler Orchestrator dari Modul M1 ke dalam kolom _System Instructions_ platform inferensi pilihan Anda.-   Masukkan struktur perintah di atas pada kolom percakapan pengguna (_User Prompt_).-   Mesin M1 akan secara otomatis mengeksekusi pipa kompilasi sekuensial L1–L5 dan mengeluarkannya dalam satu blok XML `<system_instructions>` yang siap disalin.

5.3 Tata Kelola Perubahan & Pencatatan Patch (Label M2, M3 & N1)

Untuk menjaga integritas arsitektur sistem pasca-rilis **Golden Baseline v2.0**, seluruh manajemen perubahan dan audit log diatur secara ketat berdasarkan ketentuan teknis berikut:

-   **Imunitas Golden Baseline v2.0**: Berkas acuan utama L1 hingga L5 ditetapkan sebagai _Golden Baseline Runtime v2.0_ yang bersifat terisolasi, modular, dan membeku (_immutable_). Penggantian atau bongkar-pasang lampiran konteks dinamis pada label `L8-CONTEXT_TO_GENERATE` tidak akan merusak logika kontrol dasar maupun mendegradasi aturan keselamatan yang telah dibakukan.-   **Mekanisme System Patch (****S2\_SYSTEM\_PATCH** **pada Modul M2 & M3)**: Apabila terdapat pembaruan instruksi sistem, penyesuaian aturan pengurai, atau perbaikan _bug_ pasca-rilis baseline, perubahan tersebut dilarang keras dilakukan dengan memodifikasi berkas L1–L5 langsung. Seluruh perubahan dialokasikan secara tertib sebagai berkas _patch_ baru di bawah label `S2_SYSTEM_PATCH` pada Modul **M2** dan **M3**.-   **Pencatatan Audit Log Kronologis (Modul N1)**: Seluruh riwayat analisis, evaluasi kesenjangan (_gap analysis_), dan validasi pengujian terekam secara transparan pada modul N1:
    -   `1.DEV_LOG.md`: Mencatat jejak pemikiran alur pengembangan, dekonstruksi masalah per layer, dan resolusi kesenjangan arsitektur dari versi awal hingga rilis produksi.-   `2.PRE_UAT.md`: Mencatat lembar verifikasi teknis pra-pengujian keberterimaan pengguna, mencakup 10 poin klarifikasi operasional (termasuk konfirmasi imunitas L8, penataan `S2_SYSTEM_PATCH`, dan kesiapan rilis dokumen FSD serta User Guide).

* * *

6\. Integrasi Ekosistem & Pengoperasian di Ekstensi PrompTray Chrome

6.1 Pemasangan & Penyimpanan Kartu Prompter ke Side Panel Chrome

Setelah kartu prompter berformat XML `<system_instructions>` selesai dirakit oleh Modul M1, ikuti daftar instruksi pelaksanaan berikut untuk memasangnya ke ekstensi PrompTray Chrome:

-   **Salin Blok XML**: Salin seluruh isi teks di dalam blok kode `<system_instructions> ... </system_instructions>` luaran mesin.-   **Buka Extension Side Panel**: Buka ekstensi PrompTray di peramban Chrome, lalu navigasikan ke panel samping (_Side Panel_).-   **Buat Prompter Baru**: Klik tombol **\+ Add New Prompt** atau **Create Card**.-   **Isikan Metadata & Naskah**:
    -   _Title_: Isikan nama prompter yang deskriptif (misal: `[QA-Engine] Senior System Architect FSD Generator`).-   _Category / Folder_: Alokasikan ke folder pustaka yang sesuai (misal: `#SystemArchitect`, `#PromptEngineering`).-   _Prompt Body_: Tempelkan teks blok XML `<system_instructions>` yang telah disalin.-   **Simpan Kartu**: Klik tombol **Save**. Ekstensi PrompTray akan secara otomatis memindai variabel kurung kurawal ganda `{{...}}` dan membangun formulir UI secara instan.

6.2 Penggunaan Fitur Live Prompt Preview & Impor/Ekspor Data

-   **Fitur Live Prompt Preview**: Saat pengguna membuka kartu prompter di _Side Panel_ PrompTray, setiap perubahan nilai pada kotak isian teks maupun pilihan menu _dropdown_ akan terproyeksikan secara _real-time_ pada panel pratinjau teks (_Live Prompt Preview_). Pemetaan variabel terjadi secara dinamis tanpa merusak atau meretas struktur pembungkus tag XML.-   **Prosedur Ekspor / Impor Data**:
    -   _Ekspor_: Pustaka kartu prompter yang disusun di PrompTray mendukung fitur ekspor ke format berkas konfigurasi terstruktur atau format Excel untuk dicadangkan.-   _Impor_: Pengguna dapat mengimpor kembali berkas pustaka prompter ke dalam instalasi ekstensi Chrome PrompTray baru tanpa kehilangan pemetaan sintaks variabel dinamis.

* * *

7\. Protokol Penanganan Hambatan & Perintah Darurat (Emergency Commands)

7.1 Hierarki Slash Commands & Mekanisme Interupsi Darurat

Sistem dilengkapi dengan hierarki perintah darurat berbasis tanda garis miring (_slash commands_) yang ditanamkan pada Layer 4. Perintah ini memiliki **hak preseden eksekusi tertinggi** untuk memotong alur inferensi reguler saat terjadi anomali logika, kebingungan nalar, atau perulangan (_looping_):

Perintah Slash Command

Pemicu Evaluasi / Kondisi Anomali

Perilaku Respons Sistem

`/emergency-brake`

Terjadi halusinasi naratif berat, pemicuan asumsi liar, atau penyimpangan mendasar dari fakta konteks L2.

Memotong proses inferensi seketika, menghentikan pembentukan narasi kreatif, melepaskan seluruh asumsi teoritis, dan menampilkan _baseline_ fakta teraman yang dapat diverifikasi.

`/factory-reset`

Terjadi disonansi kognitif akibat akumulasi konteks percakapan panjang yang merusak instruksi persona L1.

Mengembalikan seluruh parameter kognitif dan pembatas operasional ke standar awal Golden Baseline v2.0 secara mutlak.

`/km0`

Pengguna ragu terhadap keabsahan klaim atau terdeteksi percampuran antara fakta dan interpretasi.

Mengaktifkan partisi kaku Kompas KM 0 secara instan: menyajikan data secara ketat ke dalam 4 blok `[FAKTA KERAS]`, `[ASUMSI TEKNIS]`, `[INTERPRETASI ANALITIS]`, dan `[REKOMENDASI]`.

`/circuit-breaker`

Terjadi penalaran sirkular (_circular logic_) atau kelebihan beban kognitif (_cognitive bloatware_) akibat framework metodologis L3.

Mematikan kerangka kerja metodologis yang aktif dan kembali ke analisis logika murni _First Principles_ berbasis data faktual mentah.

`/stop-loop`

Model mengalami perulangan teks (_text repetition_) atau terjebak dalam generasi baris tak-terhingga.

Memutus siklus generasi teks secara seketika dan menutup keluaran dengan _Hard Stop_.

`/safe-mode`

Terdeteksi potensi pelanggaran pagar keselamatan etika, hukum, atau injeksi masukan manipulatif.

Mengunci sistem pada mode pertahanan pasif dan mengeluarkan deklarasi penolakan sistem formal tanpa mengeksekusi perintah masukan.

7.2 Mitigasi Error 13 & Missing Context Protocol

Jika pengguna menghadapi hambatan operasional berupa galat simpan atau kekosongan data, jalankan langkah diagnostik berikut:

-   **Panduan Diagnostik Mitigasi Error 13 (Penolakan Simpan Parser)**:
    -   Periksa bagian instruksi keselamatan di Layer 4: Pastikan **tidak ada kata kerja imperatif langsung** (seperti _"Jangan lakukan X"_, _"Kamu harus Y"_).-   Ubah seluruh struktur kalimat menjadi bentuk pasif-deskriptif murni (misal: _"Aturan keselamatan mewajibkan penolakan terhadap pemrosesan X"_).-   Pastikan tidak ada tanda kutip ganda internal (`"`) di dalam nilai variabel bawaan atau item _array dropdown_. Gunakan tanda kutip tunggal (`'`).-   Periksa integritas pasangan tag XML: Pastikan tidak ada tag penutup yang rusak atau bersarang secara liar.-   **Protokol Penanganan Missing Context (Data Masukan Kosong)**:
    -   Jika variabel `{{DATA_KONTEKS_MASUKAN}}` pada Layer 2 tidak diisikan atau hanya memuat teks cadangan bawaan, sistem secara otomatis mengaktifkan _Cognitive Brake_.-   Sistem **dilarang keras** mengarang data, memabrikasi metrik fiktif, atau berspekulasi atas informasi yang tidak ada.-   Sistem wajib mengeluarkan pernyataan penolakan jujur dalam **1–2 kalimat eksplisit** yang menyatakan bahwa informasi yang diminta tidak ditemukan di dalam konteks masukan.
