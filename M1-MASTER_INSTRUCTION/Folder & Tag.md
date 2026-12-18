Agar fitur **Two-Tier Filtering (**`Folder` **×** `Tags`**)** yang sudah kita bangun bekerja maksimal pada `prompter_repository` Anda, kunci utamanya adalah **menghindari duplikasi makna** antara Folder dan Tag (contoh jebakan umum: sudah ada Folder `🎬 Entertainment` atau `🔬 Research`, lalu membuat lagi Tag `#entertainment` atau `#research`—ini membuat filter tingkat ke-2 tidak memberi nilai tambah).

Prinsip *best practice* manajemen pustaka prompt adalah membagi keduanya menjadi **2 dimensi yang saling tegak lurus (Orthogonal)**:

- **FOLDER = *"BIDANG APA?"*** (*Vertical Domain* — Subjek/Ranah Masalah)
- **TAGS = *"CARA KERJANYA BAGAIMANA?"*** (*Horizontal Capability* — Metode, Aksi, atau Bentuk Output lintas bidang)

Berikut definisi baku dan panduan peruntukannya untuk `prompter_repository` Anda:

---

## 1. `FOLDER` — Ranah Subjek / Konteks Utama (*Domain Workspace*)

> **Definisi** `FOLDER`**:**

> Klasifikasi tingkat pertama yang bersifat **eksklusif (**`1 Prompt = 1 Folder`**)** untuk mengelompokkan prompt berdasarkan **bidang keilmuan, industri, atau ranah pekerjaan utama** tempat prompt tersebut digunakan.

- **Pertanyaan Uji saat Membuat Folder:** *"Dunia/topik apa yang sedang saya hadapi ketika membuka laci ini?"*
- **Karakteristik:** Stabil, jumlahnya terjaga (~8–14 folder), mudah dikenali lewat ikon tema.
- **Contoh Penerapan Ideal pada Koleksi Anda:**
  - `🤖 PrompTray / Meta-AI` — Arsitektur *prompt generator*, *guardrail* anti-halusinasi, sistem instruksi AI.
  - `📊 Strategic & Business` — Analisis bisnis, kerangka *BABOK*, pengambilan keputusan manajemen.
  - `📉 Stocks & Finance` — Valuasi saham, analisis laporan keuangan, ekonomi makro.
  - `⚖️ LAW & Compliance` — Analisis regulasi, kontrak, kepatuhan hukum.
  - `🔬 Research & Humanities` — Riset ilmiah, antropologi, filsafat, sejarah, psikologi manusia.
  - `🕌 Islamic` — Kajian literatur Islam, tafsir, fikih, hikmah.
  - `🎬 Entertainment & Media` — Analisis film, musik, selebriti, kanal YouTube.
  - `📰 Social Media & Content` — *Short-post*, *copywriting*, penulisan artikel/opini.
  - `🚀 Technology` — Pemrograman, arsitektur sistem/hardware, *troubleshooting* IT.
  - `🗃️ Ops & Archives` — Ringkasan rapat (*action-items*), pengarsipan percakapan chat, utilitas harian.

---

## 2. `TAGS` — Fungsi, Metodologi, & Format Output (*Cross-Domain Facets*)

> **Definisi** `TAGS`**:**

> Label metadata lintas-folder yang bersifat **majemuk (**`1 Prompt = Banyak Tag`**)** untuk menandai **metode analisis, jenis aksi, bentuk luaran (*output*), atau standar arsitektur** dari sebuah prompt yang dapat dipakai berulang di berbagai Folder berbeda.

- **Pertanyaan Uji saat Membuat Tag:** *"Apakah label ini bisa menempel pada prompt di minimal 2–3 Folder yang berbeda?"*

  *(Jika jawabannya **Ya**, jadikan **Tag**. Jika hanya berlaku di 1 bidang saja, cukup gunakan **Folder**).*
- **4 Kelompok Tag Paling Efektif untuk Koleksi Anda:**
  1. **Jenis Aksi (*Action*):** `#audit`, `#review`, `#generator`, `#extractor`, `#buying_advice`, `#summarizer`
  2. **Metode Analisis (*Methodology*):** `#forensic`, `#persona` *(bedah karakter/psikodiagnostik)*, `#dialectic` *(bantahan/Devil's Advocate)*, `#investigation` *(OSINT)*, `#guardrail`
  3. **Bentuk Luaran (*Output Format*):** `#specification` *(dokumen FSD/blueprint)*, `#markdown_report`, `#checklist`
  4. **Standar Konstruksi Prompt (*Mechanics*):** `#cot_rag` *(arsitektur 5-Layer)*, `#system` *(system instruction)*

---

### 3. Contoh Nyata Sinergi `Folder` × `Tags` pada Koleksi Anda

Dengan pemisahan definisi di atas, perhatikan betapa rapinya pencarian pada **Two-Tier Filter** Anda:

| Nama Prompt Anda | `FOLDER` *(Bidang Utama)* | `TAGS` *(Metode & Fungsi Lintas Bidang)* |

| :--- | :--- | :--- |

| `Devil's Advocate` | `🔬 Research` *(atau* `📊 Strategic`*)* | `#dialectic`, `#audit`, `#cot_rag` |

| `analisa-financial` | `📉 Stocks` | `#audit`, `#dialectic`, `#buying_advice` |

| `analisa_yt_profile` | `🎬 Entertainment` | `#persona`, `#forensic`, `#review` |

| `Application specification` | `🚀 Technology` | `#specification`, `#generator`, `#system` |

| `Arsip-chat-ini` | `🗃️ Archives` | `#summarizer`, `#markdown_report` |

**Hasilnya saat Anda memfilter di PrompTray:**

- Klik `📉 Stocks` + `#audit` $\rightarrow$ Langsung muncul prompt audit khusus saham/finansial.
- Klik `All Folders` + `#audit` $\rightarrow$ Langsung mengumpulkan **seluruh perkakas audit Anda** dari bidang Saham, Hukum, Riset, maupun Teknologi sekaligus!
- Klik `🎬 Entertainment` + `All Tags` $\rightarrow$ Menampilkan seluruh koleksi hiburan Anda, apa pun metode analisisnya.
