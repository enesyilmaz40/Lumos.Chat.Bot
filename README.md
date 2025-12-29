# LumosLighting.Chatbot

.NET 8 + Semantic Kernel + Ollama + PostgreSQL + Blazor Server örnek proje.

## Bileşenler

- **Chat.Api**: Semantic Kernel ile Ollama üzerinden konuşan, PostgreSQL üzerinde history ve konfigürasyon tutan API.
- **Chat.UI.Blazor**: Blazor Server tabanlı basit chat arayüzü.
- **Chat.Core**: Domain modeller, DTO'lar ve servis arayüzleri.
- **Chat.Data**: Entity Framework Core `AppDbContext`.
- **database/database.sql**: PostgreSQL şeması ve 50 adet ürün dahil olmak üzere seed veriler.

## Çalıştırma Adımları (özet)

1. PostgreSQL üzerinde boş bir veritabanı oluştur:
   ```sql
   CREATE DATABASE lumos_lighting;
   ```
2. `database/database.sql` dosyasını ilgili veritabanında çalıştır.
3. `src/Chat.Api/appsettings.json` içindeki bağlantı bilgisini kendi ortamına göre güncelle.
4. Ollama üzerinde aşağıdaki modelleri indir:
   - `gemma3:4b` (veya senin tercih ettiğin chat modeli)
5. Çözümü aç:
   ```bash
   dotnet build
   ```
6. Önce API'yi çalıştır:
   ```bash
   cd src/Chat.Api
   dotnet run
   ```
7. Blazor UI'yi çalıştır:
   ```bash
   cd ../Chat.UI.Blazor
   dotnet run
   ```

Blazor tarafında `Program.cs` içindeki `ChatApi` `BaseAddress` değerini, API'nin gerçek adresine göre düzenlemeyi unutma.
