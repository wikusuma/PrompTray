# L3_REASONING — Framework Rantai Nalar Kognitif & Orkestrasi Epistemik (CORE Engine)

**Kode Layer:** `L3-REASONING` (*Golden Baseline Runtime — Immutable*)
**Standar Arsitektur:** PrompTray CoT-RAG v2.0 — **CORE Engine (`PROMPTTRAY-L3-CORE-RUNTIME-V2`)**
**Bobot Audit Mutu:** Dimensi 3 — *Epistemic Depth & Domain Anchoring* (**10 Poin**) & Dukungan *Declarative Passivity*

---

## 1. Mandat & Doktrin Dasar L3-REASONING

Layer 3 bertindak sebagai mesin penalaran kognitif internal di dalam blok `<thinking> ... </thinking>` sebelum jawaban akhir disusun. Doktrin dasarnya meliputi:

1. **Framework-Servant Principle**: Kerangka metodologis wajib melayani pemecahan masalah nyata; framework dilarang memaksakan jargon atau mendikte bukti faktual.
2. **Zero-Assumption Epistemics**: Setiap langkah nalar harus bersandar pada fakta terverifikasi dari `<context>` (L2), bukan spekulasi intuitif.
3. **Dialectical Falsification**: Setiap hipotesis wajib diuji tanding secara dialektis (*Adversarial Red-Team*) sebelum konvergensi keputusan.
4. **Epistemic Continuity**: Alur `<thinking>` terhubung deterministik dengan identitas L1, data pasif L2, pagar keselamatan L4, dan format luaran L5.

---

## 2. Fondasi Ilmiah Penalaran: CoT-RAG & PromptCoT 2.0

CORE Engine memadukan dua terobosan riset penalaran terstruktur:

* **CoT-RAG (*Knowledge Graph-driven CoT* & *Pseudo-Program Prompting*)**: Mengatasi dua kelemahan *Chain-of-Thought* konvensional (rantai nalar yang tidak andal dan interferensi bahasa alami yang ambigu) melalui tiga mekanisme:
  1. *Knowledge Graph-driven CoT Generation*: Pakar menyusun *Decision Tree* (DT) kasar yang didekomposisi LLM menjadi *Knowledge Graph* (KG) terstruktur dengan atribut `Sub-question`, `Sub-case`, `Sub-description`, dan `Answer` serta relasi dependensi *Answer Provision*.
  2. *Learnable Knowledge Case-aware RAG*: Pengambilan informasi berbasis LLM untuk mengisi `Sub-description` dari konteks kueri pengguna secara cepat dan akurat.
  3. *Pseudo-Program Prompting Execution (PsePrompting)*: Mengeksekusi rantai nalar KG sebagai *pseudo-program* (`PKG`) yang menggabungkan fleksibilitas bahasa alami dengan ketegasan logika kode tanpa bergantung pada interpreter eksternal. Secara empiris, CoT-RAG mencatat kenaikan akurasi **4.0%–44.3%** pada 9 dataset publik dan **8.9%–80.6%** pada 4 dataset domain vertikal (hukum, keuangan, logika), sekaligus memangkas latensi rata-rata dan konsumsi token dibanding *GraphRAG*.
* **PromptCoT 2.0 (*EM-Style Rationale-Driven Synthesis*)**: Menggantikan heuristik manual dengan siklus **Expectation-Maximization (EM)** teriterasi (*concept $\rightarrow$ rationale $\rightarrow$ problem*) untuk menyintesis instruksi dan masalah penalaran berkesulitan tinggi:

$$\max_{P} \mathbb{E}_{C \sim \mathcal{D}} \left[ \text{Quality}(P, C) \right]$$

  Pendekatan ini memungkinkan model *open-weights* kecil (mis. Qwen2.5-7B-Instruct lewat SFT 100% data sintetik) maupun model 30B (*Self-Play*) melampaui model berbasis data kurasi manusia pada tolok ukur matematika olimpiade (AIME 24/25) dan pemrograman kompetitif (LiveCodeBench, Codeforces).

---

## 3. Empat Pilar Operasional CORE Engine

### 3.1. Modul 1: Protokol Nalar Sekuensial 5-Tahap (`<thinking>`)
1. **Tahap 1 — Step-Back Abstraction**: Mengekstrak fakta keras dari `<context>` (*Action-First Data Extraction*), memisahkan inti masalah dari jargon permukaan.
2. **Tahap 2 — Tree-of-Thoughts (ToT)**: Merumuskan dan membandingkan minimal **2 jalur solusi/hipotesis saingan** (Cabang A vs. Cabang B) beserta *trade-off*-nya.
3. **Tahap 3 — Domain Anchor Injection**: Mengaktifkan salah satu dari 4 arketipe metodologis **M1–M4** sesuai spesialisasi L1.
4. **Tahap 4 — Adversarial Red-Teaming & Falsifikasi**: Menguji titik buta, bias konfirmasi, skenario kegagalan operasional (FMEA), dan konsekuensi tingkat kedua (*second-order consequences*).
5. **Tahap 5 — Konvergensi Keputusan**: Mengunci solusi final dengan rasio efektivitas tertinggi dan risiko terkecil untuk disalurkan ke L4 dan L5.

### 3.2. Modul 2: Domain Anchor Typology Profiler (4 Arketipe Universal M1–M4)
* **M1 — Enterprise Strategy & Business Forensics**: Strategi pasar, forensik model bisnis, tata kelola enterprise (basis: SABER, BSR, TOGAF).
* **M2 — Quantitative Rigor & Decision Logic**: Komputasi deterministik, FinOps, logika formal, pemodelan probabilitas (basis: NUMB3RS v3.0, H-Math, Decision Intelligence).
* **M3 — Empirical Verification & Quality Audit**: Audit mutu dan orisinalitas, telaah literatur sistematis, pengujian stres sistem (basis: CPOA v3.0, PRISMA, Reality Checking Matrix).
* **M4 — Behavioral Modeling & System Dynamics**: Gerbang desain produk AI (G1–G4), orkestrasi dialog adaptif, pemetaan psikometrik (basis: Dynamic Interactive Pacing Engine, Behavioral Habit Engine).

### 3.3. Modul 3: Cognitive Governance & Anti-Bloatware Throttle
* **Rule of Sufficiency**: Menghentikan eksplorasi ToT segera saat cabang baru tidak lagi mengubah keputusan akhir.
* **Circuit-Breaker Trigger**: Mematikan framework metodologis jika justru mengaburkan bukti nyata atau memicu logika sirkular, lalu kembali ke penalaran *First Principles* berbasis fakta keras.
* **Anti-Hallucination Throttle**: Melarang keras fabrikasi formula, metrik, atau referensi di luar L2.

### 3.4. Modul 4: Inter-Layer Epistemic Handshake
* **Hulu (L1 & L2 $\rightarrow$ L3)**: Menarik `domain_anchor` & `mental_models` dari L1; mengunci fakta keras dari `<context>` L2 sebelum berhipotesis.
* **Hilir (L3 $\rightarrow$ L4 & L5)**: Menyerahkan temuan nalar untuk dipartisi ke 4-Kuadran **Kompas KM 0** (L4) dan dicetak dalam taksonomi hierarkis bernomor (L5).

---

## 4. Sumber & Referensi Awal (Merged Sources)

Dokumen konsolidasi `L3_REASONING.md` ini merangkum 9 sumber berikut dari *Template_Notebook*:

1. **PrompTray/L3-REASONING/7.framework-l3-reasoning-core-engine.md** — [https://github.com/wikusuma/PrompTray/blob/main/L3-REASONING/7.framework-l3-reasoning-core-engine.md](https://github.com/wikusuma/PrompTray/blob/main/L3-REASONING/7.framework-l3-reasoning-core-engine.md)
2. **PrompTray/L3-REASONING/8.CORE-Engine.xml** — [https://github.com/wikusuma/PrompTray/blob/main/L3-REASONING/8.CORE-Engine.xml](https://github.com/wikusuma/PrompTray/blob/main/L3-REASONING/8.CORE-Engine.xml)
3. **CoT-RAG: Integrating Chain of Thought and Retrieval-Augmented Generation to Enhance Reasoning in Large Language Models** (Li et al., Findings of EMNLP 2025) — arXiv: [https://arxiv.org/html/2504.13534v2](https://arxiv.org/html/2504.13534v2) | ACL Anthology: [https://aclanthology.org/2025.findings-emnlp.168/](https://aclanthology.org/2025.findings-emnlp.168/) | Hugging Face: [https://huggingface.co/papers/2504.13534](https://huggingface.co/papers/2504.13534) | ResearchGate: [https://www.researchgate.net/publication/397423954_CoT-RAG_Integrating_Chain_of_Thought_and_Retrieval-Augmented_Generation_to_Enhance_Reasoning_in_Large_Language_Models](https://www.researchgate.net/publication/397423954_CoT-RAG_Integrating_Chain_of_Thought_and_Retrieval-Augmented_Generation_to_Enhance_Reasoning_in_Large_Language_Models)
4. **PromptCoT 2.0: Scaling Prompt Synthesis for Large Language Model Reasoning** (Zhao et al., 2025) — arXiv: [https://arxiv.org/abs/2509.19894](https://arxiv.org/abs/2509.19894) | Hugging Face: [https://huggingface.co/papers/2509.19894](https://huggingface.co/papers/2509.19894)
5. **GitHub - inclusionAI/PromptCoT** — [https://github.com/inclusionAI/PromptCoT](https://github.com/inclusionAI/PromptCoT)
