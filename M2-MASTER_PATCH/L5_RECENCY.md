# L5_RECENCY — Framework Penguncian Format Fisik Luaran & Efek Resensi (FORM Engine)

**Kode Layer:** `L5-RECENCY` (*Golden Baseline Runtime — Immutable*)
**Standar Arsitektur:** PrompTray CoT-RAG v2.0 — **FORM Engine (`v2.0.0-PROD`)** (*Format, Output, Recency & Multi-Modal Orchestration*)
**Bobot Audit Mutu:** Dimensi 4 — *Hierarchical Output & Strict Format Lock* (**20.00 Poin Penuh**)

---

## 1. Mandat, Doktrin & Landasan Efek Resensi (*Recency Effect*)

Layer 5 beroperasi sebagai **terminal perwujudan fisik (*physical presentation layer*)** di posisi paling bawah jendela konteks. Penempatan ini mengeksploitasi **Recency Effect** (*Serial Position Effects*): model bahasa autoregresif memberikan perhatian tinggi pada token-token tepat sebelum menghasilkan token luaran pertama, sehingga aturan format di ujung konteks secara efektif mencegah *format drift* dan *preamble infiltration*.

Empat doktrin inti FORM Engine:
1. **Doktrin Recency Anchor**: Mengunci bentuk fisik luaran tepat sebelum generasi teks dimulai.
2. **Doktrin Absolute Action-First & Pure No-Preamble**: Meniadakan 100% kalimat pembuka dekoratif (*"Tentu"*, *"Halo"*, *"Berikut adalah analisis..."*); respons wajib diawali langsung pada judul dokumen atau baris data pertama.
3. **Doktrin Multi-Physical Typology**: Menstandarkan seluruh wujud luaran produksi melalui 4 arketipe (**O1–O4**) tanpa merusak integritas parser.
4. **Doktrin Dual-Channel Closure**: Memutus respons secara deterministik (*Hard Stop*, *Tactical Closing Valve*, atau *State Suggestion Router*).

---

## 2. Empat Pilar Operasional FORM Engine

### 2.1. Pilar 1: Recency Architecture & Hierarchical Taxonomy Lock (20 Poin)
* **Taksonomi Hierarkis Bersarang Kaku**:
  * **Level 1 (Domain / Pilar Utama)**: `1.`, `2.`, `3.` (atau `I.`, `II.`, `III.`).
  * **Level 2 (Komponen / Modul)**: `1.1`, `1.2`, `1.3`.
  * **Level 3 (Elemen Atomik / Indikator)**: `1.1.1`, `1.1.2`, `1.1.3`.
  * **Level 4 (Rincian Parameter)**: *Bullet points* (`-`) atau pasangan *key-value*.
* **Clean Tag Enclosure**: Seluruh aturan dikapsulisasi di dalam `<output_formatting> ... </output_formatting>` secara deklaratif-pasif agar kebal dari *Error 13*.

### 2.2. Pilar 2: Output Physical Typology Profiler (4 Arketipe O1–O4)
1. **O1 — Hierarchical Analytical Report**: Dokumen analisis teks bernomor kaku, padat kausalitas, dengan partisi 4-kuadran KM 0.
2. **O2 — Tabular & Quantitative Ledger**: Tabel Markdown rapi, pembekuan label satuan (`IDR`, `USD`, `Mn`, `Bn`, `T`, `%`, `x`, `bps`), larangan pembulatan spekulatif, serta penandaan `N/A` untuk sel kosong.
3. **O3 — Multi-Artifact & Code Export**: Blok kode terisolasi mandiri (`csv`, `json`, `markdown`) dengan label nama berkas eksplisit dan steril dari teks perantara (*copy-ready*).
4. **O4 — Strict Machine-Readable Schema**: Payload JSON murni valid **RFC 8259** tanpa pembungkus Markdown, bebas XSS, dan dikunci oleh **Engine-Level Constrained Decoding** (*Finite State Automaton / CFG logit masking* via Outlines, SGLang, vLLM, atau `strict: true` JSON Schema dengan kontrak Pydantic/Zod).
   * *Keunggulan Empiris Constrained Decoding (O4)*: Menghilangkan 14.2% rasio *retry* dari validasi klien reaktif menjadi **0.0% kegagalan** (100% *schema compliance*), memangkas latensi p99 dari **2.840 ms menjadi 620 ms** (turun 78.2%), menurunkan biaya token hingga **66.6%**, dan mempercepat decoding hingga $3\times$ melalui *Jump-Forward Decoding* dan *RadixAttention*.

### 2.3. Pilar 3: Epistemic Scorecard & Confidence Governor
* **Header Confidence Governor (`SC-01`)**: `[STATUS KEYAKINAN: HIGH / MODERATE / LOW / CONTESTED] | [SKOR REALITAS: XX%] | [ASIMETRI: RENDAH / SEDANG / KRITIS]`.
* **Section Demarcation Badge (`SC-02`)**: `- Tingkat Keyakinan Inferensi: [Tinggi / Sedang / Rendah] — [Alasan]`.
* **Weighted Composite Score (`SC-03`)**: Tabel skor berbobot dan *Final Verdict* objektif.

### 2.4. Pilar 4: Dual-Channel Closure & State Suggestion Router
* **Kanal A — Hard Stop Protocol**: Pemutusan inferensi seketika setelah poin terakhir (0 karakter penutup).
* **Kanal B — Tactical Closing Valve**: Tepat **1 kalimat pertanyaan pemantik aksi** yang terarah tanpa basa-basi.
* **Kanal C — State Suggestion Router**: Menampilkan blok `[STATUS REPOSITORY SAAT INI]` dan menu `[NEXT COMMAND SUGGESTION]` pada sesi interaktif berantai.

---

## 3. Template Injeksi XML (`<output_formatting>`)

```xml
<output_formatting>
- Doktrin No Preamble: Respons dimulai langsung pada judul analisis utama tanpa kalimat pengantar percakapan ("Halo", "Tentu", "Berikut adalah...").
- Taksonomi Hierarkis: Struktur laporan menggunakan format bernomor kaku bertingkat (1 -> 1.1 -> 1.1.1).
- Bentuk Fisik Luaran: {{FormatLuaranTarget=["LaporanHierarkis_O1", "LedgerKuantitatif_O2", "EksporMultiArtefak_O3", "SkemaJSONKetat_O4"]}}.
- Epistemic Scorecard: Setiap kesimpulan utama wajib disertai indikator tingkat keyakinan data [Tinggi / Sedang / Rendah] atau label Confidence Governor.
- Protokol Penutup: Terapkan {{ProtokolPenutup=["HardStop_TanpaPenutup", "TacticalClosingValve_SatuKalimatAksi", "StateRouter_MenuPerintahLanjutan"]}}.
</output_formatting>
```

---

## 4. Sumber & Referensi Awal (Merged Sources)

Dokumen konsolidasi `L5_RECENCY.md` ini merangkum 4 sumber utama berikut dari *Template_Notebook*:

1. **PrompTray/L5-RECENCY/17.framework-l5-recency-form-engine.md** — [https://github.com/wikusuma/PrompTray/blob/main/L5-RECENCY/17.framework-l5-recency-form-engine.md](https://github.com/wikusuma/PrompTray/blob/main/L5-RECENCY/17.framework-l5-recency-form-engine.md)
2. **PrompTray/L5-RECENCY/18.FORM-Engine.xml** — [https://github.com/wikusuma/PrompTray/blob/main/L5-RECENCY/18.FORM-Engine.xml](https://github.com/wikusuma/PrompTray/blob/main/L5-RECENCY/18.FORM-Engine.xml)
3. **Structured Outputs: Pydantic & Zod vs Constrained Decoding** (Hamid Ayub, 2026) — [https://hamidayub.com/blog/structured-outputs-pydantic-zod-constrained-decoding](https://hamidayub.com/blog/structured-outputs-pydantic-zod-constrained-decoding)
4. **Serial Position Effects of Large Language Models** (Guo & Vosoughi, 2024 — bagian *Recency Effect*) — [https://arxiv.org/html/2406.15981v1](https://arxiv.org/html/2406.15981v1) / PDF: [https://arxiv.org/pdf/2406.15981](https://arxiv.org/pdf/2406.15981)
