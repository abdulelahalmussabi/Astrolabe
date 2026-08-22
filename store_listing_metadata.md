# بيانات وإدراج متجري التطبيقات (App Store & Google Play Store Metadata)

**تاريخ الاعتماد:** 23 أغسطس 2026  
**الإصدار:** 1.0.0 (Production Release)  
**اللغات المدعومة:** العربية (العربية - المملكة العربية السعودية)، الإنجليزية (English - US)

---

## 1. بيانات المتجر باللغة العربية (Arabic Store Listing)

### أ. البيانات الوصفية الأساسية (Metadata)

| الحقل | النص المعتمد | القيود والمنصة |
| :--- | :--- | :--- |
| **اسم التطبيق** *(App Title)* | `الإسطرلاب الذكي: مواقيت وصحة` | أقصى حد 30 حرفاً (App Store & Play Store) |
| **العنوان الفرعي** *(Subtitle)* | `ساعة فلكية، مواقيت، ورعاية` | أقصى حد 30 حرفاً (Apple App Store) |
| **الوصف القصير** *(Short Description)* | `ساعة فلكية تاريخية، مواقيت الصلاة والتقويم، تنظيم الأدوية وتوصيل وصفتي.` | أقصى حد 80 حرفاً (Google Play Store) |
| **الفئة** *(Category)* | **نمط حياة** *(Primary: Lifestyle)* / **الصحة واللياقة** *(Secondary: Health & Fitness)* | التصنيف الرئيسي والفرعي |
| **الكلمات المفتاحية** *(Keywords - iOS)* | `إسطرلاب,مواقيت الصلاة,أذان,تقويم هجري,وصفتي,أدوية,منبه علاج,صيام,عاشوراء,رمضان,قبلة,ساعة فلكية,ودجت` | أقصى حد 100 حرف (iOS App Store) |

### ب. الوصف الكامل للمتجر (Full Description - Arabic)

الإسطرلاب الذكي (Astrolabe OS) — إعادة ابتكار لأعظم حاسوب فلكي وتناظري في التاريخ الإسلامي كمنظومة حياة يومية متكاملة تجمع بين دقة الفلك الكروي، تنظيم الشعائر والمناسبات الدينية، الرعاية الصحية وإدارة الأدوية، والربط المباشر مع صيدليات «وصفتي».

#### المميزات والوظائف الرئيسية:

1. **الساعة الفلكية والإسقاط المجسم (Astrolabe Core):**
   - محاكاة فيزيائية وتفاعلية لقرص الإسطرلاب النحاسي بدقة 60 إطاراً في الثانية.
   - حسابات هندسية فورية لدوائر الارتفاع (المقنطرات)، وخطوط السمت، ومسار البروج لحركة الشمس الحقيقية.
   - رادار النجوم بالواقع المعزز (AR) لمطابقة نجوم الإسطرلاب التاريخية مع سماء الليل الحية.

2. **الشعائر والمناسبات الإسلامية والتقويم المزدوج:**
   - مواقيت أذان دقيقة محلياً متوافقة مع تقويم أم القرى دون الحاجة للإنترنت.
   - بوصلة الإسطرلاب لتحديد اتجاه القبلة مع تصفية التشويش المغناطيسي.
   - تقويم هجري وميلادي متزامن يبرز أطوار القمر ومواسم العبادة: صيام رمضان، يوم عرفة، تاسوعاء وعاشوراء، الأيام البيض، وصيام الإثنين والخميس.

3. **إدارة الأدوية وتكامل «وصفتي» (Health & Pharmacy Hub):**
   - منبه أدوية ذكي يربط مواعيد الجرعات بالصلوات الخمس والوجبات اليومية.
   - ماسح ضوئي لرموز QR ومحلل لرسائل SMS الصادرة من منصة «وصفتي» لحفظ الأدوية تلقائياً.
   - طلب التوصيل المنزلي من الصيدليات المعتمدة (النهدي، الدواء) مع تتبع حي للشحنة والمندوب.
   - خصم تلقائي لمخزون الحبات وتنبيهات مبكرة عند اقتراب نفاد العبوة.

4. **الصحة الإيقاعية والنشاط اليومي (Circadian Tracking):**
   - تنبيهات مشي مبرمجة مع حركة الشمس (مشي الصباح لفيتامين د، ومشي ما بعد العصر).
   - عداد خطوات مدمج ومتزامن مع صحة الجهاز.

5. **الأنشطة المباشرة والودجات (Dynamic Island & Widgets):**
   - دعم كامل لـ Live Activities والجزيرة التفاعلية لمتابعة تنازلي الأذان وموعد الجرعة القادمة.
   - ودجات متنوعة لشاشة القفل والشاشة الرئيسية في iOS و Android (Glance).

6. **أمان عتادي وخصوصية تامة (Local-First & Offline):**
   - تشفير كامل لقاعدة البيانات باستخدام SQLCipher (256-bit AES).
   - حماية مفاتيح التشفير عبر المعالج الأمني المادي (Secure Enclave / Android KeyStore).
   - لا يتم رفع أو بيع أي بيانات صحية أو شخصية لخوادم خارجية.

#### إخلاء مسؤولية طبي وشرعي:
- **التطبيق أداة تنظيم وتذكير شخصية** ولا يُعد جهازاً طبياً تشخيصياً أو بديلاً عن استشارة الطبيب المعالج.
- **المواعيد الفلكية للمناسبات والأهلة استرشادية حسابية**، وتخضع للإعلانات الشرعية الرسمية في المملكة.

---

## 2. بيانات المتجر باللغة الإنجليزية (English Store Listing)

### A. Metadata (English)

| Field | Approved Text | Platform Constraints |
| :--- | :--- | :--- |
| **App Title** | `Astrolabe OS: Prayer & Health` | Max 30 chars (App Store & Play Store) |
| **Subtitle** | `Celestial Clock, Prayer & Meds` | Max 30 chars (Apple App Store) |
| **Short Description** | `Celestial astrolabe clock, Islamic prayer times, medication & Wasfaty delivery.` | Max 80 chars (Google Play Store) |
| **Category** | **Primary: Lifestyle** / **Secondary: Health & Fitness** | Primary & Secondary Category |
| **Keywords** | `astrolabe,prayer times,athan,hijri calendar,qibla,medication tracker,wasfaty,fasting,islamic clock,widget` | Max 100 chars (iOS App Store) |

### B. Full Description (English)

Astrolabe OS — Reimagining history's greatest analog astronomical computer as a modern lifestyle platform. Seamlessly fusing stereographic celestial mechanics, Islamic prayer timings, circadian wellness, medication management, and instant pharmacy refills.

#### Core Features & Capabilities:

1. **Interactive Astrolabe & Stereographic Engine:**
   - Real-time 60fps vector brass dial simulating historical Islamic astrolabes.
   - Local coordinate rendering of Almucantars (altitude arcs), Azimuth lines, and the solar Zodiac ring.
   - Augmented Reality (AR) Sky Radar overlaying historic star pointers directly onto the night sky.

2. **Islamic Observances & Dual Hijri Calendar:**
   - 100% offline, astronomical prayer calculations calibrated with the Umm al-Qura calendar.
   - Precision Qibla compass with magnetic jitter suppression.
   - Dynamic Hijri-Gregorian calendar with lunar phases and scheduled fasting reminders (Ramadan, Day of Arafah, Tasu'a & Ashura, White Days, and Mondays/Thursdays).

3. **Medication Adherence & "Wasfaty" Pharmacy Gateway:**
   - Circadian medication scheduling linked directly to prayer milestones and meal times.
   - Paper QR scanner and Wasfaty SMS parser for automated prescription ingestion.
   - 1-Click home delivery requests with partner pharmacies (Al-Nahdi, Al-Dawaa) featuring live courier tracking.
   - Automatic stock depletion tracking with critical low-stock alerts.

4. **Circadian Movement & Solar Health:**
   - Sun-synchronized walking reminders (Morning Sun for Vitamin D synthesis & Post-Asr activity).
   - Integrated step counter syncing locally with Apple Health & Google Health Connect.

5. **Live Activities, Dynamic Island & Widgets:**
   - Comprehensive Dynamic Island & Live Activity integration for active prayer countdowns and medication alerts.
   - Minimalist Lock Screen complications and Android Glance Home Screen widgets.

6. **Hardware-Backed Security & Local-First Privacy:**
   - Encrypted at rest via SQLCipher (256-bit AES-CBC) with 256,000 KDF iterations.
   - Keys generated and isolated within hardware security modules (Apple Secure Enclave / Android KeyStore).
   - Zero tracking, zero ads, and zero medical data transmission to third-party cloud servers.

#### Legal & Medical Disclaimers:
- **Medical Disclaimer:** Astrolabe OS is a personal management utility and not a certified medical device. Always consult a licensed physician for clinical decisions.
- **Religious Disclaimer:** Calendar dates and moon sightings remain subject to official local judicial announcements.
