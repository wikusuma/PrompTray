# Framework archive skill-card-containter.

> **METADATA ARSIP DOKUMENTASI**
> - **Judul Dokumen**: Framework archive skill-card-containter.
> - **Kategori / Label**: `[SOP & METODOLOGI ARSIP] Google Chrome Skill Container Extraction Framework`
> - **Sumber Rujukan**: Source `Framework archive skill-card-containter.`
> - **Target Konversi**: DOM Container HTML (`skill-cards-container`) $\rightarrow$ Markdown Archive (`*.md`)
> - **Status Preservasi**: `[TERVERIFIKASI UTUH, RICH TEXT, PRESISI & AS IS APA ADANYA]`
> - **Kompatibilitas**: Siap diunduh (.md) dan diimpor langsung ke Google Drive / NotebookLM

---

### Dokumen Spesifikasi Asli (Verbatim / AS IS)

```text
Framework archive skill-card-containter.
Rubah file skill card container (html) dari google chrome (F12) menjadi file markdown (*.md) file, sebagai archive Google Chrome skill archive, dengan instruksi sbb :
Buatkan Archive dalam format Markdown "Skill-card-container.md" yg berisi Instruction2 pada Chrome skill AI Gemini , dengan struktur :
1. Group klasifikasi
2. Peruntukan
3. Nama skill
4. Instructions
```

---

## DEKOMPOSISI METODOLOGI & STANDAR OPERASIONAL PROSEDUR (ANALISIS ARSIP)

### 1. Tujuan Sentral Framework (Executive Summary)
*Framework archive skill-card-containter.* dirancang sebagai protokol standar transformasi dan preservasi data digital untuk mengonversi kode mentah HTML DOM (*Document Object Model*) hasil inspeksi elemen (`F12`) pada antarmuka ekstensi **Google Chrome Skills** menjadi file dokumentasi **Markdown (*.md)** yang bersih, terstruktur, kaya format (*rich format*), dan ramah mesin RAG / LLM.

Protokol ini menjamin bahwa seluruh aset intelektual berupa instruksi sistem (*system instructions*), parameter operasional, dan komando taktis yang tertanam pada kartu-kartu skill di peramban tidak hilang saat terjadi pembaruan peramban, *cache flush*, atau migrasi platform.

---

### 2. Standar 4 Pilar Struktur Entri Arsip

Setiap kartu skill yang diekstrak dari kontainer wajib didekonstruksi dan disusun ulang secara seragam menggunakan hierarki 4 bagian berikut:

| Pilar Struktur | Definisi Operasional | Standar Pengisian & Kriteria Data |
| :--- | :--- | :--- |
| **1. Group Klasifikasi** | Taksonomi fungsional dan pengelompokan domain kerja. | Menetapkan rumpun keilmuan atau bidang industri dari skill tersebut (misalnya: *Finansial & Saham*, *Audit Epistemik*, *Arsitektur Enterprise*, *Media & Sinema*, *Riset Investigatif*, atau *Produktivitas Web*). |
| **2. Peruntukan** | Misi objektif, ruang lingkup, dan konteks penggunaan (*use-case*). | Ringkasan 1–2 kalimat klinis yang mendefinisikan apa masalah yang diselesaikan oleh skill ini, siapa target audiensnya, dan kapan skill ini harus dipanggil. |
| **3. Nama Skill** | Identitas resmi, penamaan sistem, dan simbol visual kartu. | Nama unik skill persis seperti yang tertera pada atribut antarmuka (`id="name"` atau `aria-label="Manage your skill [Nama]"`), lengkap dengan ikon emoji bawaannya (misalnya: `⚡ Content review`, `⚡ Stock_Keystat`, `🏢 Research a company`). |
| **4. Instructions** | Naskah instruksi sistem (*System Prompt*) lengkap dan tervalidasi. | Isi instruksi operasional yang diekstrak dari atribut bodi kartu (`id="user-skill-cardBody"`), disajikan secara **utuh, verbatim, dan apa adanya** tanpa pemotongan parameter teknis atau penghalusan paksa. |

---

### 3. Pipeline Ekstraksi Teknis: DOM HTML (F12) ke Markdown

Transformasi data dari penjelajah peramban ke arsip repositori dilakukan melalui alur 5-tahap:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                 DOM TO MARKDOWN EXTRACTION PIPELINE                         │
├─────────────────────────────────────────────────────────────────────────────┤
│ 1. Inspeksi Elemen Peramban (Chrome F12):                                   │
│    Buka Developer Tools (F12) -> Cari kontainer utama:                      │
│    <div class="skill-cards-container"> ... </div>                           │
├─────────────────────────────────────────────────────────────────────────────┤
│ 2. Salin Elemen Lengkap (Copy OuterHTML):                                   │
│    Klik kanan simpul <div class="skill-cards-container"> ->                │
│    Pilih 'Copy' -> 'Copy outerHTML'.                                        │
├─────────────────────────────────────────────────────────────────────────────┤
│ 3. Parsing Node DOM & Ekstraksi Metadata:                                   │
│    - Ekstrak Ikon & Nama: div#icon + div#name                               │
│    - Ekstrak Perintah Tombol: cr-button#copyButton                          │
│    - Ekstrak Bodi Instruksi: div#user-skill-cardBody                        │
├─────────────────────────────────────────────────────────────────────────────┤
│ 4. Pengelompokan & Taksonomi Modular:                                       │
│    Klasifikasikan setiap entri ke dalam rumpun domain yang relevan          │
│    tanpa mengubah urutan substansi aslinya.                                 │
├─────────────────────────────────────────────────────────────────────────────┤
│ 5. Rendering Final Markdown:                                                │
│    Render setiap kartu ke dalam template 4 pilar standar dan terbitkan     │
│    sebagai artefak permanen siap impor ke Google Drive / NotebookLM.        │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

### 4. Template Standar Penulisan per Entri Skill (Rich-Text Markdown)

Setiap entri yang dihasilkan dari framework ini diwajibkan mematuhi skema format Markdown berikut:

```markdown
### Skill #[Nomor]: [Ikon] [Nama Skill]

- **Group Klasifikasi**: `[Domain Klasifikasi]`
- **Nama Skill**: **[Nama Skill Lengkap]**
- **Peruntukan**: [Uraian objektif dan use-case operasional skill]

#### Instructions (Verbatim AS IS):
```text
[Tempel seluruh isi instruksi sistem dari kartu di sini apa adanya]
\```
```

---

### 5. Korelasi Terhadap Ekosistem PrompTray CoT-RAG & Kompas KM 0

1. **Jembatan Konseptual ke PrompTray**:  
   Framework ini menjadi protokol *ingestion* utama yang mengubah pustaka instruksi peramban (yang sering kali rapuh terhadap penolakan *Error 13*) menjadi repositori kartu *parser-safe* di PrompTray.
2. **Penyelarasan dengan Doktrin Kompas KM 0**:  
   Instruksi yang diekstrak dipisahkan secara disiplin antara instruksi deklaratif sistem dengan data konteks mentah, memastikan prinsip kebenaran berbasis fakta empiris (*evidence-based provenance*) tetap terjaga.
3. **Kepatuhan Terhadap Anti-Failure Rules**:  
   Dengan mendokumentasikan instruksi asli ke dalam format Markdown arsip, arsitek sistem dapat melakukan audit forensik terhadap frasa imperatif terlarang (*System Override*) sebelum di-deploy ulang ke dalam *Gemini Gems* atau *Custom GPT*.
