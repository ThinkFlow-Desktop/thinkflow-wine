# ThinkFlow Wine

Lapisan kompatibilitas Windows terisolasi yang praktis, mandiri, dan selalu dapat diperbarui mengikuti rilis Wine terbaru:

- **Terisolasi penuh:** Runtime Wine, DXVK, dan VKD3D-Proton dipasang di `~/.local/opt/thinkflow-wine` tanpa menyentuh paket Wine sistem.
- **WoW64:** Mendukung aplikasi Windows 64-bit dan 32-bit tanpa perlu library sistem `i386`.
- **Klik-ganda `.exe` / `.msi`:** File installer Windows langsung dijalankan lewat handler `thinkflow-wine.desktop`.
- **Otomatis masuk Menu KDE:** Shortcut aplikasi yang dibuat installer otomatis diekspor ke `~/.local/share/applications/` dan cache KDE (`kbuildsycoca6`) langsung diperbarui.
- **Update otomatis mengikuti rilis Wine:** Jalankan `thinkflow-wine update` kapan saja untuk memperbarui Wine, DXVK, dan VKD3D-Proton ke rilis terbaru tanpa menghapus prefix/aplikasi Anda.

## Perintah Utama

```bash
thinkflow-wine setup.exe          # Jalankan installer / aplikasi Windows
thinkflow-wine update             # Cek & perbarui Wine, DXVK, VKD3D-Proton
thinkflow-wine update --check     # Cek versi terbaru saja tanpa mengunduh
thinkflow-wine status             # Lihat versi Wine, DXVK, VKD3D-Proton & renderer GPU
thinkflow-wine gpu                # Cek dukungan Vulkan GPU (DXVK vs WineD3D)
thinkflow-wine list               # Daftar aplikasi Windows di menu KDE
thinkflow-wine spaces             # Daftar space/prefix terisolasi
thinkflow-wine remove-space NAMA  # Hapus space/prefix tertentu
thinkflow-wine sync-menu          # Sinkronkan ulang shortcut menu KDE
thinkflow-wine inspect setup.exe  # Cek arsitektur & tipe installer file .exe/.msi
thinkflow-wine cfg                # Buka winecfg
thinkflow-wine kill               # Hentikan semua proses Wine aktif
```
