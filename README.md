# 🚀 Tutorial SoC Nios V DE10 Standard

[![Platform](https://img.shields.io/badge/Board-Terasic%20DE10--Standard-blue?style=flat-square)](#)
[![FPGA](https://img.shields.io/badge/FPGA-Intel%20Cyclone%20V-0071C5?style=flat-square)](#)
[![Processor](https://img.shields.io/badge/Soft--Core-Nios%20V%2Fm%20(RISC--V)-orange?style=flat-square)](#)
[![Software](https://img.shields.io/badge/Quartus%20Prime%20Lite-v25.1-success?style=flat-square)](#)

Implementasi desain **System-on-Chip (SoC)** berbasis prosesor *soft-core* RISC-V **Nios V/m** pada board **Terasic DE10-Standard (Intel Cyclone V)**. Proyek ini mendemonstrasikan integrasi antara perangkat lunak bahasa C dan *Custom IP* berbasis Verilog melalui antarmuka **Avalon Memory-Mapped (Avalon-MM)** untuk mengendalikan 10-bit LED pada board secara bergantian.

---

## 📋 Informasi Akademik & Tim Penyusun

* **Mata Kuliah:** SOC & FPGA
* **Institusi:** Teknik Elektro — Telkom University
* **Anggota Kelompok:**
  1. **Eka Hernanda Fulca** (`101022330137`)
  2. **Muhammad Gazali** (`101022330164`)

---

## 🎥 Video Tutorial & Demonstrasi

Tonton panduan lengkap mulai dari perancangan sistem di Platform Designer, simulasi *waveform* di ModelSim, hingga pengujian langsung (*hardware demo*) pada board DE10-Standard melalui tautan berikut:

👉 **[Tonton Video Tutorial di YouTube](https://www.youtube.com/watch?v=01W5Q4dlk38)**

---

## 🧠 Arsitektur Sistem

Sistem dibangun di dalam **Platform Designer (Qsys)** menggunakan arsitektur bus Avalon dengan komponen utama sebagai berikut:

* **Nios V/m Processor:** Prosesor *soft-core* berbasis arsitektur RISC-V sebagai pengendali utama sistem.
* **On-Chip Memory (128 KB):** Berfungsi sebagai RAM penyimpanan instruksi dan data program yang diinisialisasi menggunakan berkas `.hex`.
* **JTAG UART:** Menyediakan kanal komunikasi *debugging* untuk menampilkan pesan keluaran dari program C (`stdout`) ke terminal komputer.
* **Custom IP LED Controller (Verilog):** Modul periferal kustom dengan register 10-bit yang menerima data tulis dari bus **Avalon-MM** dan meneruskannya ke antarmuka *conduit* eksternal (`led_out`).

---

## 🛠️ Spesifikasi Perangkat Lunak & Perangkat Keras

| Kategori | Spesifikasi |
| :--- | :--- |
| **Development Board** | Terasic DE10-Standard (Intel Cyclone V SoC) |
| **Synthesis & IDE** | Intel Quartus Prime Lite Edition v25.1 |
| **System Integration** | Platform Designer (Qsys) |
| **Software Toolchain** | Nios V Command Shell (`niosv-bsp`, `niosv-app`) & Ashling RiscFree IDE |
| **Simulation Tool** | ModelSim / Questa Intel FPGA |
| **Programming Interface** | USB-Blaster (`.sof` configuration) |

---

## ⚙️ Alur Pengerjaan Proyek

### 1. Konfigurasi Proyek & Platform Designer
1. Membuat proyek baru di **Quartus Prime Lite v25.1** dengan memilih perangkat FPGA **Cyclone V** sesuai spesifikasi board **DE10-Standard**.
2. Membuka **Platform Designer**, menambahkan komponen **Nios V/m**, **On-Chip Memory (128 KB)**, dan **JTAG UART**, lalu mengaktifkan sinyal *reset* dari modul *debug*.
3. Membuat **Custom IP** dari modul Verilog berregister 10-bit melalui **Component Editor**, memetakan sinyal `led_out` ke antarmuka **Conduit**, dan menghubungkan antarmuka **Avalon** ke *clock* serta *reset*.
4. Menghubungkan jalur instruksi (*instruction master*) ke On-Chip Memory, jalur data (*data master*) ke On-Chip Memory, JTAG UART, dan Custom IP.
5. Menjalankan **Assign Base Addresses**, mengarahkan *reset agent* prosesor ke On-Chip Memory, mengekspor *conduit* `led_out`, dan menjalankan **Generate HDL**.
6. Menambahkan berkas `.qip` ke proyek Quartus dan menetapkan modul sistem sebagai *Top-Level Entity*.

### 2. Pengembangan Perangkat Lunak C (RISC-V)
1. Membuka **Nios V Command Shell** dan membuat *Board Support Package* menggunakan `niosv-bsp` dari berkas `.sopcinfo`.
2. Membuat proyek aplikasi menggunakan `niosv-app` dan melakukan kompilasi (*Build All*) di **Ashling RiscFree IDE**.
3. Program `hello.c` mencetak pesan salam melalui JTAG UART lalu menulis pola heksadesimal **`0x155`** dan **`0x2AA`** secara bergantian ke alamat memori Custom IP menggunakan konstanta dari `system.h`.
4. Mengaktifkan inisialisasi memori pada On-Chip Memory dengan berkas `.hex` hasil kompilasi, lalu menjalankan ulang **Generate HDL**.

### 3. Simulasi RTL & Implementasi Board
1. **Simulasi ModelSim:** Membuat *testbench*, menjalankan skrip *setup*, memberikan sinyal *clock* **50 MHz**, dan memverifikasi pergantian sinyal `led_out` antara pola `0x155` dan `0x2AA` menggunakan jeda waktu simulasi `10 µs`.
2. **Penyesuaian Jeda Hardware:** Mengubah *delay* pada `hello.c` menjadi **`500.000 µs` (0,5 detik)** agar pergantian nyala LED terlihat jelas oleh mata, lalu membangun ulang berkas `.hex` dan memperbarui HDL.
3. **Pin Assignment & Programming:** Memetakan pin *clock*, *reset*, dan 10 pin `led_out` di **Pin Planner**, melakukan kompilasi penuh hingga menghasilkan berkas `.sof`, dan mengunggahnya ke board DE10-Standard menggunakan **Quartus Programmer (USB-Blaster)**.

---

## 📁 Struktur Direktori Repositori

```text
Tutorial-SoC-Nios-V-DE10-Standard/
├── hardware/               # Proyek Quartus, file Platform Designer (.qsys), dan Custom IP Verilog
├── software/               # Kode sumber aplikasi C (hello.c) dan Board Support Package (BSP)
├── simulation/             # Skrip setup dan testbench simulasi ModelSim
└── README.md               # Dokumentasi proyek
