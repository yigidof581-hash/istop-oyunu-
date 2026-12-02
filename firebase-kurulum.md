# 🔥 Firebase Kurulum Kılavuzu — İstop Oyunu

## 1. Firebase Projesi Oluştur

1. [console.firebase.google.com](https://console.firebase.google.com) adresine git
2. **"Proje Ekle" → Yeni proje** (ör: `istop-oyunu`)
3. Google Analytics gerekli değil, **kapat**

## 2. Realtime Database Aç

1. Sol menü → **Realtime Database** → **Veritabanı Oluştur**
2. Başlangıç modu: **test modu** (geçici, sonra kuralları ekleyeceğiz)
3. Konum: **default** (`...-default-rtdb.firebaseio.com`)

## 3. Anonymous Authentication Etkinleştir

1. Sol menü → **Authentication** → **Sign-in method** (oturum açma yöntemi)
2. **"Anonim (Anonymous)"** satırını bul → **Etkinleştir** (Enable)
3. Kaydet / Onayla

## 4. Web API Anahtarlarını Al

1. Sol menü → ⚙️ **Ayarlar (Settings)** → **Genel (General)**
2. **"Web Apps"** bölümü → Web API Key'i kopyala
3. Aşağıdaki bilgileri not al:
   - `apiKey` — Web API Key
   - `authDomain` — `proje-adin.firebaseapp.com`
   - `databaseURL` — `https://proje-adin-default-rtdb.firebaseio.com`
   - `projectId` — proje adın
   - `storageBucket` — `proje-adin.appspot.com`
   - `messagingSenderId` — "123456789" (numara)

## 5. Config'i index.html'e Yapıştır

**Dosya:** `C:\Users\Furkan\Desktop\istop\index.html`

Dosyanın en üstünde `firebaseConfig` bloğunu bul:
```javascript
const firebaseConfig = {
  apiKey: "AIzaSy...",
  authDomain: "proje-adin.firebaseapp.com",
  databaseURL: "https://proje-adin-default-rtdb.firebaseio.com",
  projectId: "proje-adin",
  storageBucket: "proje-adin.appspot.com",
  messagingSenderId: "123456789"
};
```

Aldığın bilgilerle doldur.

## 6. Realtime Database Kuralları (Güvenlik)

Firebase Konsol → Realtime Database → **Kurallar (Rules)** sekmesi:

```
{
  "rules": {
    ".read": "auth != null",
    ".write": "auth != null",
    "games": {
      ".indexOn": ["createdAt"]
    }
  }
}
```

Bu kurallar anonim kullanıcıların her şeyi okuyup yazmasına izin verir.  
Daha sıkı güvenlik istersen:

```
{
  "rules": {
    ".read": "auth != null",
    ".write": "auth != null",
    "games": {
      "$game_id": {
        "players": {
          "$uid": {
            ".write": "$uid === auth.uid"
          }
        },
        "status": {
          ".write": "root.child('games').child($game_id).child('host').val() === auth.uid"
        }
      },
      ".indexOn": ["createdAt"]
    }
  }
}
```

## 7. Test Et

1. VS Code'da `index.html` dosyasını aç
2. Sağ tık → **"Live Server" ile Aç** veya doğrudan çift tıkla tarayıcıda aç
3. Telefonda test için aynı WiFi'da `ipconfig`'ten aldığın IP ile:
   - `http://192.168.x.x:5500/index.html` (Live Server ile)
4. İki farklı sekmede/telefonda nick gir → oda oluştur/katıl → oyna

---

**Sorun mu var?**
- "Anonymous Auth KAPALI" hatası → Firebase Authentication → Anonymous → Etkinleştir
- "Firebase config" hatası → config bilgilerini kontrol et
- Oda listesi boş → Realtime Database kurallarında `auth != null` yazdığına emin ol