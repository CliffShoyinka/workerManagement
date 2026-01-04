# Employee Management - Terminal Version

Bu klasör, Apex kodlarını öğrenmek için terminalden çalıştırılabilir Java versiyonunu içerir.

## Neden Java Versiyonu?

- Apex, Java'ya çok benzer syntax kullanır
- Terminalden direkt çalıştırabilirsiniz
- Salesforce'a bağlanmaya gerek yok
- Beginner seviyesinde öğrenmek için idealdir

## Gereksinimler

- Java JDK 8 veya üzeri
- Terminal/Command Prompt

## Hızlı Başlangıç

### 1. Java'yı Kontrol Edin

```bash
java -version
```

Eğer yüklü değilse: https://www.oracle.com/java/technologies/downloads/

### 2. Kodu Derleyin

```bash
cd java-version
javac *.java
```

### 3. Çalıştırın

```bash
java EmployeeDemo
```

## Dosyalar

- **Employee.java** - Employee sınıfı ve tüm CRUD işlemleri (Apex EmployeeService + EmployeeController benzeri)
- **EmployeeDemo.java** - Tüm özellikleri gösteren demo programı

## Özellikler

✅ Employee oluşturma (Create)  
✅ Employee güncelleme (Update)  
✅ Employee silme (Delete)  
✅ Tüm employee'leri listeleme (Read)  
✅ Departmana göre filtreleme  
✅ Maaş ortalaması hesaplama  
✅ Departman bazında maaş ortalaması  
✅ Departman listesi  
✅ Departman bazında çalışan sayısı  

## Apex ile Karşılaştırma

| Apex | Java (Bu Proje) |
|------|-----------------|
| `Employee__c` | `Employee` |
| `insert employee` | `employee.save()` |
| `[SELECT ... FROM ...]` | `employeeDatabase.values()` |
| `AggregateResult` | `calculateAverage()` metodu |
| `Decimal` | `Double` |

## Örnek Kullanım

Kendi test kodunuzu yazmak için `EmployeeDemo.java` dosyasını düzenleyebilir veya yeni bir Java dosyası oluşturabilirsiniz:

```java
public class MyTest {
    public static void main(String[] args) {
        // Employee oluştur
        Employee emp = Employee.createEmployee("Test User", "IT", 50000.0);
        
        // Tüm employee'leri listele
        Employee.displayAll();
        
        // Ortalama maaş hesapla
        Double avg = Employee.calculateAverageSalary();
        System.out.println("Average: " + avg);
    }
}
```

## Notlar

- Bu Java versiyonu, Apex syntax'ını öğrenmek için basitleştirilmiştir
- Gerçek Apex kodları `force-app/main/default/classes/` klasöründe
- Java versiyonu in-memory (hafızada) çalışır, veritabanı kullanmaz
- Apex'teki SOQL sorguları burada Java koleksiyonları ile simüle edilmiştir

