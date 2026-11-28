# TinyDroid iOS 7 on S2 - Codespaces Safe Test
جرب بورت iOS 7 على Galaxy S2 من غير ما تضحي بالجهاز

## ازاي تشغل
1. ارفع الملفات دي على GitHub repo جديد
2. دوس Code > Codespaces > Create codespace
3. في التيرمينال اكتب:
```
bash build.sh
```
4. هيبني zImage و mach_kernel.sys و يعمل QEMU checks من غير ما يلمس التليفون

## الملفات
- .devcontainer/devcontainer.json : بيجهز Ubuntu + arm-none-eabi-gcc + qemu-system-arm
- build.sh : بيبني uniLoader + XNU و يعمل اختبارات QEMU

## ملحوظة
البورت لسه Development snapshot - مفيش GPU acceleration ولا صوت ولا شبكة
متفلش على التليفون غير لما يبقى مستقر
