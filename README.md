# Kampung Cerita 3D — Godot 4

Proyek ini adalah fondasi migrasi Kampung Cerita ke Godot 4 dengan renderer Compatibility agar lebih ramah perangkat Android.

## Menjalankan
1. Pasang Godot 4.3 atau versi 4.x yang lebih baru.
2. Buka folder repository ini sebagai proyek Godot (pilih file `project.godot`).
3. Tekan **F6/F5** atau tombol Play.

## Kontrol
- Sentuh dan geser layar untuk memutar kamera.
- Scroll mouse untuk zoom.
- Penduduk berjalan sendiri di sekitar desa.
- Waktu desa berjalan otomatis.

## Struktur
- `project.godot` — konfigurasi proyek.
- `scenes/main.tscn` — scene utama.
- `scripts/world.gd` — membuat lingkungan desa, bangunan, pepohonan, waktu, dan UI.
- `scripts/villager.gd` — perilaku dasar penduduk.
- `scripts/camera_controller.gd` — kamera orbit untuk desktop dan layar sentuh.
- `assets/` — tempat memasukkan aset gambar, model 3D, audio, dan animasi.

## Catatan
Ini adalah prototipe awal yang dapat dijalankan, bukan hasil akhir. Aset visual dari repository aset perlu diimpor dan dipetakan ke scene Godot pada tahap berikutnya. Jangan menghapus file sumber aset asli.
