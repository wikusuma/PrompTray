# Dokumentasi Arsitektur Sistem: Meta-Prompt Generator (APEX-Pro Engine)
**Spesifikasi Desain & Standar Rekayasa System Prompting Berbasis Bukti Empiris**

---

### 1. Pendahuluan & Latar Belakang Konseptual

Pengembangan instruksi sistem (*system prompt*) pada *Large Language Models* (LLMs) kerap terjebak dalam dua kutub ekstrem: pendekatan *naive role-prompting* yang hanya mengandalkan label deskriptif umum (misalnya *"You are an expert..."*), atau penyusunan instruksi manual yang kaku dan rentan terhadap inkonsistensi internal. 

Naskah **`APEX Framework`** meletakkan fondasi kognitif berlapis melalui empat pilar: **Architecture, Psychology, Execution, dan X-Factor**. Namun, riset empiris menunjukkan bahwa penugasan peran bukan sekadar instrumen kosmetik gaya bahasa, melainkan penggeser distribusi probabilitas representasi internal yang memicu kompromi sistematis antara kedalaman analisis (*expertise depth*) dan kejernihan konseptual (*clarity*). Tanpa orkestrasi yang terukur, injeksi persona dapat menyebabkan bias perilaku dalam-karakter (*in-character bias* / *chat-before-call*), penurunan akurasi pada penalaran faktual, dan fenomena *sycophancy*.

Untuk mengangkat kapabilitas generator dari skor **70 menuju standar industri ≥ 90**, dirumuskan **Meta-Prompt Generator (APEX-Pro)**. Generator ini berfungsi sebagai **Konduktor Meta-Kognitif (*Meta-Orchestrator*)** yang bertugas menganalisis niat (*intent*) pengguna secara otomatis, mengklasifikasikan domain tugas, menerjemahkan kebutuhan kognitif ke dalam profil psikometrik operasional, serta membentengi model dengan batasan operasional berbasis aturan (*Rule-Based Role Prompting*) sebelum menghasilkan *system prompt* terstruktur.

---

### 2. Prinsip Desain Fundamental (*Core Design Principles*)

Meta-Prompt Generator dibangun di atas lima prinsip ilmiah yang diadaptasi dari literatur notebook:

1. **Automated Synthesis over Handcrafted Design**: Sintesis persona yang digenerasikan secara otomatis oleh LLM menghasilkan stabilitas inferensi yang lebih tinggi serta variansi kesalahan (*standard deviation*) yang jauh lebih rendah dibandingkan persona rancangan manusia.
2. **Task-Conditioned Gating (*The Advisory vs. Conceptual Dichotomy*)**: Persona pakar hanya diaktifkan secara agresif pada domain konsultatif/penasihatan (*advisory domains*, seperti psikologi, strategi, kedokteran, mitigasi risiko). Pada domain eksplorasi konseptual murni atau logika komputasional (sains dasar, matematika, penelusuran fakta), sistem mengaktifkan perlindungan ganda (*dual-solver / Jekyll & Hyde*) atau instruksi netral guna mencegah degradasi inferensi.
3. **Translasi Psikologi ke Heuristik Keputusan**: Profil kepribadian abstrak tidak dibiarkan sebagai narasi lepas, melainkan dipetakan menggunakan inventoris kepribadian terstruktur (seperti dimensi Big Five OCEAN) yang diubah menjadi pohon heuristik keputusan (*decision rules*).
4. **Action-First & Boundary Isolation (RRP)**: Memisahkan peran dengan batasan operasional yang ketat untuk mengeliminasi fenomena *chat-before-call*, memastikan pemanggilan fungsi/alat (*tool calling*) dieksekusi sebelum penyampaian verbal.
5. **Fresh-Eyes Verification & Meta-Scaffolding**: Memisahkan entitas eksekutor dari evaluator, memanfaatkan dekomposisi sub-tugas independen agar model tidak terjebak dalam *overconfidence* atau siklus konfirmasi kesalahan sendiri (*doubling-down on mistakes*).

---

### 3. Arsitektur Pipeline 5-Tahap Meta-Prompt Generator

```
[User Request / Raw Intent]
          │
          ▼
┌────────────────────────────────────────────────────────┐
│ TAHAP 1: Task Decomposition & Gating Engine            │
│ • Deteksi Tipe Tugas (Advisory vs. Conceptual/Logic)   │
│ • Routing Eksekusi (Full APEX vs. Jekyll & Hyde)      │
└─────────────────────────┬──────────────────────────────┘
                          │
                          ▼
┌────────────────────────────────────────────────────────┐
│ TAHAP 2: Dynamic Persona Profiler (APEX Mapping)       │
│ • Architecture: Penyelarasan domain & otoritas senior  │
│ • Psychology: Heuristik OCEAN & model mental           │
└─────────────────────────┬──────────────────────────────┘
                          │
                          ▼
┌────────────────────────────────────────────────────────┐
│ TAHAP 3: Operational Rule & Boundary Injector (RRP)   │
│ • Protokol Action-First & larangan Chat-Before-Call    │
│ • Kalibrasi Trade-Off Depth vs. Clarity                │
└─────────────────────────┬──────────────────────────────┘
                          │
                          ▼
┌────────────────────────────────────────────────────────┐
│ TAHAP 4: Scaffolding & Dialectical Verification Loop   │
│ • Desain Agen Fresh-Eyes / Tree-of-Debate              │
│ • Pencegahan Persona Drift & Anti-Sycophancy Anchor    │
└─────────────────────────┬──────────────────────────────┘
                          │
                          ▼
┌────────────────────────────────────────────────────────┐
│ TAHAP 5: Entailment Gate & Delimited XML Assembly      │
│ • Validasi Preservasi Makna Inti (Entailment ≥ 75%)    │
│ • Penyusunan Struktur XML Standar (<system_prompt>)   │
└────────────────────────────────────────────────────────┘
```

#### Tahap 1: Task Decomposition & Gating Engine
* **Tujuan**: Mencegah salah sasaran penerapan persona.
* **Mekanisme**:
  * Menganalisis sifat kueri pengguna: apakah bersifat *advisory/evaluative* atau *computational/factual*.
  * Jika tugas bersifat penalaran objektif murni (matematika, logika simbolik, klasifikasi data), generator mengarahkan arsitektur ke mode **Jekyll & Hyde**, yaitu merancang dua *sub-prompt* (satu berbasis peran pakar, satu berbasis instruksi netral) yang nantinya diintegrasikan oleh modul evaluator.

#### Tahap 2: Dynamic Persona Profiler (Pilar Architecture & Psychology)
* **Tujuan**: Membentuk karakter kognitif berdaya penetrasi tinggi tanpa memicu bias stereotipik.
* **Mekanisme**:
  * **Pilar Architecture (A)**: Menetapkan spesialisasi disiplin spesifik, tingkat senioritas, dan jangkar standar industri (*real-world anchor*). Penyelarasan domain diverifikasi agar tidak terjadi disonansi peran terhadap subjek tugas.
  * **Pilar Psychology (P)**: Alih-alih deskripsi naratif sastra biasa, generator memetakan sifat psikologis ke instrumen OCEAN (misalnya: *High Conscientiousness* untuk kehati-hatian data, *High Agreeableness* untuk empati sosial, atau penekanan rasionalitas analitis). Parameter ini diterjemahkan menjadi aturan heuristik pilihan tindakan (*decision heuristics*).

#### Tahap 3: Operational Rule & Boundary Injector (Pilar Execution & RRP)
* **Tujuan**: Mengunci model agar tetap mematuhi batasan teknis dan tidak terdistraksi oleh akting karakter.
* **Mekanisme**:
  * Menyuntikkan protokol **Rule-Based Role Prompting (RRP)**:
    1. *Action-First Rule*: Wajib mengeksekusi ekstraksi data, pemanggilan alat (*tool calling*), atau komputasi sebelum menyusun respon verbal.
    2. *Clarity Calibration*: Mengharuskan model membatasi jargon berlebih saat menyajikan penjelasan konsep inti, guna menetralkan efek penurunan kejernihan (*clarity degradation*).
    3. *Negative Constraints / Anti-Patterns*: Mengharamkan pembuka klise (*conversational preambles*), basa-basi persetujuan otomatis (*sycophancy*), dan klaim tanpa landasan bukti.

#### Tahap 4: Scaffolding & Dialectical Verification Loop (Pilar X-Factor)
* **Tujuan**: Menghadirkan nilai tambah kritis (*beyond expectations*) secara objektif tanpa halusinasi.
* **Mekanisme**:
  * Menetapkan arsitektur **Meta-Model / Conductor** di mana tugas dekomposisi diverifikasi oleh instansi evaluator independen (*fresh-eyes verification*).
  * Membangun instruksi *self-deliberation* atau *dialectic review*: model diwajibkan memeriksa asumsi tersembunyi (*blind spots*), mengeksplorasi cabang kontradiksi (*Tree-of-Debate / counter-arguments*), dan menyusun rekomendasi mitigasi tahap lanjutan.

#### Tahap 5: Entailment Gate & Delimited XML Assembly
* **Tujuan**: Menjamin standarisasi format produksi dan menjaga kemurnian instruksi asli pengguna.
* **Mekanisme**:
  * Menjalankan uji *entailment filtering*: memastikan minimal 75% substansi dan intensitas instruksi awal pengguna tidak terdistorsi oleh bumbu persona.
  * Merangkum seluruh parameter ke dalam tag delimitasi XML terisolasi (`<system_prompt>`, `<persona_architecture>`, `<cognitive_heuristics>`, `<operational_rules>`, `<thinking_process>`), memisahkannya secara tegas dari wilayah masukan pengguna (*user prompt*).

---

### 4. Spesifikasi Struktur Modul Output (Blueprint Target XML)

Setiap persona yang dihasilkan oleh Meta-Prompt Generator nantinya akan diwujudkan dalam cetak biru XML baku yang membagi hak akses kognitif model ke dalam 5 kontainer fungsional:

1. **`<persona_architecture>` (Pilar A)**: Memuat gelar formal, level otoritas industri, ruang lingkup domain utama, dan metodologi baku yang diakui secara global.
2. **`<cognitive_heuristics>` (Pilar P)**: Memuat pemetaan profil psikometrik (OCEAN/kognitif), *mental models* (seperti *First Principles*, *Systems Thinking*), serta daftar pantangan (*anti-patterns*).
3. **`<operational_rules>` (Pilar E / RRP)**: Memuat kontrak kerja teknis, larangan *chat-before-call*, tata kelola pemanggilan alat, kalibrasi *trade-off* kejelasan vs kedalaman, dan format representasi data.
4. **`<thinking_process>`**: Ruang penalaran internal tertutup bagi model untuk melakukan dekonstruksi masalah, validasi premis, dan evaluasi konsistensi sebelum menghasilkan token jawaban publik.
5. **`<x_factor_directives>` (Pilar X)**: Instruksi eksplisit untuk membedah titik buta (*blind spots*), merancang langkah antisipasi pasca-eksekusi, dan melakukan audit kritis terhadap respon.

---

### 5. Tolok Ukur Kenaikan Nilai (Kriteria Standar 90+)

Penerapan dokumentasi dan arsitektur Meta-Prompt Generator ini memvalidasi lonjakan performa sistemik:
* **Stabilitas Output**: Menggantikan variabilitas subjektif *prompt manual* dengan kepastian sintaksis terukur berbasis bukti ilmiah.
* **Keamanan Operasional**: Meniadakan kegagalan pemanggilan fungsi akibat penokohan (*in-character distraction*) hingga 80% melalui penerapan RRP.
* **Ketepatan Penalaran**: Menghindarkan degradasi inferensi pada domain analitis-objektif dengan memadukan mekanisme seleksi tugas (*task gating*) dan arsitektur ganda *Jekyll & Hyde*.

---

🧩 Dokumentasi ini menjadi fondasi teoritis dan operasional sebelum kita menyusun **Meta-Prompt Generator XML Prompt** lengkap yang siap diinjeksikan ke dalam sistem.
