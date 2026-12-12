# KAMPUNG CERITA — Godot 4 (2D HD Top-Down)

Fondasi game simulasi kehidupan Indonesia dengan gaya pixel-art HD, kamera top-down, dan peta kampung terbuka.

## Status prototipe
- Godot 4, renderer Compatibility untuk perangkat Android.
- Peta kampung luas dengan jalan, rumah, warung, balai desa, sawah, sungai, dan pepohonan.
- Karakter pemain dengan kamera yang mengikuti.
- Penduduk NPC bergerak secara sederhana.
- Siklus waktu dan HUD hari/jam.
- Kontrol keyboard (WASD/panah) dan dukungan input sentuh dasar.

## Menjalankan
1. Buka Godot 4.x.
2. Pilih **Import** dan buka folder repository ini.
3. Pilih file `project.godot`.
4. Tekan Play.

## Struktur
- `project.godot` — konfigurasi Godot.
- `scenes/main.tscn` — scene utama 2D.
- `scripts/world.gd` — peta, bangunan, pepohonan, NPC, dan HUD.
- `scripts/player.gd` — gerakan karakter pemain dan kamera.
- `scripts/villager.gd` — perilaku dasar penduduk.

## Tahap berikutnya
1. Ganti gambar placeholder dengan sprite sheet pixel-art HD.
2. Tambahkan animasi jalan 4 arah, collision bangunan, dan joystick layar yang terlihat.
3. Tambahkan interaksi rumah/toko, inventaris, uang, pekerjaan, relasi, dan penyimpanan.
4. Optimalkan dan uji ekspor APK Android.

Ini prototipe fondasi awal, belum merupakan game final. Aset asli tidak dihapus.
