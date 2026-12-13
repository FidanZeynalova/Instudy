# Gilavar Elektronika: Power BI təlim datası

Gilavar Elektronika 8 fiziki mağazası və onlayn mağazası olan **fiktiv** elektronika pərakəndə şirkətidir. Şirkət, müştərilər, qiymətlər və bütün rəqəmlər uydurmadır. Brend və model adları yalnız realizm üçündür.

- Satış dövrü: 01.01.2024 - 30.09.2026, plan dövrü: 01.01.2024 - 31.12.2026
- Valyuta: AZN
- Həcm: 31 471 satış sətri, 18 987 sifariş, 3 000 müştəri, 60 məhsul, 9 mağaza

## Fayllar

| Fayl | Mənbə (ssenari) | Məzmun |
|---|---|---|
| `raw/Sales/Sales_2024.csv`, `Sales_2025.csv`, `Sales_2026.csv` | Kassa və onlayn satış sistemi | Satış sətirləri, hər il ayrı fayl |
| `raw/Customers.xlsx` | CRM sistemi | Müştərilər |
| `raw/Products.xlsx` | Məhsul kataloqu | Məhsullar, maya dəyəri, qiymət |
| `raw/Targets.xlsx` | Maliyyə şöbəsi | Aylıq gəlir planı (mağaza və kateqoriya üzrə) |
| `sql/GilavarERP.sql` | ERP bazası (SQL Server) | Mağazalar (Stores) və təchizatçılar (Suppliers) |
| `raw/ERP_Export.xlsx` | ERP-dən Excel ixracı | SQL Server yoxdursa, Stores və Suppliers buradan |
| `clean/Gilavar_Clean.xlsx` | Təmizlənmiş versiya | Bütün cədvəllər modelə hazırdır, Calendar daxil |

`raw/` faylları real həyatdakı kimidir: yazılış fərqləri, artıq boşluqlar, dublikatlar, səhv tiplər, fərqli formatlar. Onları Power Query-də tapıb düzəltmək tapşırığın bir hissəsidir.

SQL Server: `sql/GilavarERP.sql` faylını SSMS-də aç və F5 bas. Power BI-da: Get Data > SQL Server > Server: `localhost` (Express versiyada `.\SQLEXPRESS`), Database: `GilavarERP`.

## Cədvəllər

### Sales: fakt cədvəli (1 sətir = sifarişdə 1 məhsul)

| Sütun | Təsvir |
|---|---|
| OrderLineID | Sətrin unikal kodu |
| OrderID | Sifariş (çek) kodu. Bir sifarişdə 1-4 məhsul ola bilər |
| OrderDate | Sifariş tarixi |
| ShipDate | Müştəriyə təhvil tarixi. Ləğv edilmiş sifarişlərdə boşdur |
| CustomerID | Müştəri kodu. Boşdursa, alıcı qeydiyyatsızdır (anonim) |
| ProductID | Məhsul kodu |
| StoreID | Mağaza kodu. S09 onlayn mağazadır |
| Quantity | Say |
| UnitPrice | Satış anındakı vahid qiymət, AZN |
| Discount | Endirim. raw-da faizlə tam ədəddir (10 = 10%), clean-də kəsrdir (0,10) |
| PaymentMethod | Nağd, Kart, Taksit |
| OrderStatus | Çatdırıldı, Ləğv edildi, Qaytarıldı |

### Customers

| Sütun | Təsvir |
|---|---|
| CustomerID | Müştəri kodu |
| FullName | Ad və soyad |
| Gender | Kişi, Qadın |
| BirthDate | Doğum tarixi (raw-da mətndir, gg.aa.iiii formatında) |
| City | Yaşadığı şəhər |
| LoyaltyTier | Loyallıq səviyyəsi: Standart, Silver, Gold |
| RegistrationDate | Qeydiyyat tarixi |
| Email, Phone | Əlaqə məlumatı, bəzən boşdur |

### Products

| Sütun | Təsvir |
|---|---|
| ProductID | Məhsul kodu |
| ProductName | Məhsulun adı |
| Category, SubCategory | Kateqoriya və alt kateqoriya |
| Brand | Brend |
| SupplierID | Təchizatçı kodu (Suppliers cədvəli ilə əlaqə) |
| UnitCost | Vahid maya dəyəri, AZN |
| ListPrice | Cari (2026) siyahı qiyməti, AZN |

### Stores

| Sütun | Təsvir |
|---|---|
| StoreID, StoreName | Mağaza kodu və adı |
| StoreType | Fiziki, Onlayn |
| City, Region | Şəhər və şirkətin satış regionu |
| OpenDate | Açılış tarixi |
| AreaSqM | Sahə, m² (onlayn mağaza üçün boşdur) |
| Latitude, Longitude | Xəritə vizualı üçün koordinatlar |

### Suppliers

| Sütun | Təsvir |
|---|---|
| SupplierID, SupplierName | Təchizatçı kodu və adı |
| Country | Ölkə |
| PaymentTermsDays | Ödəniş müddəti, gün |

### Targets: plan

| Sütun | Təsvir |
|---|---|
| Year, StoreID, Category | Plan hansı il, mağaza və kateqoriya üçündür |
| Yan ... Dek | raw-da hər ay ayrı sütundur: həmin ayın gəlir planı, AZN |

clean faylında Targets uzun formatdadır: TargetDate (ayın 1-i), StoreID, Category, TargetRevenue.

### Yalnız clean faylında

- **Categories**: Category, CategoryOrder (sıralama üçün)
- **Calendar**: Date, Year, Quarter, YearQuarter, MonthNumber, MonthName, MonthShort, YearMonth, DayOfWeekNumber (1 = bazar ertəsi), DayName, DayType (İş günü, Həftə sonu), IsPastDate (satış datası olan günlər üçün TRUE)

## Biznes qaydaları

- Sətir gəliri = Quantity × UnitPrice × (1 - Discount)
- Xalis gəlir yalnız OrderStatus = "Çatdırıldı" olan sətirlərdən hesablanır
- Ləğv edilmiş sifarişlər satış sayılmır, qaytarılanlar gəlirdən çıxılır
- Maya dəyəri = Quantity × Products[UnitCost], mənfəət = xalis gəlir - maya dəyəri
- Gəliri Sales[UnitPrice] ilə hesabla, Products[ListPrice] ilə yox: qiymətlər illər üzrə dəyişib
- CustomerID boş olan sətirləri silmə: bu, anonim alıcıların real satışıdır
- Plan aylıqdır və mağaza × kateqoriya səviyyəsindədir. Məhsul və ya brend üzrə plan yoxdur

## Dashboard üçün biznes suallar

1. Xalis gəlir və mənfəət ay və il üzrə necə dəyişir? Mövsümilik varmı?
2. Hansı mağaza planı yerinə yetirir, hansı geridə qalır?
3. Onlayn satışın payı necə dəyişir?
4. Hansı kateqoriya və brend ən çox gəlir gətirir? Marja harada yüksəkdir?
5. Endirimlər marjaya necə təsir edir? Noyabrda nə baş verir?
6. Qaytarma və ləğv faizi onlayn və fiziki mağazalarda necədir?
7. Taksitlə ödəniş hansı kateqoriyalarda daha çoxdur?
8. Gold, Silver və Standart müştərilər gəlirin nə qədərini verir? Orta çek neçədir?
9. Onlayn və fiziki mağazada təhvil neçə gün çəkir?
10. 2026-nın ilk 9 ayı 2025-in eyni dövrü ilə müqayisədə necədir?
