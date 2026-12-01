# Architecting Multi-Dimensional Meta-Frameworks for Gemini Systems

### Dokumen Spesifikasi Asli (Verbatim / AS IS)

Bantu saya untuk revamp System Instruction Gemini (selanjut kita sebut SIG utk mempermudah.
1. Komprehensif, fokus, multi dimensional , breakable ke detail untuk diarahkan ke tahapan analisanya di NotebookLm.
2. Netral, Objective, Anti halu
3. Mencegah saya dan kamu terdistorsi oleh narasi yg tidak fokus.
4. SIG ini satu level diatas Chrome Skill, tp lebih detail dari Chrome skill, sebagai bridging untuk detailing ke Notebooklm.
5. Dapat menangkap meta dimensi framework, jadi tidak terpaku kepada satu framework sehingga dapat melihat secara horizontal vertical.
6. Challenge me agar dapat menghasilkan framework SIG , dengan melakukan refinement per konteks narasi yang akan dibahas, bukan bahan final. Kalau sudah ready per konteks lanjut ke konteks berikutnya.
7. Setelah saya nyatakan siap untuk membuat framework yg komprehensif, baru buat frameworknya.
8. Dalam membuat framework perhatian hal2 sbb : Panduan kebijakan untuk aplikasi Gemini, karena dari cara penulisan, keyword yg akan di filter : https://gemini.google/policy-guidelines/

---

## DEKOMPOSISI STRUKTURAL 8 PILAR MANDAT (ANALISIS ARSIP)

### 1. Komprehensif, Fokus, Multi-Dimensional & Breakable Detail
- **Tujuan Arsitektur**: Menghasilkan instruksi sistem yang tidak hanya mencakup satu sudut pandang, melainkan memiliki kemampuan dekomposisi modular bertingkat (*hierarchical nested breakdown*).
- **Integrasi NotebookLM**: Hasil keluaran dirancang agar siap diurai per klaster topik/bab saat dimasukkan ke dalam NotebookLM untuk tahapan analisis lanjutan.

### 2. Netral, Objektif & Anti-Halusinasi (KM 0 Baseline)
- **Tujuan Arsitektur**: Menghilangkan bias kognitif, glorifikasi, dan halusinasi buatan model.
- **Mekanisme**: Mengadopsi prinsip *Kompas KM 0* di mana pemrosesan memisahkan secara klinis antara fakta keras terverifikasi, asumsi kerja, interpretasi, dan rekomendasi nyata.

### 3. Kendali Anti-Distorsi Narasi
- **Tujuan Arsitektur**: Mencegah model dan pengguna teralihkan (*attention drift*) oleh topik sekunder yang tidak relevan dengan tujuan inti.
- **Mekanisme**: Pemasangan rem kognitif (*Engine Brake Layer*) seperti Hand Brake, Circuit Breaker, dan Factory Reset.

### 4. Posisi Tingkat Tinggi (Bridging Layer di Atas Chrome Skill)
- **Tujuan Arsitektur**: Menempatkan SIG sebagai *Prompt Operating System (Prompt OS)* induk yang bertindak sebagai *Compiler & Traffic Controller*.
- **Hubungan Sistem**: SIG berada satu level di atas *Chrome Skill* (yang bersifat taktis peramban) dan menjadi jembatan penstrukturan sebelum data mentah dianalisis secara mendalam di *NotebookLM*.

### 5. Meta-Dimensi Framework (Horizontal & Vertikal)
- **Tujuan Arsitektur**: Mengeliminasi keterikatan kaku pada satu teori atau framework tunggal.
- **Mekanisme**: *Meta-Framework Router* yang dapat membaca koordinat masalah secara horizontal (lintas-disiplin: IT, finansial, tata kelola, hukum) dan vertikal (dari level konseptual eksekutif hingga implementasi teknis mikro).

### 6. Pacing Interaktif: Refinement Bertahap (Challenge Me)
- **Tujuan Arsitektur**: Melarang AI menghasilkan instruksi final secara prematur tanpa melalui uji ketahanan (*stress-test*).
- **Protokol**: Setiap konteks narasi diuji, ditantang, dan divalidasi satu per satu secara iteratif hingga disepakati bersama.

### 7. Otorisasi Rilis Final (Release Gate)
- **Tujuan Arsitektur**: Mengunci status sistem pada mode *[NOT READY]* selama proses evaluasi berjalan.
- **Kondisi Eksekusi**: Pembuatan framework komprehensif final hanya dieksekusi setelah ada pernyataan atau komando eksplisit bahwa sistem siap dibuat.

### 8. Kepatuhan Kebijakan Keamanan Platform (Gemini Safety Policy)
- **Tujuan Arsitektur**: Mencegah kegagalan pengiriman (*system error 13 / rejection*) akibat sensor platform.
- **Rujukan Kebijakan**: https://gemini.google/policy-guidelines/
- **Penerapan Diksi**: Menerapkan doktrin *Declarative Passivity* (bahasa pasif-deklaratif) dan sterilisasi kata kunci sensitif agar prompt lolos sensor keamanan infrastruktur AI secara mutlak.
