# 🚀 رفع المشروع على GitHub

## ✅ الحالة الحالية
- [x] تم تهيئة Git repository
- [x] تم إضافة جميع الملفات (92 ملف)
- [x] تم عمل initial commit
- [ ] ربط بـ GitHub
- [ ] رفع الكود

---

## 📝 الخطوات التالية

### 1. إنشاء Repository على GitHub

1. اذهب إلى: https://github.com/new
2. املأ المعلومات:
   - **Repository name:** `movie_app_flutter`
   - **Description:** "Flutter movie app using TMDB API - Clean Architecture, BLoC, Hive"
   - **Visibility:** Public أو Private
   - **لا تختر:** Add README, Add .gitignore (موجودين بالفعل)
3. اضغط **Create repository**

---

### 2. ربط المشروع المحلي بـ GitHub

افتح PowerShell أو Terminal في مجلد المشروع وشغل الأوامر التالية:

```bash
# استبدل YOUR_USERNAME باسم المستخدم الخاص بك
git remote add origin https://github.com/AhmedBnSamy/movie_app_flutter.git

# تغيير اسم الـ branch الرئيسي إلى main (اختياري)
git branch -M main

# رفع الكود لأول مرة
git push -u origin main
```

---

### 3. أوامر Git المفيدة للمستقبل

#### عمل Commit جديد
```bash
# إضافة التغييرات
git add .

# عمل commit
git commit -m "وصف التغييرات"

# رفع على GitHub
git push
```

#### التحقق من الحالة
```bash
# عرض الملفات المتغيرة
git status

# عرض تاريخ الـ commits
git log --oneline

# عرض الـ remote repositories
git remote -v
```

#### إنشاء Branch جديد
```bash
# إنشاء branch للميزة الجديدة
git checkout -b feature/new-feature

# الرجوع للـ main branch
git checkout main
```

---

## 🎯 بعد الرفع على GitHub

### إضافة Badges للـ README
أضف هذه الـ badges في أول README.md:

```markdown
![Flutter](https://img.shields.io/badge/Flutter-3.35.3-blue.svg)
![Dart](https://img.shields.io/badge/Dart-3.9.2-blue.svg)
![License](https://img.shields.io/badge/License-MIT-green.svg)
![Platform](https://img.shields.io/badge/Platform-Android-green.svg)
```

### إعداد GitHub Actions (اختياري)
يمكنك إضافة CI/CD للمشروع لاحقاً

### إضافة Topics
في صفحة الـ repository على GitHub، أضف topics:
- `flutter`
- `dart`
- `tmdb-api`
- `clean-architecture`
- `bloc`
- `hive`
- `movie-app`
- `android`

---

## ⚠️ ملاحظات مهمة

### 1. API Key
تأكد أن API key الخاص بك في `lib/core/constants/api_constant.dart` آمن:
- إذا كان الـ repository **Public**: قد تحتاج لاستخدام environment variables
- إذا كان **Private**: لا مشكلة

### 2. Sensitive Files
ملفات الـ `.gitignore` تحمي:
- `/build` - ملفات البناء
- `.gradle` - ملفات Gradle
- `.dart_tool` - أدوات Dart
- `*.iml` - ملفات IDE

### 3. تحديث المعلومات الشخصية
قبل الرفع، تحقق من:
- [x] README.md - تم تحديث البريد الإلكتروني
- [ ] CONTRIBUTING.md - أضف معلومات التواصل
- [ ] LICENSE - أضف اسمك إذا أردت

---

## 📊 معلومات الـ Repository

**Files:** 92 ملف  
**Total Lines:** 5,946 سطر  
**Documentation:** 7 ملفات markdown  
**License:** MIT  

**الميزات:**
- ✅ Clean Architecture
- ✅ BLoC State Management
- ✅ Hive Local Storage
- ✅ TMDB API Integration
- ✅ Image Caching
- ✅ Dark/Light Themes
- ✅ Comprehensive Documentation

---

## 🎉 بعد الرفع

1. شارك الرابط على LinkedIn
2. أضف المشروع لـ Portfolio الخاص بك
3. اكتب مقال عن تجربة البناء
4. استمر في التطوير وإضافة ميزات جديدة

---

**حظاً موفقاً! 🚀**

للمساعدة: samy4118@gmail.com
