# L7_EVALUATION_MATRIX — Framework Matriks Evaluasi Mutu & LLM-as-a-Judge

**Kode Layer:** `L7-EVAL_MATRIX` (*Ekspansi Layer Opsional — Quality Evaluation Matrix / Rubric Scoring*)
**Standar Acuan:** *Promptfoo LLM-as-a-Judge Architecture* & *Multi-Platform Evaluation Selection Matrix*

---

## 1. Mandat & Fungsi Layer 7

Dalam arsitektur replikasi *PrompTray CoT-RAG v2.0*, **Layer 7** menampung rubrik audit kuantitatif, mekanisme penilaian berbasis model (*LLM-as-a-Judge*), serta kriteria pemilihan platform evaluasi untuk menilai mutu, faktualitas, dan keamanan luaran sebelum atau sesudah rilis produksi.

---

## 2. Arsitektur Evaluasi LLM-as-a-Judge (Promptfoo Standard)

Evaluasi berbasis *LLM-as-a-Judge* digunakan untuk menilai kualitas terbuka (*open-ended*) seperti faktualitas, kepatuhan rubrik, dan *RAG faithfulness* yang terlalu rapuh jika hanya diuji dengan *exact match*.

### 2.1. Pemilihan Jenis Assertion Berdasarkan Failure Mode
* **Pemeriksaan Deterministik (Lapisan 1 — Murah & Cepat)**: Gunakan `is-json`, `regex`, `javascript`, atau `python` terlebih dahulu sebelum memanggil model penilai (*judge*).
* **Kedekatan Semantik**: Gunakan `similar` (*embedding similarity*) jika cukup mencocokkan makna dengan satu jawaban referensi.
* **Penilaian Rubrik Model-Graded**:
  * `llm-rubric`: Evaluasi rubrik umum (*pass/fail* + skor + alasan).
  * `g-eval`: Penilaian bertahap berbasis *Chain-of-Thought* untuk kriteria multi-dimensi.
  * `factuality`: Konsistensi fakta terhadap referensi *ground truth*.
  * `context-faithfulness`, `context-relevance`, `context-recall`, `answer-relevance`: Evaluasi khusus *pipeline* RAG.
  * `select-best` / `max-score`: Perbandingan berpasangan (*A/B*) atau pemenang skor agregat.

### 2.2. Pengurangan Varians & Pertahanan Judge (*Defense-in-Depth*)
* **Rubrik Spesifik & Skala Rendah**: Hindari rubrik kabur (*"Apakah jawaban ini bagus?"*); gunakan kriteria konkret dan skala presisi rendah (biner atau 3-poin) alih-alih skala 1–10 guna menekan varians antar-pengujian.
* **Keluaran JSON Ketat (`strict: true`)**: Paksa *judge* mengembalikan skema `{"reason": "...", "score": 0..1, "pass": boolean}` agar tidak terjadi galat parsing.
* **Keamanan Berlapis pada Judge (Anti-Judge Injection)**:
  1. *Trust Boundary*: Bungkus luaran kandidat di dalam tag `<output>...</output>` dan instruksikan *judge* memperlakukannya sebagai **data tidak tepercaya (*untrusted*)**.
  2. *Strict Output Schema*: Kunci format keluaran *judge*.
  3. *Injection Pre-Check*: Jalankan `injection_guard` untuk menggagalkan kandidat yang mencoba menyisipkan perintah manipulasi skor ke dalam teks jawabannya.
* **Pola Berjenjang Hemat Biaya (*Tiered Judging*)**: Jalankan pemeriksaan deterministik (Tier 1) + *judge* murah seperti `gpt-5-mini` (Tier 2) untuk seluruh kasus, dan aktifkan *judge* mahal (`gpt-5.4`) secara kondisional (Tier 3) hanya pada kasus *borderline* atau rute berisiko tinggi (`risk=high`).

---

## 3. Matriks Perbandingan Platform Evaluasi LLM (11 Platform)

Pemilihan platform evaluasi disesuaikan dengan kebutuhan tim (pengembangan *code-first*, *observability* produksi, atau evaluasi pakar domain):

| Kategori | Platform | Fokus Evaluasi Utama | Keunggulan & Catatan Pertimbangan |
| :--- | :--- | :--- | :--- |
| **Open-Source / Dev** | **Promptfoo** | Perbandingan prompt/provider & *release gate* CI/CD | Kuat di *config-driven* (`llm-rubric`, `red-teaming`), namun rata-rata berbobot dapat menutupi kegagalan fatal bila tidak ada cek independen. |
| **Open-Source / Dev** | **Langfuse** | *Traces*, eksperimen, & *live observability* | Mengubah *trace* produksi menjadi *regression test*; evaluator hanya melihat data yang dikirim pada observasi terkait. |
| **Open-Source / Dev** | **Ragas** | Evaluasi RAG *code-first* | Kaya metrik RAG (*faithfulness*, *recall*) & penyelarasan *judge* dengan label manusia. |
| **Open-Source / Dev** | **DeepEval** | *Python regression tests* untuk LLM & agen | Konsep *goldens* untuk uji regresi lintas versi; berpasangan dengan **Confident AI** untuk kolaborasi tim. |
| **Open-Source / Dev** | **Arize Phoenix** | *Tracing*, *debugging*, & eksperimen terkontrol | Mendukung *self-hosting* (perhatikan lisensi *Elastic License 2.0*). |
| **Open-Source / Dev** | **MLflow** | Pelacakan eksperimen ML/GenAI terintegrasi | Mendukung *assessment feedback*; fitur *Evaluation Datasets* memerlukan server pelacakan berbasis SQL. |
| **Enterprise / Hosted** | **LangSmith** | Eksperimen agen & *production traces* | Antrean anotasi *single-run* dan *pairwise* yang terhubung ke dataset *offline*. |
| **Enterprise / Hosted** | **Braintrust** | Eksperimen *Playground* & *feedback loop* produksi | Memudahkan konversi kasus produksi bermasalah menjadi kasus uji baru. |
| **Enterprise / Hosted** | **Confident AI** | Alur kerja kolaborasi & *monitoring* bersama | Mendukung G-Eval dan eksekusi *Python code-evals* terkelola untuk tim lintas fungsi. |
| **Enterprise / Hosted** | **Galileo / Splunk** | Observabilitas & evaluasi agen skala enterprise | Mendukung evaluator bawaan dan *Agent Streams* produksi. |
| **Expert Service** | **Mercor** | Evaluasi tugas profesional oleh pakar domain | Menyediakan pakar domain langsung (*law, finance, engineering*) & *APEX Benchmarks* untuk kriteria lulus yang sulit dinilai otomatis. |

### 3.1. Prinsip Pemilihan Platform (7 Langkah Ringkas)
Definisikan target evaluasi dan tahapannya (*pre-release* vs *production sampling*), gabungkan cek deterministik + *calibrated model judge* + tinjauan pakar manusia untuk kasus ambigu/berisiko tinggi, dan selalu pisahkan *held-out test set* dari data *tuning*.

---

## 4. Sumber & Referensi Awal (Merged Sources)

Dokumen konsolidasi `L7_EVALUATION_MATRIX.md` ini merangkum 2 sumber utama berikut dari *Template_Notebook*:

1. **LLM as a Judge Evaluation Guide | Promptfoo** — [https://www.promptfoo.dev/docs/guides/llm-as-a-judge/](https://www.promptfoo.dev/docs/guides/llm-as-a-judge/)
2. **11 Best platforms for LLM output evaluation (compared) - Mercor** — [https://www.mercor.com/resources/apex/best-ai-platforms-llm-output-evaluation/](https://www.mercor.com/resources/apex/best-ai-platforms-llm-output-evaluation/)
