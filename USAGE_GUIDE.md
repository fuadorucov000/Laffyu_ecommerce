# 📱 İstifadə Təlimatı

## 🚀 Tətbiqi İşə Salmaq

```bash
flutter pub get
flutter run
```

---

## 🧪 API-ni Test Etmək

### Üsul 1: Test Səhifəsi İlə

`lib/test_api.dart` faylı ilə API-ni test edə bilərsiniz:

1. **main.dart-da test səhifəsini açın:**

```dart
import 'package:laffyu_app/test_api.dart';

// MyApp-in child-ını dəyişin:
child: TestApiPage(), // LoginPage() əvəzinə
```

2. **Tətbiqi işə salın:**
```bash
flutter run
```

3. **"Test Register API" düyməsinə basın**

4. **Nəticəni görün:**
   - ✅ Uğurlu: Token, ID, Ad, Email
   - ❌ Uğursuz: Xəta mesajı

### Üsul 2: Register Səhifəsi İlə (Real İstifadə)

1. **Tətbiqi açın**
2. **Register səhifəsinə gedin**
3. **Məlumat daxil edin:**
   - Ad: Sizin adınız
   - Email: email@example.com
   - Şifrə: minimum 6 simvol
   - Şifrə (təkrar): eyni şifrə
4. **"Sign Up" düyməsinə basın**
5. **Nəticə:**
   - Uğurlu → HomePage-ə keçid
   - Uğursuz → Xəta mesajı

---

## 📁 Yaradılan Fayllar

| Fayl | İzah |
|------|------|
| `lib/data/model/register_request.dart` | API-yə göndərilən məlumat modeli |
| `lib/data/model/user_response.dart` | API-dən gələn cavab modeli (artıq var idi) |
| `lib/data/services/auth_service.dart` | API çağrıları (register, login) |
| `lib/provider/auth_provider.dart` | State management (Provider) |
| `lib/pages/register/register.dart` | Yenilənmiş UI (API ilə inteqrasiya) |
| `lib/test_api.dart` | Test səhifəsi (optional) |
| `API_INTEGRATION_GUIDE.md` | Tam izahat və dokumentasiya |

---

## 🔧 Dəyişdirilən Widget-lər

Aşağıdakı widget-lərə `TextEditingController` əlavə edildi:

- ✅ `RegisterName` → controller parametri
- ✅ `RegisterEmailInput` → controller parametri  
- ✅ `RegisterPasswordInput` → controller parametri + obscureText
- ✅ `RegisterPasswordAgainInput` → controller parametri + obscureText

---

## 💡 Provider Necə İşləyir?

### 1. Provider-i import edin:
```dart
import 'package:provider/provider.dart';
import 'package:laffyu_app/provider/auth_provider.dart';
```

### 2. Provider-dən məlumat götürün:
```dart
// listen: false → UI update lazım deyilsə
final authProvider = Provider.of<AuthProvider>(context, listen: false);

// və ya Consumer ilə:
Consumer<AuthProvider>(
  builder: (context, authProvider, child) {
    // authProvider.isLoading
    // authProvider.user
    // authProvider.token
  },
)
```

### 3. Metodları çağırın:
```dart
// Register
await authProvider.register(
  fullName: 'Test User',
  email: 'test@example.com', 
  password: 'password123',
);

// Login (gələcək üçün hazır)
await authProvider.login(
  email: 'test@example.com',
  password: 'password123',
);

// Logout
authProvider.logout();
```

---

## 📊 State-lər

Provider-də aşağıdakı state-lər mövcuddur:

| State | Tip | İzah |
|-------|-----|------|
| `isLoading` | `bool` | API çağrısı davam edirmi? |
| `errorMessage` | `String?` | Xəta mesajı (varsa) |
| `user` | `AuthResponse?` | İstifadəçi məlumatı |
| `token` | `String?` | Authentication token |

---

## 🎯 API Endpoints

### Register
- **URL:** `https://lafyuu.pythonanywhere.com/users/register`
- **Method:** POST
- **Body:**
```json
{
  "full_name": "string",
  "email": "user@example.com",
  "password": "string"
}
```
- **Response:**
```json
{
  "token": "string",
  "id": 2,
  "full_name": "string",
  "email": "user@example.com"
}
```

### Login (Gələcək üçün)
- **URL:** `https://lafyuu.pythonanywhere.com/users/login`
- **Method:** POST

---

## 🐛 Debug / Problem Həlli

### API cavab vermir?
```dart
// auth_service.dart-da print əlavə edin:
print('Request URL: $url');
print('Request Body: ${jsonEncode(request.toJson())}');
print('Response Status: ${response.statusCode}');
print('Response Body: ${response.body}');
```

### Provider işləmir?
`main.dart`-da yoxlayın:
```dart
MultiProvider(
  providers: [
    ChangeNotifierProvider(create: (_) => AuthProvider()), // ✅
  ],
)
```

### Widget-də xəta?
Controller parametrlərini yoxlayın:
```dart
RegisterName(controller: _nameController), // ✅
```

---

## 📝 Növbəti Addımlar

1. **Token Saxlanması:**
   - `shared_preferences` paketi əlavə edin
   - Token-i local storage-də saxlayın
   - Tətbiq açılanda token yoxlayın

2. **Login Səhifəsi:**
   - Login UI yaradın
   - `authProvider.login()` istifadə edin

3. **Auto Login:**
   - Tətbiq açılanda token yoxlayın
   - Token varsa → HomePage
   - Token yoxdursa → LoginPage

4. **Logout:**
   - Settings səhifəsində Logout düyməsi əlavə edin
   - `authProvider.logout()` çağırın

---

## ✅ Checklist

- [x] Model yaratdıq (RegisterRequest)
- [x] Service yaratdıq (AuthService)
- [x] Provider yaratdıq (AuthProvider)
- [x] UI-da istifadə etdik (Register page)
- [x] Loading state əlavə etdik
- [x] Error handling əlavə etdik
- [x] Validation əlavə etdik
- [x] Test səhifəsi yaratdıq

---

## 🎉 Hazırdır!

İndi tətbiqiniz API ilə tam inteqrasiya olunub və istifadəyə hazırdır!

**Uğurlar! 🚀**



