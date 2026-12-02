# istop

Trüf/spor oyunu — Python (websockets) sunucu + tek dosya HTML istemci.
Docker ile çalışır.

## Çalıştırma

```bash
pip install -r requirements.txt
python server.py
```

Docker:

```bash
docker build -t istop .
docker run -p 8000:8000 istop
```

## Dosyalar

| Dosya | İş |
|---|---|
| `server.py` | Oyun sunucusu (websockets), oda kurma/katılma, tur yönetimi |
| `index.html` | İstemci (tek dosya, canvas arayüz) |
| `Dockerfile` | Konteyner tanımı |
| `firebase-kurulum.md` | Firebase kurulum notları (gizli bilgi içermez) |
| `requirements.txt` | Bağımlılıklar (`websockets>=12.0`) |

## Lisans

MIT — bkz. `LICENSE`. Bağımlılıklar kendi lisanslarında (bkz. `THIRD-PARTY-NOTICES.md`).