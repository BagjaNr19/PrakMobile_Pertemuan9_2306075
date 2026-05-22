# 🚀 Tugas Prak Mobile Pertemuan 9 - The Provider Era

POV: Lu lagi bikin aplikasi Flutter, tapi datanya berantakan dan *state management* bawaan (kayak lempar-lempar parameter) bikin *burnout*. 

Nah, di *project* Pertemuan 9 ini, kita *literally* lagi nge-upgrade arsitektur aplikasi kita pake **Provider**. Valid no debat, ini bikin *state management* jauh lebih rapi, terpusat, dan gampang di-maintenance. Nggak ada lagi drama lempar data dari ujung ke ujung yang *effort*-nya nguras energi. Ilmu padi abangkuh! 🌾🔥

## 📝 Spill Fitur Utamanya

*Project* ini *basically* ada dua fitur utama yang udah kita *refactor* pake Provider biar performanya makin *smooth* dan nggak *buggy*:

1. **Daftar Postingan (Post Page)** 📰
   - Nampilin *list* postingan hasil *consume* API.
   - Punya `PostProvider` sendiri buat nge-*handle* proses *loading*, narik data, atau nangkep *error* tanpa bikin UI *freeze*.

2. **Daftar Foto (Photo Page)** 📸
   - Ini nih fitur yang baru aja di-upgrade! Nampilin daftar foto yang estetik.
   - Udah hijrah pake `PhotoProvider` juga. *Goodbye* `FutureBuilder` yang bikin pusing, *welcome* `Consumer`! UI-nya jadi lebih gampang di-track dan langsung *react* tiap ada perubahan *state*.

## 🛠️ Tech Stack Core

- **Flutter & Dart** (*Basic tools* kita)
- **Provider** (*Core item* di *patch* kali ini buat nyimpen dan ngatur *state*)
- **http** (*Package* wajib buat nongkrong narik data dari *REST API*)

## 💡 Gimana Cara Kerjanya? (In a nutshell)

Biar lu nggak *FOMO*, intinya *flow*-nya begini:
1. Data di-*fetch* dari internet pake **Service** (contoh: `photo_service.dart`).
2. Terus disimpen dan diolah sama **Provider** (contoh: `photo_provider.dart`), dia yang bakal teriak `notifyListeners()` kalau ada data baru atau *update*.
3. Di sisi UI (*Widget*), kita cukup pasang `Consumer` atau `context.watch()`. Kalo data di Provider berubah, UI otomatis nge-*rebuild* bagian yang butuh aja. *Very mindful, very demure.* ✨

## 🏃‍♂️ Cara Nge-run di Lokal

Kalo lu pengen nyobain jalanin di laptop lu sendiri, gas ketik ini di terminal:

```bash
flutter pub get
flutter run
```

---
*Dibuat dengan keringat, ngoding tengah malem, dan sedikit overthinking di Praktikum Mobile Semester 6.* ☕💻
