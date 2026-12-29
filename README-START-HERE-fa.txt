ساخت فایل اجرایی RustyFiles Classic بدون نصب Visual Studio روی Windows 7

این بسته هنوز EXE آماده ندارد؛ برای ساخت، از GitHub Actions و یک رایانه ابری Windows استفاده می‌کند.

مراحل:
1) وارد حساب GitHub خود شوید و یک مخزن جدید (New repository) بسازید.
2) محتوای این ZIP را Extract کنید.
3) فایل‌ها و پوشه‌های داخل آن (به‌خصوص classic و .github) را در صفحه مخزن GitHub بارگذاری و Commit کنید.
4) در مخزن، زبانه Actions را باز کنید.
5) گردش‌کار «Build RustyFiles Classic (x86)» را انتخاب کنید و دکمه Run workflow را بزنید.
6) پس از پایان موفق، وارد اجرای انجام‌شده شوید و از بخش Artifacts فایل RustyFilesClassic-x86 را دانلود کنید.
7) ZIP دانلودشده را باز کنید و RustyFilesClassic.exe را اجرا کنید.

توجه:
- ساخت روی Windows Server 2022 و با Visual Studio 2022 انجام می‌شود؛ روی رایانهٔ Windows 7 شما نیازی به نصب Visual Studio نیست.
- این خروجی x86 است و برای Windows 10 سی‌ودوبیتی نیز هدف‌گذاری شده است.
- موفقیت Build و بررسی معماری PE، اجرای واقعی روی Windows 7 را تضمین نمی‌کند. پس از ساخت، باید EXE روی Windows 7 SP1 آزمایش شود.
- اگر GitHub در دسترس نیست یا حساب ندارید، این روش قابل انجام نخواهد بود؛ در آن صورت باید از یک رایانه Windows 10/11 دیگر برای ساخت استفاده شود.
