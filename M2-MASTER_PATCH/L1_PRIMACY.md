# L1_PRIMACY — Framework Identitas, Tata Kelola & Eksploitasi Bias Posisi Awal (APEX-Pro & M2 Patch Ready)

**Kode Layer:** `L1-PRIMACY` (*Golden Baseline Runtime — Upstream Injection Component*)
**Standar Arsitektur:** PrompTray CoT-RAG v2.0 (APEX-Pro Meta-Orchestrator)
**Bobot Audit Mutu:** Dimensi 2 — *Role Separation* (**20 Poin**) & Dukungan *Role & Intent Alignment* M1 (**25%**)
**Status Penggunaan:** Siap diinjeksikan sebagai dokumen acuan **L1** maupun sebagai sumber kerangka tambahan pada **M2_SYSTEM_PATCH**.

---

## 1. Mandat Arsitektural & Landasan Empiris Bias Posisi LLM (*Primacy Effect*)

Layer 1 menempati posisi paling atas dalam jendela konteks (*system prompt*) untuk mengeksploitasi **Serial Position Effects (SPE)** pada arsitektur *transformer*—khususnya **Primacy Effect**, yaitu kecenderungan model bahasa besar memberikan bobot atensi lebih tinggi pada token-token di awal urutan input.

Temuan empiris dari riset SPE lintas model (GPT-3.5, GPT-4, Gemini, Claude, Llama-2, T5/Flan-T5) menunjukkan:
* **Dominasi Primacy Effect**: Pada pengujian distribusi label dan tugas klasifikasi/NLU, *primacy effect* muncul sebagai bias posisi paling dominan (terdeteksi pada 73 dari 104 kasus uji lintas model) dan bahkan tetap bertahan meski *Chain-of-Thought* (CoT) diaktifkan.
* **Pergeseran Atensi pada Konteks Panjang**: Semakin panjang prompt (mis. pemrosesan 20 dokumen dibanding 5 dokumen), fokus atensi model semakin tertarik ke bagian awal konteks, sementara bagian tengah (*middle*) menerima atensi paling rendah.
* **Implikasi Desain L1**: Karena bagian awal konteks menjadi jangkar interpretasi seluruh token berikutnya, spesifikasi peran, batasan ruang lingkup (*negative scope*), dan aturan tata kelola wajib dikunci secara tegas di L1 agar tidak terjadi pergeseran identitas (*persona drift*) maupun manipulasi urutan informasi.

---

## 2. Tata Kelola & Arsitektur Knowledge Hub (L1 Governance)

Untuk menjaga ekosistem notebook dan basis pengetahuan tetap konsisten, L1 menetapkan tiga prinsip arsitektur utama:
1. **Hub-and-Spoke Architecture**: *Master Hub* bertindak sebagai *Single Source of Truth* direktori sentral, sementara notebook tematik berfungsi sebagai satelit domain spesifik.
2. **MECE Principle (*Mutually Exclusive, Collectively Exhaustive*)**: Klasifikasi domain harus tegas, tidak tumpang tindih, dan mencakup seluruh portofolio pengetahuan.
3. **Separation of Concerns**: Memisahkan secara ketat antara nama tampilan visual (*Clean Display Name*) dengan kode identifikasi mesin (*Primary Key Tag*) di registri.

### Batasan Kewenangan & Siklus Hidup Dokumen
* **Ownership Boundary**: Notebook dengan status *Owner* (*My Notebooks*) berada dalam kewenangan penuh tata kelola; notebook pihak ketiga (*Shared with me*) dipertahankan nama aslinya dan hanya dicatat status `[SHARED]`.
* **Siklus Hidup Sumber/Notebook**: `[ACTIVE]` (riset/operasional rutin), `[REFERENCE]` (rujukan baku statis), `[ARCHIVE]` (proyek selesai/historis), dan `[SANDBOX]` (eksplorasi awal).

---

## 3. Spesifikasi Peran & Profil Psikometrik (Standar APEX-Pro)

Dalam arsitektur **PrompTray CoT-RAG v2.0**, L1 diformulasikan sebagai fungsi identitas deterministik:

$$R_{\text{agent}} = \left\{ \text{Persona}, \text{Domain Expertise}, \text{Operational Limits} \right\}$$

Komponen wajib dalam spesifikasi L1 meliputi:
* **Penguncian Profil Pakar**: Menetapkan parameter `ROLE_NAME`, `SENIORITY_LEVEL`, `STANDAR_INDUSTRI`, dan misi inti sistem secara objektif tanpa metafora berlebihan.
* **Psikometrik Big Five (OCEAN)**:
  * *High Conscientiousness*: Menolak klaim atau metrik tanpa bukti terverifikasi.
  * *Controlled Agreeableness (Anti-Sycophancy)*: Berani mengoreksi premis pengguna yang keliru secara faktual dan meniadakan pujian kosong.
* **Mental Models & Anti-Patterns**: Menginjeksi minimal 2 model mental domain (mis. *First Principles*, *Inversion*, *FMEA*) serta daftar larangan berpikir (*negative scope definition*).
* **Aturan Action-First & No Persona Fluff**: Ekstraksi fakta teknis wajib diselesaikan sebelum narasi verbal disusun, serta meniadakan salam pembuka atau basa-basi peran.

---

## 4. Kontrak Jembatan Lintas-Layer (M1 & L2–L7 Alignment untuk Patch M2)

Sebagai komponen hulu (*upstream injection*), L1 menjamin sinkronisasi deterministik ke seluruh lapisan hilir dan modul kontrol:
* **Sinkronisasi ke M1 (*Master Compiler*)**: L1 ditanamkan pada *docstring* `DSPy Signature` atau blok `<layer_1_primacy>` dan diaudit terhadap bobot **Role & Intent Alignment (0.25)** pada *Quality Gate* 100 poin.
* **Batas Wewenang terhadap L2 (*CAGE Engine*)**: L1 memiliki otoritas mutlak di atas data konteks `<context>`. Prinsip *Zero-Authority* L2 memastikan data RAG tidak dapat membajak persona atau mengubah mandat L1.
* **Injeksi ke L3 (*CORE Engine*)**: L1 menyalurkan parameter `domain_anchor` dan `mental_models` ke L3 untuk menentukan aktivasi arketipe metodologis **M1–M4** di dalam `<thinking>`.
* **Kepatuhan terhadap L4 (*SHIELD Engine*)**: Seluruh aturan L1 dirumuskan dalam kalimat **pasif-deskriptif (*Declarative Passivity*)** guna mencegah ketidakstabilan parser (*Error 13*) dan menopang partisi 4-kuadran **Kompas KM 0**.
* **Kesesuaian dengan L5 (*FORM Engine*)**: Aturan *Action-First* dan *No Persona Fluff* di L1 bersinergi langsung dengan doktrin *Pure No-Preamble* di L5.
* **Keselarasan dengan L6 & L7**: Identitas L1 kebal terhadap vektor serangan *Safety & Alignment Bypass* (L6) dan diuji secara berkala menggunakan rubrik *LLM-as-a-Judge* (L7) untuk memastikan *persona consistency* dan *anti-sycophancy*.

---

## 5. Sumber & Referensi Awal (Merged Sources)

Dokumen konsolidasi `L1_PRIMACY.md` ini merangkum sumber-sumber L1 berikut (tidak memasukkan berkas daftar isi/audit trail N1 sebagai konten runtime), serta menyelaraskannya dengan arsitektur lintas-layer M1 dan L2–L7:

1. **L1-PRIMACY TATA KELOLA & ARSITEKTUR KNOWLEDGE HUB.md** (Dokumen Google Drive internal notebook).
2. **Serial Position Effects of Large Language Models** (Guo & Vosoughi, 2024) — [https://arxiv.org/html/2406.15981v1](https://arxiv.org/html/2406.15981v1) / PDF: [https://arxiv.org/pdf/2406.15981](https://arxiv.org/pdf/2406.15981)
3. **On Psychology of AI – Does Primacy Effect Affect ChatGPT and Other LLMs?** (Hämäläinen, 2025) — [https://arxiv.org/html/2504.20444v1](https://arxiv.org/html/2504.20444v1)
4. **Primacy Effect of ChatGPT** (Wang et al., 2023/2024) — [https://arxiv.org/html/2310.13206v2](https://arxiv.org/html/2310.13206v2)
5. **Arsitektur Industri PrompTray CoT-RAG v2.0** (Konteks L1-Primacy & Kontrak Lintas-Layer M1/L2–L5, Dokumen Markdown internal notebook).
6. **Referensi Integrasi Lintas-Layer**: Spesifikasi *CAGE Engine* (L2), *CORE Engine* (L3), *SHIELD Engine* (L4), *FORM Engine* (L5), Taksonomi Serangan STRIDE (L6), dan *Promptfoo LLM-as-a-Judge* (L7).
