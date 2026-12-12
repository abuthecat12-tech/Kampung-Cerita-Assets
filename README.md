# KAMPUNG CERITA — Godot 4 (Realistic 2D Top-Down)

Fondasi game simulasi kehidupan Indonesia dengan visual 2D bergaya ilustrasi realistis, kamera top-down, dan peta kampung terbuka.

## Arah visual
- Bukan pixel art: warna alam, bayangan lembut, bentuk karakter dan bangunan yang lebih organik.
- Kamera top-down yang mengikuti karakter.
- Peta kampung luas dengan jalan tanah, rumah, warung, balai desa, sawah, sungai, dan pepohonan.
- Gaya saat ini masih procedural placeholder; tahap berikutnya perlu mengganti gambar bentuk dasar dengan aset ilustrasi realistis berkualitas tinggi.

## Status prototipe
- Godot 4, renderer Compatibility untuk perangkat Android.
- Peta kampung terbuka berukuran 3200 x 2400.
- Karakter pemain dan NPC bergerak.
- Siklus waktu dan HUD hari/jam.
- Kontrol keyboard dan dukungan input sentuh dasar.

## Menjalankan
1. Buka Godot 4.x.
2. Pilih Import dan buka folder repository ini.
3. Pilih file `project.godot`.
4. Tekan Play.

## Struktur
- `project.godot` — konfigurasi Godot.
- `scenes/main.tscn` — scene utama 2D.
- `scripts/world.gd` — peta, bangunan, pepohonan, NPC, dan HUD.
- `scripts/player.gd` — gerakan karakter pemain dan kamera.
- `scripts/villager.gd` — perilaku dasar penduduk.

## Tahap berikutnya
1. Produksi aset karakter dan lingkungan realistis 2D dengan konsistensi sudut top-down.
2. Tambahkan animasi 4 arah dan joystick virtual yang selalu terlihat.
3. Tambahkan collision, interaksi bangunan, rumah bagian dalam, inventaris, uang, pekerjaan, dan relasi.
4. Tambahkan save/load dan optimasi performa.
5. Uji ekspor APK Android.

Ini prototipe fondasi awal, belum game final dan belum diuji langsung di editor Godot pada perubahan terakhir.
