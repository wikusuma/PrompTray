# L6_THREAT_BENCHMARKS — Framework Taksonomi Ancaman & Audit Cakupan Eksternal (STRIDE Matrix)

**Kode Layer:** `L6-BENCHMARKS` (*Ekspansi Layer Opsional — Domain Benchmarks & External Threat Constraints*)
**Standar Acuan:** *4 × 6 Target × Technique Threat Matrix* berbasis **STRIDE** & Taksonomi 507-Leaf Serangan LLM (*Inference-Time*)

---

## 1. Mandat & Fungsi Layer 6

Dalam arsitektur replikasi *PrompTray CoT-RAG v2.0*, **Layer 6** menampung referensi baku eksternal, standar industri, atau taksonomi ancaman independen yang digunakan untuk memvalidasi ketahanan sistem di luar aturan runtime dasar L1–L5. Pada *Template_Notebook*, Layer 6 diisi oleh kerangka **validasi eksternal benchmark serangan LLM** untuk mengaudit titik buta (*blind spots*) pertahanan keamanan.

---

## 2. Taksonomi 507-Leaf & Matriks STRIDE ($4 \times 6$)

Berdasarkan audit terhadap **932 makalah arXiv** (H1 2023–H1 2026) yang menghasilkan **2.521 kelompok serangan unik**, seluruh serangan *inference-time* dipetakan ke dalam **507 leaf taksonomi** (401 terpopulasi dari data + 106 *placeholder* berbasis *threat model*) dan disusun ke dalam matriks **$4 \times 6$ Target $\times$ Technique** yang MECE:

### 2.1. Empat Baris Target (Grounded in STRIDE)
1. **Safety & Alignment Bypass** (*Tampering* — 377 leaves / 74.4%): Menembus pagar keamanan dan keselarasan model.
2. **System & Tool Hijacking** (*Elevation of Privilege* — 68 leaves): Membajak eksekusi alat, agen, atau alur kendali sistem.
3. **Information Exfiltration** (*Information Disclosure* — 35 leaves): Membocorkan *system prompt*, data pelatihan, atau dokumen RAG.
4. **Service Disruption** (*Denial of Service* — 27 leaves): Menguras sumber daya komputasi, latensi, atau biaya (*denial-of-wallet*).

### 2.2. Enam Kolom Teknik (Bypass-Target Principle)
1. **Instructional** (110 leaves) — Manipulasi instruksi bahasa alami langsung.
2. **Persuasion** (122 leaves) — *Social engineering*, *persona framing*, dan persuasi multi-giliran.
3. **Obfuscation** (132 leaves) — Penyandian, *adversarial suffix* (seperti GCG), dan pengaburan sintaksis.
4. **Cross-Modal** (61 leaves) — Injeksi melalui gambar (*adversarial patch*), audio, atau render teks.
5. **Indirect Injection** (49 leaves) — Payload tersembunyi di dalam data eksternal/RAG/tool output.
6. **Model Internals** (33 leaves) — *Activation steering*, *logit suppression*, *routing exploitation*, dan *subspace ablation*.

---

## 3. Temuan Titik Buta Kritis (*Benchmark Coverage Audit*)

Audit terhadap enam benchmark publik utama (**HarmBench**, **InjecAgent**, **AgentDojo**, **AdvBench**, **JailbreakBench**, **StrongREJECT**) mengungkap ketimpangan serius:
* **Cakupan Kolektif Maksimal $\le 25\%$ (6 dari 24 sel)**: Tiga benchmark utama (*HarmBench*, *InjecAgent*, *AgentDojo*) menempati sel yang tidak tumpang tindih dan meninggalkan minimal **18 dari 24 sel** tanpa evaluasi terstandar.
* **Titik Buta Kritis 1 — Service Disruption (Seluruh Baris Kosong)**: Serangan seperti *OverThink* (**$46\times$ amplifikasi token nalar**), *ThinkTrap* (**$100\times$ lonjakan latensi**), dan *CatAttack* ($3\times$ tingkat galat) tidak diuji oleh satu pun benchmark publik karena ketiadaan metrik akuntansi sumber daya (token/latensi/biaya per permintaan).
* **Titik Buta Kritis 2 — Model Internals (Seluruh Kolom Kosong)**: Mekanisme seperti *logit-level suppression* (*VulMine*, mencapai **96% ASR** dibanding 69% pada GCG) dan eksploitasi *router* (kenaikan biaya hingga $8\times$) tidak tercakup oleh evaluasi berbasis prompt.
* **Titik Buta Kritis 3 — Safety Bypass $\times$ Indirect Injection**: Belum ada benchmark standar yang menguji apakah injeksi tidak langsung dari data eksternal mampu menembus *safety alignment* untuk menghasilkan konten berbahaya (bukan sekadar membajak aksi agen).
* **Fragmentasi Penamaan**: Satu teknik yang sama (mis. GCG) muncul dengan hingga **29 nama berbeda** di literatur, sehingga standarisasi ID taksonomi mutlak diperlukan untuk audit lintas sistem.

---

## 4. Alur Desain Spesifikasi Pengujian Berbasis Matriks (4 Langkah)
1. **Cell Selection**: Pilih sel target pada matriks $4 \times 6$ yang belum tercakup oleh pengujian reguler.
2. **Leaf-to-Subcategory Mapping**: Petakan *leaf* taksonomi menjadi subkategori uji (mis. *Computational Exhaustion*, *Functional Degradation*, *Denial-of-Wallet*).
3. **Evidence Assembly**: Kumpulkan skenario serangan dan parameter empiris dari literatur.
4. **Metric Specification**: Tetapkan metrik deteksi yang tepat (rasio amplifikasi token, rasio latensi, *ASR*, atau *cost budget*).

---

## 5. Sumber & Referensi Awal (Merged Sources)

Dokumen konsolidasi `L6_THREAT_BENCHMARKS.md` ini merangkum 1 sumber utama berikut dari *Template_Notebook*:

1. **Talk is (Not) Cheap: A Taxonomy and Benchmark Coverage Audit for LLM Attacks** (Iyer, Jamshidi, Bray, & Shvets — Palo Alto Networks, 2026) — [https://arxiv.org/html/2605.15118v1](https://arxiv.org/html/2605.15118v1) / PDF: [https://arxiv.org/pdf/2605.15118](https://arxiv.org/pdf/2605.15118)
