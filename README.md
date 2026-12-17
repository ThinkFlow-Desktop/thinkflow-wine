# ThinkFlow Wine

Lapisan kompatibilitas Windows terisolasi yang praktis, mandiri, dan selalu dapat diperbarui mengikuti rilis Wine terbaru:

- **Terisolasi penuh:** Runtime Wine, DXVK, dan VKD3D-Proton dipasang di `~/.local/opt/thinkflow-wine` tanpa menyentuh paket Wine sistem.
- **WoW64:** Mendukung aplikasi Windows 64-bit dan 32-bit tanpa perlu library sistem `i386`.
- **Klik-ganda `.exe` / `.msi`:** File installer Windows langsung dijalankan lewat handler `thinkflow-wine.desktop`.
- **Otomatis masuk Menu Desktop:** Shortcut aplikasi yang dibuat installer otomatis ditulis ulang ke path absolut dan cache menu langsung diperbarui.
- **Update otomatis mengikuti rilis Wine:** Jalankan `thinkflow-wine update` kapan saja untuk memperbarui Wine, DXVK, dan VKD3D-Proton tanpa menghapus prefix/aplikasi Anda.
- **Multi-Engine, Preset Space, Font Manager, Launcher Generator, & Winetricks Terisolasi.**

## Perintah Utama

```bash
thinkflow-wine setup.exe                                  # Jalankan installer / aplikasi Windows
thinkflow-wine run-app "C:\...\app.exe" file.docx         # Jalankan aplikasi + konversi path Linux ke Z:\...
thinkflow-wine update [--check]                           # Cek & perbarui Wine, DXVK, VKD3D-Proton
thinkflow-wine status                                     # Lihat versi komponen & renderer GPU aktif
thinkflow-wine gpu                                        # Cek dukungan Vulkan GPU (DXVK vs WineD3D)
thinkflow-wine init-space office --preset office          # Buat space baru dengan preset (default|office|game)
thinkflow-wine spaces                                     # Daftar space/prefix terisolasi
thinkflow-wine remove-space NAMA                          # Hapus space/prefix tertentu
thinkflow-wine install-fonts [--space NAMA] ./fonts       # Pasang font Windows + registrasi Registry + RGB smoothing
thinkflow-wine add-launcher --name "App" --exe "C:\..."   # Buat shortcut .desktop + asosiasi MIME
thinkflow-wine remove-launcher app                        # Hapus shortcut .desktop kustom
thinkflow-wine engines                                    # Daftar engine Wine yang tersedia
thinkflow-wine register-engine winecx /opt/winecx         # Daftarkan engine Wine tambahan (mis. CrossOver)
thinkflow-wine tricks [--space NAMA] fontsmooth=rgb       # Jalankan winetricks terisolasi untuk space
thinkflow-wine list                                       # Daftar aplikasi Windows di menu desktop
thinkflow-wine sync-menu                                  # Sinkronkan ulang shortcut menu desktop
thinkflow-wine inspect setup.exe                          # Cek arsitektur & tipe installer file .exe/.msi
thinkflow-wine cfg                                        # Buka winecfg
thinkflow-wine kill                                       # Hentikan semua proses Wine aktif
```
