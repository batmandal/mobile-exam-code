# Карго апп

Гадаадаас ирж буй ачааг бүртгэж, явцыг нь хянах Flutter апп.

- **Оюутны код:** 22B1NUM0632
- **Тариф:** 2500 + 100 × 2 = **2700₮ / кг**

## Ажиллуулах

```bash
flutter pub get
flutter run
```

## Шалгах

```bash
flutter analyze
flutter test
```

## Хавтасны бүтэц

```
lib/
  core/        загвар
  data/local/  SQLite холболт, хүснэгтийн схем
  models/      хэрэглэгч, ачаа, төлөв, төлөвийн түүх
  screens/     дэлгэцүүд
test/          unit тестүүд
```

## Нэмэлт сан

| Сан                | Шалтгаан                 |
| ------------------ | ------------------------ |
| sqflite, path      | SQLite өгөгдлийн сан     |
| shared_preferences | Нэвтэрсэн хэвээр үлдээх  |
| crypto             | Нууц үгийг hash болгох   |
| sqflite_common_ffi | Тестэд SQLite ажиллуулах |
# mobile-exam-code
