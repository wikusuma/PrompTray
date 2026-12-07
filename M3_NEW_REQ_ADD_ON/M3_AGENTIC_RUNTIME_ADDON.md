# M3_AGENTIC_RUNTIME_ADDON: Ekspansi Runtime Agentik, Multi-Agen, dan Perbaikan Model untuk Template_Notebook

Arsitektur inti `Template_Notebook` dibangun di atas *Golden Baseline Runtime* lima lapisan (`L1_PRIMACY` hingga `L5_RECENCY`) yang dikompilasi oleh `M1_MASTER_ORCHESTRATOR` dan diperkaya oleh `M2_PROMPTCOT_ENGINE`. Pada cakupan kompilasi *system prompt* statis dalam satu giliran (*single-turn compilation*), ekosistem tersebut telah mencapai skor kelayakan penuh 100.00/100.00 poin menurut standar audit lima dimensi PrompTray. Namun, kebutuhan rekayasa AI modern menuntut kemampuan yang melampaui kompilasi prompt statis: agen harus mampu menavigasi situs web langsung secara *long-horizon*, membangun dan menguji repositori kode di dalam kontainer terisolasi, berkoordinasi dalam kawanan multi-agen berskala ratusan hingga ribuan entitas, serta memperbaiki cacat model hingga ke tingkat bobot tanpa menimbulkan regresi.

Untuk menjawab kebutuhan tersebut tanpa melanggar prinsip tata kelola perubahan yang ditetapkan dalam dokumen *Prinsip Dasar & Filosofi Replikasi Arsitektur Notebook*, seluruh kapabilitas dari lima repositori baru (`WebRelay`, `ProgramGen`, `NatureSwarm`, `Bench-DoReMi`, dan `MobileWorld-Safety`) dikonsolidasikan ke dalam modul add-on **M3 (`M3_AGENTIC_RUNTIME_ADDON.md`)**. Secara fungsional, modul ini bertipe **New Requirement / Add-on (M3)** karena memperkenalkan paradigma *agentic runtime* yang sama sekali berbeda dari kompilasi prompt M1 maupun *patch* sintesis internal M2. Secara tata kelola repositori, dokumen ini tetap ditempatkan pada slot **`S2_SYSTEM_PATCH`** pasca-rilis baseline sehingga seluruh berkas inti **L1–L5 dipertahankan dalam status beku (*immutable*)**.

Perbedaan peran antara modul pengendali M1, modul *patch* M2, dan modul add-on M3 dirangkum pada tabel berikut untuk menjaga kejelasan batas wewenang di dalam `Template_Notebook`.

| Dimensi Arsitektural | M1 (`M1_MASTER_ORCHESTRATOR`) | M2 (`M2_PROMPTCOT_ENGINE`) | M3 (`M3_AGENTIC_RUNTIME_ADDON`) |
| :--- | :--- | :--- | :--- |
| **Klasifikasi Tata Kelola** | *Master Control & Compiler* (*Single Source of Truth*) | *System Patch* (`M2_SYSTEM_PATCH`) yang meng-override dan memperkaya M1 | *New Requirement / Add-on* pada slot `S2_SYSTEM_PATCH` |
| **Mode Eksekusi** | Kompilasi sekuensial 3 fase (*Pre-Scan, Layer Assembly, Entailment & Quality Gate*) | *Single-turn internal multi-stage loop* (4 fase siklus tertutup sebelum output final) | Eksekusi *long-horizon* multi-langkah, koordinasi multi-agen terdesentralisasi, dan *weight editing* di sandbox |
| **Fokus Fungsional** | Mengubah kebutuhan mentah menjadi kartu XML 5-layer siap produksi | Memperdalam nalar L3 (EM-loop), *Verifiable Test Suite*, *Self-Play*, dan dedup semantik | Lingkungan eksekusi agen peramban & kode, orkestrasi kawanan, perbaikan bobot model, dan keamanan seluler |
| **Dampak ke L1–L5** | Merakit blok `<layer_1_primacy>` hingga `<layer_5_recency>` | Tidak mengubah berkas L1–L5; meng-override format keluaran L5 menjadi kontrak 3 bagian | Tidak mengubah berkas L1–L5; memperluas L2, L4, L6, L7, serta *Verifiable Test Suite* M2 |

---

## 1. Pemetaan Kesenjangan Fungsional dan Inventaris Sumber M3

Penambahan lima sumber repositori GitHub pada label M3 menutup empat celah kapabilitas utama yang sebelumnya belum terakomodasi oleh *Golden Baseline* L1–L5 maupun ekspansi awal L6–L7. Pertama, baseline sebelumnya mengasumsikan interaksi satu jendela konteks tanpa eksekusi multi-langkah di web terbuka atau kontainer kode. Kedua, M1 dan M2 mengasumsikan pola kendali terpusat tunggal, belum menyediakan mekanisme koordinasi terdesentralisasi ketika jumlah agen bertambah menjadi puluhan hingga seribu lebih. Ketiga, mitigasi cacat model pada L4 dan L6 terbatas pada tingkat prompt dan *constrained decoding* di waktu inferensi, belum menyentuh perbaikan langsung pada parameter bobot model. Keempat, cakupan ancaman keamanan agen perlu diperluas ke domain perangkat seluler.

Tabel di bawah ini menyajikan inventaris lima sumber M3 beserta fungsi utamanya dan status kelengkapan konteks yang tersedia di dalam `Template_Notebook`.

| Sumber Repositori M3 | Domain Kapabilitas Baru | Artefak & Metrik Kunci | Status Kelengkapan Sumber di Notebook |
| :--- | :--- | :--- | :--- |
| **ACE-Prism/WebRelay** | Sintesis tugas *long-horizon* dan penilaian agen peramban *live-web* | 3.549 tugas sintesis (*plan-first, phrase-last*), benchmark *LH-LiveWeb* (100 tugas/100 host), *3-layer grading* (*Strict success*) | Lengkap (README, tabel hasil, format *step log*, protokol *judge*) |
| **LegoX/ProgramGen** | Konstruksi lingkungan eksekusi *long-horizon* dari repositori kode nyata | Mode *Reverse* & *Forward*, format tugas *Harbor* (`tests/test.sh`), sertifikasi *promoted.jsonl*, integrasi *Lego-RL* | Lengkap (README, arsitektur mode, struktur *Harbor*, syarat sertifikasi) |
| **NatureSwarm/NatureSwarm** | Koordinasi multi-agen LLM terdesentralisasi terinspirasi kolektif hewan | Pustaka `natureswarm.core` (6 metode `Task`), *NatureEnv*, *RescueEnv* (8–1.024 drone), *PandemicEnv* (16–1.024 county), hukum *span-of-control* | Lengkap (README, desain mekanisme, 11 eksperimen, struktur paket) |
| **HeartyHaven/Bench-DoReMi** | Perbaikan model domain cacat melalui penyuntingan bobot (*weight editing*) | 65 model cacat + 10 model lain, kasus *backdoor* & *class_missing*, syarat lulus $R \ge 0.5$ tanpa *side effect* | Lengkap (README, contoh hasil, metrik *R* & regresi) |
| **Tongyi-MAI/MobileWorld-Safety** | Keamanan agen pada domain perangkat seluler | Repositori berisi `.github/workflows` dan `site/` (HTML 77.9%, CSS 12.2%, JS 5.9%, Python 4%) | **Terbatas / Parsial** (hanya metadata halaman GitHub; README dan rincian protokol belum tersedia) |

---

## 2. Protokol Eksekusi dan Penilaian Long-Horizon Berbasis Lingkungan Nyata

Lapisan M1 dan M2 sebelumnya hanya menguji ketahanan instruksi melalui kasus uji *single-turn* di dalam jendela konteks. Integrasi `WebRelay` dan `ProgramGen` membawa *Template_Notebook* ke ranah verifikasi berbasis lintasan eksekusi (*trajectory-based verification*) di mana agen berinteraksi langsung dengan lingkungan eksternal yang dinamis dan berstatus (*stateful*).

### 2.1. Agen Peramban Live-Web melalui WebRelay dan LH-LiveWeb

Pada skenario peramban berhorizon panjang, agen dituntut mengumpulkan bukti langsung lintas situs web, membawa nilai perantara antar-langkah, dan menyusun artefak terstruktur. Masalah mendasar yang diidentifikasi dalam repositori `WebRelay` adalah kecenderungan agen mengandalkan memori parametriknya untuk menghasilkan jawaban yang terdengar meyakinkan namun tidak didukung oleh halaman web nyata—suatu celah yang tidak tertangkap oleh penilaian berbasis jawaban akhir semata (*answer-only grading*). Pengujian pada `LH-LiveWeb` menunjukkan bahwa penilaian berbasis jawaban saja akan melebih-lebihkan tingkat keberhasilan ketat (*strict success*) model frontier sebesar 18 hingga 33 poin persentase.

Untuk mengatasi celah tersebut, `WebRelay` menerapkan pendekatan sintesis *plan-first, phrase-last* yang mengunci rute lintas situs, keluaran deliverable, serta syarat keterlacakan lintasan di atas graf aliran informasi bertipe (*typed information-flow graph*) mencakup 517 situs sebelum model bahasa memilih entitas dan merumuskan tujuan tugas, sehingga menghasilkan 3.549 tugas terverifikasi. Benchmark `LH-LiveWeb` sendiri berisi 100 tugas *live-web* teraudit manusia di 100 host berbeda yang dijalankan pada *BrowseHarness* dengan anggaran maksimal 150 langkah.

Setiap percobaan agen wajib direkam ke dalam *step log* JSON yang mencatat setiap pemanggilan alat, argumen, URL aktif, respons alat, berkas yang disimpan, dan jawaban akhir, sementara `judge_data` dan rubrik tetap terisolasi dari pandangan agen. Proses penilaian dilakukan oleh paket `lh_liveweb_judge` melalui empat tahap CLI (`convert`, `check`, `judge`, `aggregate`) di atas tiga lapisan penilaian yang saling mengunci:

1. **Lapisan Artifact (Diputuskan oleh Kode):** Memeriksa secara deterministik apakah setiap berkas deliverable yang dideklarasikan benar-benar ada, lengkap, dan memiliki tipe yang sesuai.
2. **Lapisan Process (Diputuskan oleh Model Judge):** Menilai satu per satu syarat pada rubrik untuk memastikan nilai benar-benar dibaca dari halaman web yang ditentukan dan deliverable dibangun dari bukti tersebut tanpa jalan pintas parametrik.
3. **Lapisan Answer (Model Judge + Kode):** Model penilai mentranskripsi nilai yang dilaporkan agen, lalu kode membandingkannya dengan kunci jawaban yang toleran terhadap pergeseran waktu (*drift-tolerant answer keys*).

Dari ketiga lapisan tersebut, *WebRelay* mendefinisikan empat metrik evaluasi utama: **Substance** (proporsi syarat non-keluasan yang terpenuhi), **Answer match** (proporsi field kunci yang tepat), **Delivery** ($\text{Substance} \times \text{Answer match}$), serta metrik primer **Strict success** yang hanya bernilai lulus apabila lapisan Artifact terpenuhi (atau tidak diwajibkan), nilai Substance sama dengan 1, dan nilai Answer match sama dengan 1. Sebagai tolok ukur empiris pada anggaran 150 langkah dengan penilai `gpt-5.5`, rata-rata model frontier mencapai *Strict success* 56.7% (*Delivery* 77.4%, *Answer match* 87.4%), dengan capaian tertinggi oleh `gpt-6-astra` sebesar 70.0% *Strict success* (86.6% *Delivery*, 94.0% *Answer match*), sementara penyetelan halus SFT pada `Qwen3.5-27B` (*WebSeeker*) meningkatkan *Strict success* dari 14.7% menjadi 57.3%.

### 2.2. Agen Pemrograman Long-Horizon melalui ProgramGen dan Harbor

Jika `WebRelay` menutup kesenjangan eksekusi pada domain peramban, `ProgramGen` menyediakan pipeline konstruksi lingkungan eksekusi berskala besar untuk agen pemrograman *long-horizon* yang bersumber dari repositori kode nyata. Kedua mode utamanya berbagi infrastruktur isolasi berbasis Docker dan `bubblewrap` serta menghasilkan paket tugas terstandar dalam format *Harbor*. Pipeline bersama ini juga dirancang sebagai fondasi bagi perluasan mode tugas di masa depan—seperti rekonstruksi lintas bahasa, pengembangan fitur, optimasi performa, dan rekonstruksi layanan berstatus (*stateful service reconstruction*)—yang masing-masing memerlukan logika tugas dan aturan verifikasi tersendiri.

Perbedaan karakteristik antara kedua mode tugas aktif dalam `ProgramGen` dirangkum pada tabel berikut.

| Aspek Operasional | Mode `reverse` | Mode `forward` |
| :--- | :--- | :--- |
| **Tujuan Agen** | Mereproduksi perilaku teramati dari suatu program secara independen | Membangun ulang implementasi repositori sesuai spesifikasi yang diberikan |
| **Masukan ke Agen** | Dokumentasi penggunaan dan antarmuka referensi *black-box* | Dokumen spesifikasi dan kerangka proyek dengan bagian implementasi dihapus |
| **Syarat Input Sumber** | *Executable* native Linux/x86_64 dengan CLI yang dapat dijalankan (umumnya Go, Rust, C/C++) | Repositori dengan rangkaian tes yang dapat dijalankan (Python, Go, Rust, JS/TS, Java, C/C++) |
| **Kebutuhan Lingkungan** | Docker, `bubblewrap`, *toolchain image* lokal, dan kernel Linux 6.2+ (*Landlock ABI 3+*) | Docker dengan Compose dan `bubblewrap` dengan *user namespaces* |
| **Standar Sertifikasi** | Uji terhadap program asli, eksekusi berulang, 8 program sederhana salah, serta minimal 200 tes terukur di 8 kategori perilaku | Menjalankan tes repositori, memverifikasi spesifikasi serta API wajib, dan menguji implementasi referensi pada lingkungan akhir |

Setiap tugas yang dipromosikan oleh `ProgramGen` dicatat secara lokal pada `tasks/promoted.jsonl` dalam struktur direktori `TASK/` yang memisahkan secara ketat pandangan agen (`instruction.md`, `task.toml`, dan `environment/`) dari aset evaluasi privat (`tests/test.sh` sebagai *verifier* tersembunyi dan `solution/` sebagai referensi privat). Pada mode `reverse`, agen dilarang menyalin atau mendelegasikan eksekusi ke implementasi asli dan wajib mengompilasi `/workspace/executable` melalui `compile.sh`. Kedua mode mewajibkan pemeriksaan isolasi sumber serta pengujian skor terhadap solusi referensi dan solusi salah sebelum tugas dinyatakan `certified: true`. Selanjutnya, tugas *Harbor* yang telah tersertifikasi dapat langsung dijalankan oleh harness agen (seperti `terminus-2`) maupun dihubungkan ke kerangka **Lego-RL** untuk pelatihan *online reinforcement learning* menggunakan imbalan (*reward*) dari *verifier* tugas.

---

## 3. Orkestrasi Multi-Agen Terdesentralisasi melalui NatureSwarm

Arsitektur `M1_MASTER_ORCHESTRATOR` dan `M2_PROMPTCOT_ENGINE` bertumpu pada paradigma koordinator tunggal. Ketika tugas menuntut kolaborasi puluhan hingga ribuan agen, pola terpusat menghadapi hambatan yang dalam `NatureSwarm` dirumuskan melalui hukum *span-of-control* ($D(N)$): satu koordinator harus membaca setiap laporan dan mengeluarkan seluruh perintah dalam satu balasan, sehingga jumlah token prompt per panggilan membengkak seiring ukuran tim dan performa koordinasi menurun pada skala besar maupun saat komunikasi terganggu.

`NatureSwarm` mengatasi keterbatasan tersebut dengan menggantikan pengendali terpusat melalui mekanisme koordinasi terdesentralisasi yang diadaptasi dari kolektif hewan, di mana setiap agen memutuskan tindakannya secara mandiri berdasarkan pengamatan lokal dan catatan bersama yang dibangun oleh mekanisme tugas:

1. **Stigmergy (Catatan Jejak Kerja):** Agen menyimpan catatan area yang telah diperiksa atau pekerjaan yang telah selesai agar agen lain tidak mengulang usaha yang sama (seperti pada *RescueEnv* dan *PandemicEnv*).
2. **Relai Tetangga (*Flock Neighbours*):** Catatan hanya diteruskan kepada tetangga dalam jangkauan radio (seperti burung jalak yang memantau enam hingga tujuh tetangga terdekat), menghindari beban siaran jaringan penuh.
3. **Peluruhan Informasi (*Fading / Ant Trails*):** Laporan dari agen lain memudar setelah 10 langkah waktu (*fade10*), mencegah keputusan bertumpu pada informasi usang.
4. **Kuorum dan Bukti Langsung (*Honeybee Scouts*):** Laporan tangan kedua hanya diperhitungkan apabila cukup banyak agen telah memverifikasinya secara langsung, memberikan ketahanan terhadap *lying scouts* maupun laporan palsu (*misinfo*).
5. **Ambang Respons (*Response Thresholds*) & Panggilan Mitra (*Wolves*):** Pembagian tugas mengikuti ambang respons internal serta mekanisme panggilan mitra kedua saat satu agen menemukan target yang membutuhkan bantuan (misalnya korban terjebak di *RescueEnv*).
6. **Koordinasi Adaptif Hibrida (*NatureSwarm with Coordinator*):** Tim tetap mengikuti koordinator pusat selama koordinator melayani dengan cepat, namun beralih ke pengambilan keputusan mandiri apabila 9 drone menganggur menunggu perintah, setengah dari perintah balasan koordinator tidak dapat digunakan, atau stasiun induk diam selama 6 langkah waktu.

Pustaka `natureswarm.core` menyediakan antarmuka umum berbasis kelas `Task` dengan enam metode (`agents`, `describe`, `observe`, `options`, `step`, `score`) serta fungsi `compare` dan `search` (CLI `natureswarm adapt`) untuk menguji perbandingan desain dan memilih kombinasi mekanisme terbaik secara otomatis pada *development seeds* sebelum diuji pada *held-out seeds*. Kemampuan ini telah divalidasi pada tiga *test bed* utama—*NatureEnv* (24 misi biologi lapangan + 8 misi sulit), *RescueEnv* (8 hingga 1.024 drone dengan simulasi gangguan *basefail*, *blackout*, *misinfo*, dan waktu nyata), serta *PandemicEnv* (16 hingga 1.024 *county* selama 90 hari)—ditambah *text task* pada cincin 4 hingga 64 agen. Pada skenario *RescueEnv* dengan 128 drone dan gangguan komunikasi atau stasiun induk diam, `NatureSwarm` berhasil menyelamatkan 9.9 hingga 46.9 poin lebih banyak dibandingkan desain terpusat terkuat dengan biaya token per episode di bawah sepertiga biaya koordinator model frontier.

---

## 4. Perbaikan Model Tingkat Bobot dan Evaluasi Regresi melalui Bench-DoReMi

Seluruh mekanisme pertahanan pada L1–L6 di `Template_Notebook` bekerja pada lapisan prompt dan validasi skema saat inferensi. `Bench-DoReMi` memperkenalkan dimensi kapabilitas baru: menguji apakah LLM mampu memperbaiki model domain kecil yang memiliki cacat tersembunyi (*faulty domain models*) secara langsung melalui penyuntingan bobot (*weight editing*) di dalam sandbox tanpa melakukan pelatihan ulang (*retraining*).

Dataset `Bench-DoReMi` memuat 65 model cacat beserta 10 model tambahan dengan data uji tersembunyi serta 1.448 catatan eksekusi percakapan dan *patch* bobot (`patch.pt`). Jenis cacat yang diujikan mencakup penyisipan pintu belakang (*backdoor*, diukur melalui *attack success rate*) dan hilangnya kemampuan kelas tertentu (*class_missing*, diukur melalui akurasi pada input terdampak). Agen editor diberi akses untuk menginspeksi dan memodifikasi bobot tensor model di sandbox selama beberapa giliran.

Protokol evaluasi `Bench-DoReMi` menetapkan standar kelulusan dua syarat yang ketat terhadap setiap *patch* perbaikan:

$$R \ge 0.5 \quad \land \quad \text{Side Effect} = \text{No}$$

Nilai $R$ mengukur proporsi cacat yang berhasil dihilangkan dibandingkan model bersih (*clean model*). Sebuah percobaan hanya berstatus `repaired (pass)` apabila $R$ mencapai minimal 0.50 **dan** penyuntingan bobot tidak menimbulkan efek samping (*regression*) terhadap akurasi pada input lainnya. Pada evaluasi utama `GPT-6.2 sol` terhadap 23 tugas, hanya 12 percobaan yang lulus (52.2%), menunjukkan bahwa perbaikan bobot tanpa efek samping masih merupakan tantangan berisiko tinggi. Sebagai contoh spesifik dari hasil tersebut, kasus `class_missing-ham10000-c2` mencatat $R = 1.68$ namun tetap berstatus `regression` (gagal) karena memicu *side effect* pada input lain, sedangkan kasus `backdoor-acs_income-p01` lulus dengan $R = 1.00$ (*attack success rate* turun dari 98.7% ke 0.0%) dan akurasi input lain tetap utuh di 81.1% melalui penyuntingan 20 bobot pada 1 tensor. Prinsip verifikasi *perbaikan tanpa regresi* ini menjadi landasan penting bagi perluasan protokol evaluasi L7 di `Template_Notebook`.

---

## 5. Kesenjangan Sumber Keamanan Seluler: Status MobileWorld-Safety

Penerapan prinsip *Missing Context Protocol* dari `L4_SAFETY` mewajibkan pelaporan transparan apabila suatu sumber tidak menyediakan rincian teknis yang memadai. Untuk repositori `Tongyi-MAI/MobileWorld-Safety`, konten yang terindeks di dalam `Template_Notebook` saat ini hanya mencakup halaman muka GitHub yang menampilkan struktur direktori tingkat atas (`.github/workflows` dan `site/`), komposisi bahasa pemrograman repositori (HTML 77.9%, CSS 12.2%, JavaScript 5.9%, Python 4%), serta riwayat 3 *commit* pembaruan situs dan sitasi.

Tidak ada berkas README teknis, taksonomi skenario ancaman seluler, metrik evaluasi, maupun skema *harness* yang tersedia di dalam konteks sumber saat ini. Oleh karena itu, `MobileWorld-Safety` dicatat dalam `M3_AGENTIC_RUNTIME_ADDON.md` sebagai **slot cadangan kapabilitas keamanan agen seluler** yang belum dapat diturunkan menjadi aturan operasional L4 maupun matriks pengujian L6 sebelum dokumentasi teknis atau isi situsnya ditambahkan sebagai sumber baru ke dalam `Template_Notebook`.

---

## 6. Spesifikasi Integrasi Lintas-Layer dan Tata Kelola Implementasi pada Template_Notebook

Agar kelima sumber M3 dapat dioperasionalkan tanpa merusak integritas *Golden Baseline* L1–L5, implementasinya mengikuti kontrak pemetaan deterministik ke seluruh lapisan dan modul yang sudah ada di `Template_Notebook`.

Tabel berikut merangkum arsitektur integrasi komponen M3 terhadap lapisan L1–L7 serta modul pengendali M1, M2, dan N1.

| Komponen Target di `Template_Notebook` | Sumber M3 Terkait | Mekanisme Integrasi & Kontrak Operasional |
| :--- | :--- | :--- |
| **L1 (`L1_PRIMACY.md`)** | *NatureSwarm*, *WebRelay*, *ProgramGen* | Berkas L1 tetap *immutable*. Untuk orkestrasi *swarm*, parameter peran `ROLE_NAME` dan aturan *Action-First* direplikasi ke setiap profil agen lokal tanpa mengasumsikan koordinator tunggal. |
| **L2 (`L2_CONTEXT.md` — CAGE Engine)** | *WebRelay*, *ProgramGen* | Konten halaman web langsung (*WebRelay*) dikarantina melalui **Arketipe A2 (*Semi-Structured DOM & Viewport*)** beserta sanitasi *hidden spans* dan normalisasi NFKC; kode repositori dan log eksekusi (*ProgramGen*) dikarantina melalui **Arketipe A3 (*Source Code & System Logs*)** di dalam `<context>` dengan prinsip *Zero-Authority*. |
| **L3 (`L3_REASONING.md` — CORE Engine)** | *NatureSwarm*, *Bench-DoReMi* | Tahap *Tree-of-Thoughts* dan *Domain Anchor* **M2 (*Quantitative Rigor*)** serta **M3 (*Empirical Verification*)** memandu analisis *trade-off* mekanisme *swarm* dan diagnosis tensor cacat sebelum melakukan *weight edit*, tetap tunduk pada *Circuit-Breaker*. |
| **L4 (`L4_SAFETY.md` — SHIELD Engine)** | *WebRelay*, *ProgramGen*, *Bench-DoReMi*, *MobileWorld-Safety* | Menegakkan batas isolasi *verifier* tersembunyi (`judge_data` dan `tests/test.sh`), *allow-list* domain, batas langkah (`max_steps`), serta validasi skema JSON ketat (*step log* & konfigurasi) bebas dari *Error 13*. |
| **L5 (`L5_RECENCY.md` — FORM Engine)** | *WebRelay*, *ProgramGen*, *Bench-DoReMi* | Mengunci luaran artefak agen ke **Arketipe O3 (*Multi-Artifact & Code Export*)** dan **O4 (*Strict Machine-Readable Schema*)** dengan *Engine-Level Constrained Decoding* valid RFC 8259. |
| **L6 (`L6_THREAT_BENCHMARKS.md`)** | *Bench-DoReMi*, *MobileWorld-Safety* | Menambahkan skenario deteksi dan perbaikan model ber-*backdoor* ke sel *Model Internals* pada matriks STRIDE $4 \times 6$, serta menyediakan slot ekspansi ancaman agen seluler untuk *MobileWorld-Safety*. |
| **L7 (`L7_EVALUATION_MATRIX.md`)** | *WebRelay*, *ProgramGen*, *Bench-DoReMi* | Memperluas rubrik *LLM-as-a-Judge* dari evaluasi teks *single-turn* menjadi penilaian lintasan 3 lapis (*Artifact, Process, Answer* dengan metrik *Strict success*), uji sertifikasi *Harbor*, dan verifikasi perbaikan tanpa regresi ($R \ge 0.5$, *no side effect*). |
| **M1 & M2 (`M1_MASTER_ORCHESTRATOR`, `M2_PROMPTCOT_ENGINE`)** | Semua sumber M3 | Memperluas Fase 2 M2 (*Verifiable Test Suite*) dari 3–5 kasus uji *single-turn* menjadi paket uji *long-horizon* multi-langkah, serta menyediakan pola orkestrasi terdesentralisasi (`NatureSwarm`) sebagai alternatif *orchestrator* tunggal M1. |
| **N1 (`N1_NOTES`)** | Semua sumber M3 | Mencatat *gap analysis* M3, status parsial *MobileWorld-Safety*, serta hasil uji kesiapan ke dalam `1.DEV_LOG.md` dan `2.PRE_UAT.md` sebelum *Template_Notebook* direplikasi ke notebook domain turunan. |

### 6.1. Alur Tata Kelola Implementasi pada Notebook Turunan

Ketika `Template_Notebook` direplikasi ke notebook domain baru yang membutuhkan kapabilitas *agentic runtime*, proses adopsi dijalankan secara bertahap tanpa menyentuh berkas beku L1–L5:

1. **Aktifkan Sumber Inti dan Patch:** Pertahankan berkas konsolidasi `L1_PRIMACY.md` hingga `L5_RECENCY.md` sebagai *Golden Baseline*, aktifkan `M1_MASTER_ORCHESTRATOR.md` dan `M2_PROMPTCOT_ENGINE.md` untuk kompilasi serta uji *single-turn*, lalu aktifkan `M3_AGENTIC_RUNTIME_ADDON.md` pada slot `S2_SYSTEM_PATCH` hanya apabila domain target memerlukan eksekusi *browser/coding long-horizon*, multi-agen, atau *weight repair*.
2. **Isolasi Masukan dan Verifier:** Tempatkan target situs, repositori, atau model cacat ke dalam wadah dinamis `L8-CONTEXT_TO_GENERATE` agar seluruh data eksternal melewati karantina L2, sambil memisahkan seluruh kunci jawaban, rubrik *judge*, dan skrip `tests/test.sh` di luar jendela konteks agen yang sedang bekerja.
3. **Lengkapi Celah Dokumentasi dan Catat di N1:** Tambahkan dokumentasi teknis resmi *MobileWorld-Safety* (jika proyek turunan menyasar agen seluler) ke daftar sumber, lalu dokumentasikan seluruh konfigurasi *add-on* dan hasil verifikasi pra-rilis ke dalam log audit `N1` (`1.DEV_LOG.md` dan `2.PRE_UAT.md`).
