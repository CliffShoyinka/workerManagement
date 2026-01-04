# Terminal'den Çalıştırma Kılavuzu

Bu proje, Salesforce'a deploy etmeden terminalden test edebilmeniz için iki versiyon içerir:

## 📁 Proje Yapısı

```
workerManagement/
├── force-app/                    # Apex kodları (Salesforce için)
│   └── main/default/classes/
│       ├── EmployeeService.cls
│       └── EmployeeController.cls
│
└── java-version/                 # Terminal'den çalıştırılabilir Java versiyonu
    ├── Employee.java
    ├── EmployeeDemo.java
    └── README.md
```

## 🚀 Hızlı Başlangıç (Java Versiyonu)

### Adım 1: Java'yı Kontrol Edin

Windows PowerShell'de:
```powershell
java -version
```

Eğer yüklü değilse: https://www.oracle.com/java/technologies/downloads/

### Adım 2: Java Versiyonuna Geçin

```powershell
cd java-version
```

### Adım 3: Kodu Derleyin

```powershell
javac *.java
```

### Adım 4: Çalıştırın

```powershell
java EmployeeDemo
```

## 📊 Çıktı Örneği

```
╔═══════════════════════════════════════════════════════╗
║     Employee Management System - Terminal Demo      ║
║     (Apex-like syntax in Java for learning)        ║
╚═══════════════════════════════════════════════════════╝

=== 1. Creating Employees ===
✓ Employee created: EMP1 - Ahmet Yılmaz
✓ Employee created: EMP2 - Mehmet Demir
...

=== 2. Display All Employees ===
=== All Employees (5) ===
  ID: EMP1
  Name: Ahmet Yılmaz
  Department: IT
  Salary: 50000.00
...
```

## 🎯 Ne Öğreneceksiniz?

1. **CRUD İşlemleri:**
   - Create (Oluşturma)
   - Read (Okuma)
   - Update (Güncelleme)
   - Delete (Silme)

2. **Filtreleme:**
   - Departmana göre filtreleme
   - SOQL benzeri sorgular

3. **İstatistikler:**
   - Ortalama hesaplama
   - Gruplama işlemleri

## 🔄 Apex vs Java Karşılaştırması

| Özellik | Apex (Salesforce) | Java (Terminal) |
|---------|-------------------|-----------------|
| Syntax | Apex | Java (Apex'e benzer) |
| Çalışma Ortamı | Salesforce Platform | Terminal |
| Veritabanı | Salesforce Database | In-Memory (Hafıza) |
| Deploy | `sf project deploy` | `java EmployeeDemo` |

## 💡 Kendi Kodunuzu Yazın

`EmployeeDemo.java` dosyasını düzenleyerek kendi testlerinizi yazabilirsiniz:

```java
// Örnek: Kendi test kodunuz
Employee emp = Employee.createEmployee("Test", "IT", 50000.0);
Employee.displayAll();
```

## 📝 Notlar

- **Apex Kodları:** `force-app/` klasöründe - Salesforce'a deploy için
- **Java Versiyonu:** `java-version/` klasöründe - Terminal'den çalıştırmak için
- İkisi de aynı mantığı kullanır, sadece syntax farklıdır
- Java versiyonu beginner seviyesinde öğrenmek için idealdir

## 🆘 Sorun Giderme

### "javac: command not found"
- Java JDK yüklü değil
- Çözüm: Java JDK'yı yükleyin

### "Error: Could not find or load main class"
- Dosyalar doğru klasörde değil
- Çözüm: `cd java-version` ile klasöre gidin

### Derleme hataları
- Java sürümü uyumsuz olabilir
- Çözüm: Java 8 veya üzeri kullanın

## 🎓 Sonraki Adımlar

1. ✅ Java versiyonunu terminalden çalıştırın
2. ✅ Kodları inceleyin ve anlayın
3. ✅ Kendi testlerinizi yazın
4. 📚 Apex kodlarını (`force-app/`) okuyun ve karşılaştırın
5. 🚀 İleride Developer Edition org'u ile Salesforce'a deploy edin

