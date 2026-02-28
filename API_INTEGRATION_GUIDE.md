# 🚀 API Integration Guide - Authentication

Bu sənəd authentication API-nin necə işlədiyini izah edir.

---

## 📁 Fayl Strukturu

```
lib/
├── data/
│   ├── model/
│   │   ├── register_request.dart      # Request modeli
│   │   └── user_response.dart         # Response modeli (AuthResponse)
│   └── services/
│       └── auth_service.dart          # API çağrıları
├── provider/
│   └── auth_provider.dart             # State management
└── pages/
    └── register/
        └── register.dart              # UI
```

---

## 🔄 İş Axını (Flow)

### 1️⃣ **Model (Data Layer)**

#### RegisterRequest - API-yə göndərilən məlumat
```dart
class RegisterRequest {
  final String fullName;
  final String email;
  final String password;

  Map<String, dynamic> toJson() => {
    "full_name": fullName,
    "email": email,
    "password": password,
  };
}
```

#### AuthResponse - API-dən gələn cavab
```dart
class AuthResponse {
  final String? token;
  final int? id;
  final String? fullName;
  final String? email;

  factory AuthResponse.fromJson(Map<String, dynamic> json) => AuthResponse(
    token: json["token"],
    id: json["id"],
    fullName: json["full_name"],
    email: json["email"],
  );
}
```

---

### 2️⃣ **Service (API Layer)**

`auth_service.dart` - API ilə əlaqə

```dart
class AuthService {
  static const String baseUrl = 'https://lafyuu.pythonanywhere.com';

  Future<AuthResponse> register(RegisterRequest request) async {
    final url = Uri.parse('$baseUrl/users/register');
    
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(request.toJson()),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return AuthResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Qeydiyyat uğursuz oldu');
    }
  }
}
```

**API Endpoint:**
- **URL:** `https://lafyuu.pythonanywhere.com/users/register`
- **Method:** POST
- **Headers:** Content-Type: application/json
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
    "token": "64a71fc3a233dbcc5a4f57103476d89be85f98cf",
    "id": 2,
    "full_name": "string",
    "email": "user@example.com"
  }
  ```

---

### 3️⃣ **Provider (State Management)**

`auth_provider.dart` - State idarəetməsi

```dart
class AuthProvider with ChangeNotifier {
  bool _isLoading = false;           // Loading state
  String? _errorMessage;              // Xəta mesajı
  AuthResponse? _user;                // İstifadəçi məlumatı
  String? _token;                     // Token

  // Register metodu
  Future<bool> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      final request = RegisterRequest(...);
      final response = await _authService.register(request);
      
      _user = response;
      _token = response.token;
      
      _isLoading = false;
      notifyListeners();
      return true; // Uğurlu
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false; // Uğursuz
    }
  }
}
```

**Provider-in işləmə prinsipi:**
1. `_isLoading = true` - Loading başlayır
2. `notifyListeners()` - UI yenilənir (CircularProgressIndicator göstərilir)
3. API çağrısı edilir
4. Cavab uğurludursa → məlumat saxlanır, `return true`
5. Xəta baş verirsə → xəta mesajı saxlanır, `return false`
6. `_isLoading = false` - Loading bitir
7. `notifyListeners()` - UI yenidən yenilənir

---

### 4️⃣ **UI (Presentation Layer)**

`register.dart` - İstifadəçi interfeysi

```dart
class _RegisterState extends State<Register> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  Future<void> _handleRegister() async {
    // Validation
    if (_nameController.text.isEmpty) {
      _showError('Adınızı daxil edin');
      return;
    }

    // Provider-ə çatırıq
    final authProvider = Provider.of<AuthProvider>(context, listen: false);

    // API çağrısı
    final success = await authProvider.register(
      fullName: _nameController.text,
      email: _emailController.text,
      password: _passwordController.text,
    );

    // Nəticəyə görə hərəkət
    if (success) {
      Navigator.push(...); // HomePage-ə keçid
    } else {
      _showError(authProvider.errorMessage);
    }
  }
}
```

**UI-da Consumer istifadəsi:**
```dart
Consumer<AuthProvider>(
  builder: (context, authProvider, child) {
    if (authProvider.isLoading) {
      return CircularProgressIndicator(); // Loading
    }
    return GlobalButton(onTap: _handleRegister);
  },
)
```

---

## 🎯 Addım-addım İzahat

### İstifadəçi qeydiyyat zamanı nə baş verir?

1. **İstifadəçi məlumat daxil edir:**
   - Ad, Email, Şifrə

2. **"Sign Up" düyməsinə basır**

3. **Validation yoxlaması:**
   - Bütün sahələr doldurulubmu?
   - Şifrələr uyğun gəlirmi?
   - Şifrə ən azı 6 simvoldur?

4. **Provider-ə çağrı:**
   ```dart
   authProvider.register(fullName, email, password)
   ```

5. **Provider → Service:**
   - `RegisterRequest` modeli yaradılır
   - `AuthService.register()` çağrılır

6. **Service → API:**
   - HTTP POST request göndərilir
   - `https://lafyuu.pythonanywhere.com/users/register`

7. **API cavabı:**
   - Uğurlu: `{token, id, full_name, email}`
   - Uğursuz: Xəta mesajı

8. **Service → Provider:**
   - Response parse edilir (`AuthResponse.fromJson`)
   - Provider-də məlumat saxlanır

9. **Provider → UI:**
   - `notifyListeners()` ilə UI yenilənir
   - Uğurlu: HomePage-ə keçid
   - Uğursuz: Xəta mesajı göstərilir

---

## 💡 Əlavə Xüsusiyyətlər

### Token Saxlanması (Gələcək üçün)
Token-i local storage-də saxlamaq üçün `shared_preferences` paketi istifadə edə bilərsiniz:

```dart
// pubspec.yaml-a əlavə edin
dependencies:
  shared_preferences: ^2.2.0

// AuthProvider-də istifadə
Future<void> _saveToken(String token) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString('auth_token', token);
}

Future<String?> _getToken() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('auth_token');
}
```

### Login API
`auth_service.dart` və `auth_provider.dart`-da login metodları da artıq hazırdır:

```dart
authProvider.login(email: 'user@example.com', password: 'password');
```

### Logout
```dart
authProvider.logout(); // User məlumatı və token silinir
```

---

## 🧪 Test Etmək

1. **Tətbiqi işə salın:**
   ```bash
   flutter run
   ```

2. **Register səhifəsinə gedin**

3. **Məlumat daxil edin:**
   - Full Name: Test User
   - Email: test@example.com
   - Password: 123456

4. **"Sign Up" düyməsinə basın**

5. **Nəticə:**
   - Uğurlu: HomePage-ə keçid + "Qeydiyyat uğurla tamamlandı! 🎉"
   - Uğursuz: Xəta mesajı (qırmızı SnackBar)

---

## 📊 Data Flow Diaqramı

```
┌─────────────┐
│   UI Layer  │  register.dart
│  (Register) │  - TextEditingController
└──────┬──────┘  - Button onTap
       │
       ↓ _handleRegister()
┌─────────────┐
│  Provider   │  auth_provider.dart
│    Layer    │  - State management
└──────┬──────┘  - Loading, Error states
       │
       ↓ register(request)
┌─────────────┐
│   Service   │  auth_service.dart
│    Layer    │  - HTTP POST
└──────┬──────┘  - JSON encode/decode
       │
       ↓ POST /users/register
┌─────────────┐
│     API     │  https://lafyuu.pythonanywhere.com
│  (Backend)  │  - Validate data
└──────┬──────┘  - Return token
       │
       ↓ Response {token, id, ...}
┌─────────────┐
│   Model     │  user_response.dart
│    Layer    │  - AuthResponse.fromJson()
└─────────────┘
```

---

## ✅ Nəticə

Bu strukturla:
- ✅ Təmiz kod (Clean Architecture)
- ✅ Ayrı-ayrı layerlər (Model, Service, Provider, UI)
- ✅ State management (Provider)
- ✅ Loading və error handling
- ✅ Validation
- ✅ Genişlənə bilən struktur (Login, Logout əlavə etmək asan)

---

## 🆘 Problemlər və Həllər

### Problem: API cavab vermir
**Həll:** İnternet bağlantınızı yoxlayın və API URL-ini yoxlayın.

### Problem: "Exception: Qeydiyyat uğursuz oldu"
**Həll:** API-nin response formatını yoxlayın. `print(response.body)` əlavə edin.

### Problem: Provider işləmir
**Həll:** `main.dart`-da `AuthProvider`-in `MultiProvider`-ə əlavə edildiyini yoxlayın.

---

**Müəllif:** AI Assistant 🤖  
**Tarix:** 2025



