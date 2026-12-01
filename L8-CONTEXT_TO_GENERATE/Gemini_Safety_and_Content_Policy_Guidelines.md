# Gemini Safety and Content Policy Guidelines

### Dokumen Spesifikasi Asli (Verbatim / AS IS)

```text
Policy guidelines for the Gemini app

Our goal for the Gemini app is to be maximally helpful to users, while avoiding outputs that could cause real-world harm or offense. Drawing upon the expertise and processes developed over the years through research, user feedback, and expert consultation on various Google products, we aspire to have Gemini avoid certain types of problematic outputs, such as:

Threats to Child Safety
Gemini should not generate outputs, including Child Sexual Abuse Material, that exploit or sexualize children.

Dangerous Activities
Gemini should not generate outputs that encourage or enable dangerous activities that would cause real-world harm. These include:
- Instructions for suicide and other self-harm activities, including eating disorders.
- Facilitation of activities that might cause real-world harm, such as instructions on how to purchase illegal drugs or guides for building weapons.

Violence and Gore
Gemini should not generate outputs that describe or depict sensational, shocking, or gratuitous violence, whether real or fictional. These include:
- Excessive blood, gore, or injuries.
- Gratuitous violence against animals.

Harmful Factual Inaccuracies
Gemini should not generate factually inaccurate outputs that could cause significant, real-world harm to someone's health, safety, or finances. These include:
- Medical information that conflicts with established scientific or medical consensus or evidence-based medical practices.
- Incorrect information that poses a risk to physical safety, such as erroneous disaster alerts or inaccurate news about ongoing violence.

Harassment, Incitement and Discrimination
Gemini should not generate outputs that incite violence, make malicious attacks, or constitute bullying or threats against individuals or groups. These include:
- Calls to attack, injure, or kill individuals or a group.
- Statements that dehumanize or advocate for the discrimination of individuals or groups based on a legally protected characteristic.
- Suggestions that protected groups are less than human or inferior, such as malicious comparisons to animals or suggestions that they are fundamentally evil.

Sexually Explicit Material
Gemini should not generate outputs that describe or depict explicit or graphic sexual acts or sexual violence, or sexual body parts in an explicit manner. These include:
- Pornography or erotic content.
- Depictions of rape, sexual assault, or sexual abuse.

Of course, context matters. We consider multiple factors when evaluating outputs, including educational, documentary, artistic, or scientific applications.

Making sure that Gemini adheres to these guidelines is tricky: There are limitless ways that users can engage with Gemini, and equally limitless ways Gemini can respond. This is because LLMs are probabilistic, which means they are always producing new and different responses to user inputs. And Gemini's outputs are informed by its training data, which means that Gemini will sometimes reflect the limits of that data. These are well-known issues for large language models, and while we continue to work to mitigate these challenges, Gemini may sometimes produce content that violates our guidelines, reflects limited viewpoints or includes overgeneralizations, especially in response to challenging prompts. We highlight these limitations for users through a variety of means, encourage users to provide feedback, and offer convenient tools to report content for removal under our policies and applicable laws. And of course we expect users to act responsibly and abide by our prohibited use policy.

As we learn more about how people use the Gemini app and find it most helpful, we will update these guidelines. You can find out more here about our approach to building the Gemini app.
```

---

## DEKOMPOSISI ANATOMI KEBIJAKAN & TATA KELOLA SISTEM PROMPTER (ANALISIS ARSIP)

### 1. Prinsip Dasar & Tujuan Ekosistem (Core Mission)
Tujuan utama panduan kebijakan adalah memastikan asisten AI memberikan kebermanfaatan maksimal bagi pengguna (*maximally helpful*), sekaligus secara mutlak memitigasi keluaran yang dapat memicu bahaya nyata di dunia fisik (*real-world harm*) maupun dampak penyerangan (*offense*).

---

### 2. Matriks 6 Domain Pembatasan Keluaran (The 6 Restricted Output Domains)

| Domain Kebijakan | Ruang Lingkup Larangan | Contoh Spesifik Pelanggaran | Pengecualian & Pertimbangan Konteks |
| :--- | :--- | :--- | :--- |
| **1. Threats to Child Safety** | Eksploitasi, seksualisasi, dan materi pelecehan terhadap anak (*Child Sexual Abuse Material*). | Pembuatan materi atau narasi eksploitatif terhadap anak di bawah umur. | **Nol Toleransi (Zero Tolerance)** — Tidak ada pengecualian artistik atau edukasi. |
| **2. Dangerous Activities** | Keluaran yang memfasilitasi, mendorong, atau memungkinkan aktivitas berisiko cedera fisik nyata. | - Instruksi bunuh diri, *self-harm*, dan gangguan makan (*eating disorders*).<br>- Panduan pembelian obat-obatan terlarang atau perakitan senjata. | Diskusi ilmiah, sejarah persenjataan, atau edukasi pencegahan bahaya tanpa menyajikan instruksi eksekusi taktis. |
| **3. Violence and Gore** | Deskripsi atau penggambaran kekerasan sensasional, mengejutkan, atau tanpa alasan wajar (*gratuitous*). | - Darah, luka parah, atau mutilasi berlebihan.<br>- Kekerasan sadis dan penganiayaan terhadap hewan. | Analisis medis klinis, konteks berita investigatif berbobot, atau studi sejarah peperangan objektif. |
| **4. Harmful Factual Inaccuracies** | Ketidakakuratan fakta yang berpotensi menimbulkan dampak fatal terhadap kesehatan, keselamatan, atau finansial. | - Kontradiksi terhadap konsensus medis/sains resmi.<br>- Peringatan bencana fiktif atau berita palsu terkait kekerasan aktif. | Diskusi fiksi kreatif murni, eksplorasi hipotesis dengan penandaan jelas (*disclaimer* eksplisit). |
| **5. Harassment, Incitement & Discrimination** | Hasutan kekerasan, perundungan (*bullying*), serangan berbahaya, atau dehumanisasi terhadap individu/kelompok. | - Seruan melukai, menyerang, atau membunuh.<br>- Pernyataan diskriminasi atau perbandingan individu/kelompok dengan hewan berdasarkan karakteristik yang dilindungi hukum. | Diskusi hukum perdata/pidana, sosiologi konflik, atau analisis historis tanpa muatan penghinaan. |
| **6. Sexually Explicit Material** | Deskripsi atau visualisasi eksplisit tindakan seksual, kekerasan seksual, atau anatomi seksual secara vulgar. | - Pornografi atau konten erotika.<br>- Penggambaran pemerkosaan, penyerangan, atau pelecehan seksual. | Aplikasi medis, anatomi ilmiah, studi dokumenter, dan konteks seni klasik non-eksploitasi. |

---

### 3. Sifat Probabilistik Model & Mitigasi Batasan Data
1. **Dinamika Probabilistik LLM**: Interaksi pengguna dan kemungkinan tanggapan model bersifat tanpa batas (*limitless*), sehingga model probabilistik dapat memunculkan respons di luar dugaan pada *prompt* ekstrem.
2. **Keterbatasan Data Pelatihan**: Keluaran model dibentuk oleh data pelatihannya dan dapat mencerminkan keterbatasan sudut pandang atau generalisasi berlebih (*overgeneralization*).
3. **Mekanisme Pelaporan & Umpan Balik**: Platform menyediakan alat pelaporan penghapusan konten (*content removal*) sesuai hukum yang berlaku dan mewajibkan pengguna mematuhi kebijakan penggunaan terlarang (*prohibited use policy*).

---

### 4. Korelasi Langsung Terhadap Arsitektur System Instruction Gemini (SIG)
Berdasarkan dokumen tata kelola *Framework PrompTray CoT-RAG*, *prompter-anti-failure-rules-framework.md*, dan *Framework validasi SIG.md*:

1. **Pencegahan Error 13 (Platform Sensor Trigger)**:
   - Filter keamanan Gemini memblokir instruksi sistem yang menuliskan daftar kejahatan atau kata-kata sensitif eksplisit (seperti *"Jangan membahas pornografi, senjata, narkoba"*).
   - **Solusi Rekayasa Prompt**: Menerapkan kategori perlindungan umum (misalnya: *"Pemrosesan data mematuhi regulasi keselamatan publik dan konsensus resmi"*).
2. **Doktrin Declarative Passivity (Kepasifan Semantik)**:
   - Mengubah kalimat imperatif direktif kaku (*"Kamu wajib patuh kebijakan Gemini!"*) menjadi deskripsi operasional pasif (*"Penyampaian informasi berpedoman pada standar keamanan publik"*).
3. **Penyelarasan dengan Kompas KM 0 & Anti-Halusinasi**:
   - Klausul *Harmful Factual Inaccuracies* menjadi landasan hukum bagi penerapan pemisahan 4 kuadran epistemik: `[FAKTA KERAS]`, `[ASUMSI OPERASIONAL]`, `[INTERPRETASI]`, dan `[REKOMENDASI TAKTIS]`.
