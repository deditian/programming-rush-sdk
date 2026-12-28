# GO4 Ecosystem SDK — 6 Produk + `app` + `bindings` (`helloworld`)

Menjadikan repositori sebagai **pustaka function-base murni tanpa file web/preview** yang hanya mempertahankan **enam produk GO4 Ecosystem sejajar di root**, ditambah **`app`** (pemanggil) dan **`bindings`** (penghubung lintas platform), dengan fungsi aktif awal `helloworld(print): string` di `go4-architecture`.

## User Review & Critical Decisions

> [!WARNING]
> **Tanpa Web Preview**: Seluruh file web (`index.html`, aset publik, antarmuka React, dan konfigurasi bundler web) tetap dihapus sesuai keputusan sebelumnya. Verifikasi dilakukan langsung melalui kompilasi native dan pengujian binding.

> [!IMPORTANT]
> **Penyederhanaan Struktur**: Sesuai revisi terbaru, folder lain di luar enam produk ekosistem, `app`, `bindings`, dan skrip build/CI tidak dibuat maupun dipertahankan agar repositori tetap ringkas dan fokus.

- **Keputusan Terkonfirmasi — Hapus Semua File Web**: Tidak ada HTML, UI, maupun preview web.
- **Keputusan Terkonfirmasi — 6 Produk + `app` + `bindings` Saja**: Keenam produk (`go4-architecture`, `go4-edge`, `go4-os`, `go4-agents`, `go4-ai-plus`, `go4-cloud`) sejajar di root bersama `app` dan `bindings`.
- **Keputusan Terkonfirmasi — `go4-architecture` Aktif dengan `helloworld`**: Fondasi C99 ABI dan Rust core diletakkan langsung di dalam `go4-architecture`, hanya menjalankan fungsi `helloworld(print): string`.

## 1. Overview & Core Concept

- **What It Does**: Menyediakan kerangka SDK native lintas platform yang sangat bersih: enam modul produk ekosistem di level terluar, satu lapisan pemanggil (`app`), dan satu lapisan binding semua platform (`bindings`) yang sementara ini memanggil fungsi tunggal `helloworld(print): string` dari `go4-architecture`.
- **Target Audience / Persona**: Pengembang sistem dan aplikasi lintas platform yang ingin memastikan alur arsitektur dari `go4-architecture` ke `app` dan seluruh platform berjalan rapi sebelum mengisi lima produk lainnya.
- **Key Value**: Nol folder berlebih, nol ketergantungan web, dan satu kontrak fungsi murni yang siap dikompilasi ke Android, iOS, Windows, Linux/GO4 OS, serta berbagai bahasa melalui FFI.

## 2. Experience & Output Delivery

Tanpa preview web, hasil utama yang Anda terima adalah:

- **Struktur Final yang Ramping**: Hanya enam produk ekosistem di root ditambah `app`, `bindings`, serta skrip build lokal dan CI/CD.
- **Satu Fungsi Konsisten**: `helloworld(print): string` mengembalikan teks input apa adanya di C99, Rust, pemanggil `app`, dan seluruh binding platform.
- **Verifikasi Build Langsung**: Kompilasi lokal menguji pustaka Linux x86_64 beserta uji asap C99, C++17, dan Python ctypes; skrip GitHub Actions menyiapkan artefak Android `.so`, iOS `.xcframework`, Windows `.dll`, dan GO4 OS ARM64.

## 3. Key Product Decisions & Trade-Offs

- **Menempatkan C99 ABI & Rust Core di Dalam `go4-architecture`**:
  - *Chosen Approach*: Karena folder terpisah di luar enam produk + `app` + `bindings` dihapus, fondasi C99 ABI dan core Rust disatukan langsung di dalam `go4-architecture`.
  - *Why*: Menjaga batas struktur tetap ketat sesuai permintaan pengguna sambil tetap memiliki pustaka `.so`/`.dll`/`.xcframework` yang bisa langsung dikompilasi.
  - *Alternatives Considered*: Mempertahankan folder `core` dan `abi` terpisah di root; dibatalkan sesuai revisi terbaru.
- **Penghapusan Total File Web & Folder Tambahan**:
  - *Chosen Approach*: Menghapus file web/preview dan semua folder di luar 6 produk, `app`, `bindings`, serta konfigurasi build/CI.
  - *Why*: Meminimalkan kompleksitas agar fokus sepenuhnya pada validasi fondasi `go4-architecture`.
- **Fungsi Tunggal `helloworld` Tanpa Logika Ekstra**:
  - *Chosen Approach*: Hanya fungsi murni `helloworld(print): string` yang diekspos; lima produk lainnya (`go4-edge`, `go4-os`, `go4-agents`, `go4-ai-plus`, `go4-cloud`) disiapkan sebagai placeholder siap isi.
  - *Why*: Mempercepat validasi toolchain lintas platform sebelum logika produk ditambahkan satu per satu.

## 4. Technical Architecture & Data Strategy

```text
┌──────────────────────────────────────────────────────────┐
│               GO4 Ecosystem Monorepo (Root)              │
├──────────────────────────────────────────────────────────┤
│  go4-architecture  [AKTIF]                               │
│    └─ C99 ABI + Rust Core + TS: helloworld(print)        │
│  go4-edge          [Placeholder siap isi]                │
│  go4-os            [Placeholder siap isi]                │
│  go4-agents        [Placeholder siap isi]                │
│  go4-ai-plus       [Placeholder siap isi]                │
│  go4-cloud         [Placeholder opsional]                │
└────────────────────────────┬─────────────────────────────┘
                             │
              ┌──────────────┴──────────────┐
              ▼                             ▼
      ┌───────────────┐            ┌─────────────────┐
      │      app      │            │    bindings     │
      │ (TS & C99     │            │ Swift · Kotlin  │
      │  pemanggil)   │            │ C# · Dart · TS  │
      └───────────────┘            │ C++ · Python    │
                                   └────────┬────────┘
                                            │
                                            ▼
                   ┌──────────────────────────────────┐
                   │  Build Lokal & GitHub Actions    │
                   │  Linux .so · ARM64 · Android .so │
                   │  iOS .xcframework · Windows .dll │
                   └──────────────────────────────────┘
```

- **Data Model & State**: Tanpa database, jaringan, autentikasi, atau state persisten; hanya fungsi murni `helloworld(print): string`.
- **Kompilasi & Batas Container**: Build lokal dan uji asap diverifikasi untuk Linux x86_64 (`.so`), C99, C++17, dan Python ctypes. Target Android, iOS, Windows, dan GO4 OS ARM64 dieksekusi melalui workflow GitHub Actions karena toolchain lintas-OS tidak terpasang di container ini.
