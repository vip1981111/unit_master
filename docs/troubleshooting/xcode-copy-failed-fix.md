# حل مشكلة "Copy failed" في Xcode عند رفع التطبيق

**التاريخ:** 26 يناير 2026
**المشروع:** Unit Master (AllMeasure)

---

## المشكلة

عند محاولة رفع التطبيق إلى App Store Connect من Xcode، تظهر رسالة **"Copy failed"** وتفشل عملية التوزيع.

### رسالة الخطأ

```
error: exportArchive Copy failed
```

---

## السبب الجذري

بعد تحليل سجلات التوزيع (`IDEDistributionPipeline.log`)، وجد الخطأ التالي:

```
rsync error: syntax or usage error (code 1) at main.c(1802) [server=3.4.1]
rsync(97114): error: unexpected end of file
Step "IDEDistributionCreateIPAStep" failed with error "Copy failed"
```

### تفاصيل المشكلة

كان هناك إصداران من `rsync` مثبتان على الجهاز:

| المسار | الإصدار | المصدر |
|--------|---------|--------|
| `/opt/homebrew/bin/rsync` | 3.4.1 | Homebrew |
| `/usr/bin/rsync` | مدمج | macOS |

**Xcode كان يستخدم إصدار Homebrew (3.4.1)** الذي به مشاكل توافق مع Xcode أثناء عملية إنشاء ملف IPA ونسخ ملفات Swift Support.

---

## الحل

### الخطوة 1: إلغاء تثبيت rsync من Homebrew

```bash
brew uninstall rsync
```

هذا يجعل Xcode يستخدم الإصدار المدمج مع النظام (`/usr/bin/rsync`) الذي يعمل بشكل صحيح.

### الخطوة 2: التحقق من الإصدار المستخدم

```bash
which rsync
# يجب أن يظهر: /usr/bin/rsync
```

---

## إصلاحات إضافية

أثناء الفحص، تم تصحيح خطأ في ملف `project.pbxproj`:

| الإعداد | القيمة الخاطئة | القيمة الصحيحة |
|---------|---------------|----------------|
| `ASSETCATALOG_COMPILER_GENERATE_SWIFT_ASSET_SYMBOL_EXTENSIONS` | `AppIcon` | `YES` |

---

## كيفية الوصول إلى سجلات التوزيع

لتحليل مشاكل التوزيع في المستقبل:

```bash
# السجلات تُحفظ في مجلد مؤقت بهذا النمط:
/var/folders/.../Runner_YYYY-MM-DD_HH-MM-SS.xcdistributionlogs/

# الملفات المهمة:
# - IDEDistribution.standard.log
# - IDEDistributionPipeline.log
# - IDEDistribution.verbose.log
```

---

## ملخص

| البند | التفاصيل |
|-------|----------|
| **نوع المشكلة** | تعارض إصدارات rsync |
| **الملف المتأثر** | عملية التوزيع (Distribution) |
| **الحل** | `brew uninstall rsync` |
| **النتيجة** | تم رفع التطبيق بنجاح |

---

## مراجع

- [Apple Developer Forums - Xcode Distribution Issues](https://developer.apple.com/forums/)
- [Stack Overflow - rsync compatibility with Xcode](https://stackoverflow.com/)
