# M1_MASTER_ORCHESTRATOR — Framework Master Compiler, Deklaratif & Optimasi Token

**Kode Modul:** `M1_MASTER_ORCHESTRATOR` (Master Control & Change Management)
**Standar Arsitektur:** PrompTray CoT-RAG v2.0 (5-Layer Operational Runtime)
**Peran Sistem:** *Single Source of Truth* pengendali notebook yang mengompilasi kebutuhan mentah menjadi kartu instruksi sistem modular berstandar produksi, menjalankan optimasi deklaratif, mengompresi token, serta menegakkan *quality gate* 100 poin sebelum rilis.

---

## 1. Mandat & Prinsip Kerja Master Compiler Orchestrator

Lingkungan produksi dan eksekusi *notebook* modern menuntut pergeseran dari rekayasa prompt manual (*ad-hoc prompting*) menuju **kompilasi prompt deklaratif otomatis** (*declarative prompt compilation*), di mana spesifikasi kebutuhan diterjemahkan menjadi artefak terkompilasi yang modular, portabel lintas model, dan teruji secara kuantitatif.

Alur kerja **Master Compiler Orchestrator** berjalan dalam tiga fase utama:
1. **Pre-Compilation Scan**: Mengidentifikasi tipologi data masukan (**A1–A4** pada L2), arketipe metodologi penalaran (**M1–M4** pada L3), serta wujud fisik luaran (**O1–O4** pada L5).
2. **Sequential Layer Compilation**: Menyusun dan menyinkronkan blok instruksi secara berurutan dari `<layer_1_primacy>` hingga `<layer_5_recency>` dengan memanfaatkan *Serial Position Effects* (primasi di awal, resensi di akhir).
3. **Entailment Validation & Quality Gate**: Memastikan minimal **85%** substansi kebutuhan pengguna terpenuhi tanpa galat sintaksis, lalu memvalidasi kartu instruksi melalui siklus optimasi dan audit 100 poin (ambang lulus **$\ge 80$ poin**).

---

## 2. Kompilasi Deklaratif & Optimasi Reflektif (DSPy & GEPA)

Untuk menghilangkan ketergantungan pada *prompt template* yang rapuh, M1 mengadopsi paradigma pemrograman deklaratif berbasis **DSPy** (*Declarative Self-improving Python*):

* **Pemisahan Kontrak & Eksekusi (*Signatures & Modules*)**: Kebutuhan tugas dinyatakan dalam *Signature* (mis. `context, question -> answer`) dengan instruksi L1 ditanam pada *docstring* kelas, sementara strategi nalar dibungkus dalam modul (*Predict*, *ChainOfThought*, *ReAct*, *ProgramOfThought*).
* **Optimasi Dua-Model Reflektif (*dspy.GEPA*)**: Berbeda dengan pengoptimal skalar berbasis coba-coba, **GEPA** (*Generalized Error-driven Prompt Augmentation*) memisahkan dua peran model:
  * **Student LM** (~90–95% panggilan API): Model cepat dan hemat biaya untuk inferensi bervolume tinggi.
  * **Reflection LM** (~5–10% panggilan API): Model penalaran kuat (*thinking model*) yang menganalisis pola kegagalan secara tekstual, menyusun perbaikan instruksi, dan memvalidasi ulang hingga konvergen.
* **Metodologi Meta-Prompt Architect**: Mengintegrasikan konstruksi 7-elemen (termasuk kerangka RTF, analisis niat 3-lapis, ulasan pakar ganda, dan penekan halusinasi 4-bagian) dalam dua mode kerja: **Mode A (New)** untuk kebutuhan baru dan **Mode B (Optimization)** untuk diagnosis serta penulisan ulang prompt lama dengan tabel perbandingan perubahan.

---

## 3. Pipeline Optimasi Token & Kompresi Konteks (LLMLingua Series)

Instruksi sistem 5-layer beserta konteks RAG dapat membengkak hingga puluhan ribu token, meningkatkan latensi dan biaya. M1 mengintegrasikan mesin kompresi **LLMLingua-2** (dan **LongLLMLingua** untuk skenario RAG multi-dokumen):

* **Mekanisme LLMLingua v1 vs. LLMLingua-2**:
  * *LLMLingua v1*: Menggunakan *budget controller* dinamis dan algoritma iteratif berbasis *perplexity* dari model decoder kecil (mis. LLaMA-2-7B / GPT-2) untuk memangkas token berentropi rendah hingga $20\times$.
  * *LLMLingua-2*: Memformulasikan kompresi sebagai **klasifikasi token biner** (*preserve* vs. *discard*) menggunakan *encoder* dua arah (**XLM-RoBERTa-large** 355M atau **BERT-base** 110M) hasil distilasi data GPT-4. Pendekatan *task-agnostic* ini berjalan **$3\times$–$6\times$ lebih cepat** daripada metode sebelumnya dan mempercepat latensi *end-to-end* **$1.6\times$–$2.9\times$** pada rasio kompresi $2\times$–$5\times$.
* **Aturan Pengecualian & Titik Impas (*Break-Even*) Operasional**:
  * **Kompresi Manual Lebih Dulu**: Pemangkasan instruksi duplikat, konteks usang, dan prosa bertele-tele menjadi daftar terstruktur memangkas **20%–40%** token tanpa latensi tambahan.
  * **Zona Pengecualian**: Jangan mengompresi secara otomatis blok pembatas XML (`<context>`, `<thinking>`, `<governance_and_safety>`, `<output_formatting>`), rantai nalar bertahap yang sensitif, spesifikasi teknis presisi, atau kode program.
  * **Pertimbangan Hardware & Serving**: Pada panjang konteks $>5.000$ token, kompresi dapat menurunkan latensi hingga 18% dan memangkas penggunaan memori GPU hingga 75%; namun pada *serving framework* teroptimasi (seperti vLLM) atau keluaran panjang, *overhead* prapemrosesan harus dihitung terhadap titik impas latensi.

---

## 4. Sistem Audit Mutu 100-Poin (Quality Gate Pra-Rilis)

Sebelum kartu instruksi dirilis ke produksi atau dibekukan di baseline, M1 menghitung skor kelayakan kuantitatif:

$$S_{\text{total}} = 20 \times \sum_{i=1}^{5} \left( w_i \cdot s_i \right), \quad s_i \in [1, 5]$$

| Dimensi Audit ($i$) | Kriteria Penilaian | Bobot ($w_i$) | Syarat Minimum ($s_i \ge 3$) |
| :--- | :--- | :---: | :--- |
| **1. Role & Intent Alignment** | Kejelasan spesifikasi peran L1, batas kemampuan, & *negative scope* | 0.25 | Peran ekspertis & larangan ruang lingkup eksplisit |
| **2. Security & Data Isolation** | Ketahanan L2 terhadap IPI & karantina data pasif | 0.25 | Pembatas XML utuh, data pasif 100% terisolasi |
| **3. Reasoning Rigor (CoT)** | Struktur nalar L3 (EM-loop, ToT, atau *pseudo-code*) | 0.20 | Rantai nalar bertahap dengan verifikasi jelas |
| **4. Parser & Schema Strictness** | Eliminasi *preamble* L5 & ketepatan skema JSON/Pydantic L4 | 0.15 | 100% deterministik tanpa *syntax error* atau basa-basi |
| **5. Token Efficiency & Context** | Bebas redundansi naratif, terkompresi optimal via LLMLingua | 0.15 | *Information density* tinggi, hemat token |

**Ambang Kelulusan:** $S_{\text{total}} \ge 80$ dan **tidak ada satu pun dimensi** bernilai $s_i \le 2$. Jika gagal setelah 2 putaran revisi otomatis, sistem menandai status `Status: Not Met` untuk tinjauan manual.

---

## 5. Sumber & Referensi Awal (Merged Sources)

Dokumen konsolidasi `M1_MASTER_ORCHESTRATOR.md` ini merangkum dan mensintesis 15 sumber berikut dari *Template_Notebook*:

1. **Arsitektur Industri PrompTray CoT-RAG v2.0: Panduan Meta-Prompt Compilation, Optimasi Notebook LLM, dan Pertahanan Epistemik Versi Produksi** (Dokumen Markdown internal notebook).
2. **Meta-Prompt Architect - YouMind Skill** — [https://youmind.com/skills/meta-prompt-architect-ZB8wDKV9edDPbf](https://youmind.com/skills/meta-prompt-architect-ZB8wDKV9edDPbf)
3. **DSPy: Program, don't prompt, your LLMs** — [https://dspy.ai/current/](https://dspy.ai/current/)
4. **DSPy: Definition and Examples - Prompt Guide** — [https://prompt-guide.com/en/glossaire/dspy-definition-and-examples](https://prompt-guide.com/en/glossaire/dspy-definition-and-examples)
5. **Prompting with DSPy: A New Approach - DigitalOcean** — [https://www.digitalocean.com/community/tutorials/prompting-with-dspy](https://www.digitalocean.com/community/tutorials/prompting-with-dspy)
6. **Tutorial: Advanced Tool Use - DSPy** — [https://dspy.ai/current/tutorials/tool_use/](https://dspy.ai/current/tutorials/tool_use/)
7. **Prompt Optimization for Language Models with DSPy GEPA - Google Colab** — [https://colab.research.google.com/github/huggingface/cookbook/blob/main/notebooks/en/dspy_gepa.ipynb](https://colab.research.google.com/github/huggingface/cookbook/blob/main/notebooks/en/dspy_gepa.ipynb)
8. **Prompt Optimization for Language Models with DSPy GEPA - Hugging Face** — [https://huggingface.co/learn/cookbook/en/dspy_gepa](https://huggingface.co/learn/cookbook/en/dspy_gepa) *(mirror)*
9. **LLMLingua Series - Microsoft Research** — [https://www.microsoft.com/en-us/research/project/llmlingua/llmlingua/](https://www.microsoft.com/en-us/research/project/llmlingua/llmlingua/)
10. **LLMLingua: Compressing Prompts for Accelerated Inference of Large Language Models** — [https://arxiv.org/html/2310.05736v2](https://arxiv.org/html/2310.05736v2) / PDF: [https://arxiv.org/pdf/2310.05736](https://arxiv.org/pdf/2310.05736)
11. **LLMLingua-2: Data Distillation for Efficient and Faithful Task-Agnostic Prompt Compression** — [https://arxiv.org/html/2403.12968v2](https://arxiv.org/html/2403.12968v2) / PDF: [https://arxiv.org/pdf/2403.12968](https://arxiv.org/pdf/2403.12968)
12. **Prompt Compression in Diffusion Large Language Models: Evaluating LLMLingua-2 on LLaDA** — [https://arxiv.org/html/2605.17932v2](https://arxiv.org/html/2605.17932v2)
13. **Prompt Compression in the Wild: Measuring Latency, Rate Adherence, and Quality for Faster LLM Inference** — [https://arxiv.org/pdf/2604.02985](https://arxiv.org/pdf/2604.02985)
14. **Prompt Compression: Cut Token Costs Without Losing Quality - NeuralTrust** — [https://neuraltrust.ai/blog/prompt-compression-guide](https://neuraltrust.ai/blog/prompt-compression-guide)
