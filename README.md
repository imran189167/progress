# Progress - APK + Firebase + অটো আপডেট

## ১. Firebase সেটআপ (একবারই)
1. console.firebase.google.com -> Add project।
2. Build -> Authentication -> Sign-in method -> **Email/Password** চালু করুন।
3. Build -> Firestore Database -> Create database -> Production mode।
4. Firestore -> Rules ট্যাবে বসিয়ে Publish করুন:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /data/users/{uid}/{doc=**} {
      allow read, write: if request.auth != null && request.auth.uid == uid;
    }
  }
}
```
5. Project settings -> Your apps -> Web (</>) অ্যাপ যোগ করুন -> config `www/firebase-config.js`-এ বসান।

## ২. GitHub-এ আপলোড ও চালু করা
1. সব ফাইল (`.github` ফোল্ডারসহ) নতুন repository-তে আপলোড করুন।
2. Settings -> Pages -> Source: **GitHub Actions** বেছে নিন।
3. Actions -> **Deploy app to GitHub Pages** -> Run workflow। সবুজ টিক এলে অ্যাপের ওয়েব ঠিকানা তৈরি হবে।
4. এরপর Actions -> **Build Android APK** -> Run workflow -> Artifacts থেকে APK নামান ও ইনস্টল করুন।

## ৩. পরে অ্যাপ আপডেট করতে
`www/index.html` ফাইলটা GitHub-এ নতুন করে আপলোড (replace) করুন। ১-২ মিনিটে Pages আপডেট হবে, আর সবার অ্যাপ পরের বার খুললেই নতুন সংস্করণ পাবে। নতুন APK লাগবে না।
নতুন APK শুধু তখন লাগবে যখন আইকন, অ্যাপের নাম বা অ্যান্ড্রয়েড-সংক্রান্ত কিছু বদলাবেন।
