# Giftly Flutter Application - Architecture Documentation

## Table of Contents
1. [Project Overview](#project-overview)
2. [Architecture Pattern](#architecture-pattern)
3. [Project Structure](#project-structure)
4. [Core Layer](#core-layer)
5. [Features Layer](#features-layer)
6. [State Management](#state-management)
7. [Data Flow](#data-flow)
8. [Dependency Injection](#dependency-injection)
9. [Key Dependencies](#key-dependencies)
10. [Navigation](#navigation)
11. [Theming](#theming)
12. [Localization](#localization)

---

## Project Overview

**Giftly** is a Flutter-based e-commerce mobile application for printing services and customized gift products. The application allows users to browse products, manage favorites, handle shopping cart operations, process orders, and manage their profiles.

### Key Features:
- User authentication (Login, Register, Password Recovery)
- Product browsing and search
- Category-based product filtering
- Shopping cart management
- Order tracking and management
- User profile and address management
- Favorites/Wishlist functionality
- Multi-language support (Arabic)

---

## Architecture Pattern

The project follows **Clean Architecture** principles combined with **Feature-First** organization, ensuring:
- **Separation of Concerns**: Clear distinction between business logic, data, and presentation layers
- **Testability**: Each layer can be tested independently
- **Maintainability**: Easy to modify and extend
- **Scalability**: New features can be added without affecting existing code

### Architecture Layers:

```
┌─────────────────────────────────────────┐
│        Presentation Layer               │
│    (Screens, Widgets, Cubits)           │
└─────────────────────────────────────────┘
                  ↓
┌─────────────────────────────────────────┐
│          Domain Layer                   │
│  (Entities, Use Cases, Repositories)    │
└─────────────────────────────────────────┘
                  ↓
┌─────────────────────────────────────────┐
│           Data Layer                    │
│   (Models, Data Sources, Repository     │
│          Implementations)               │
└─────────────────────────────────────────┘
```

---

## Project Structure

```
lib/
├── core/                          # Core functionality shared across features
│   ├── base_use_case/            # Base use case abstraction
│   ├── error/                    # Error handling (Failure, Exception)
│   ├── network/                  # API constants and network configuration
│   ├── services/                 # Service locator (Dependency Injection)
│   ├── theme/                    # App theming configuration
│   └── utils/                    # Utilities (colors, strings, helpers)
│       ├── app_color.dart
│       ├── app_string.dart
│       ├── bloc_observe.dart
│       ├── component_in_general.dart
│       ├── constant.dart
│       ├── dio_helper.dart
│       ├── images_paths.dart
│       ├── shared_pref.dart
│       └── app_localization.dart
│
├── features/                      # Feature modules
│   ├── authentication/           # Authentication feature
│   │   ├── data/
│   │   │   ├── datasource/      # Remote data source
│   │   │   ├── model/           # Data models
│   │   │   └── repository/      # Repository implementation
│   │   ├── domain/
│   │   │   ├── base_repository/ # Repository interface
│   │   │   ├── entites/         # Business entities
│   │   │   └── usecase/         # Use cases
│   │   └── presentation/
│   │       ├── controller/      # BLoC/Cubit state management
│   │       ├── screens/         # UI screens
│   │       └── widgets/         # Reusable widgets
│   │
│   ├── home/                     # Home/Products feature
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   ├── cart/                     # Shopping cart feature
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   └── profile/                  # User profile feature
│       ├── data/
│       ├── domain/
│       └── presentation/
│
├── main.dart                      # Application entry point
└── splash_screen.dart            # Splash screen
```

---

## Core Layer

The core layer contains shared functionality used across all features.

### 1. Base Use Case

**File**: `core/base_use_case/base_use_case.dart`

Provides abstract base classes for implementing use cases:

```dart
abstract class BaseUseCase<T, Parameters> {
  Future<Either<Failure, T>> call(Parameters parameters);
}

abstract class BaseUseCaseNotEither<T, Parameters> {
  Future<T> call(Parameters parameters);
}

class NoParameters extends Equatable {
  const NoParameters();
  @override
  List<Object?> get props => [];
}
```

**Design Pattern**: Command Pattern
- Encapsulates business logic into reusable, testable units
- Returns `Either<Failure, T>` using the `dartz` package for functional error handling

### 2. Error Handling

**File**: `core/error/failure.dart`

```dart
abstract class Failure extends Equatable {
  final String message;
  const Failure(this.message);
}

class ServerFailure extends Failure {
  const ServerFailure(super.message);
}
```

**Error Flow**:
1. Network errors throw `ServerException`
2. Repository catches exceptions and converts to `Failure`
3. Use cases return `Either<Failure, SuccessData>`
4. Presentation layer handles both success and failure states

### 3. Network Layer

**Files**: 
- `core/network/api_constant.dart` - API endpoint constants
- `core/utils/dio_helper.dart` - HTTP client wrapper

**DioHelper** provides methods for:
- `getData()` - GET requests
- `postData()` - POST requests
- `putData()` - PUT requests
- `patchData()` - PATCH requests
- `deleteData()` - DELETE requests

**Features**:
- Centralized base URL configuration
- Automatic header management (Authorization, Content-Type)
- Bearer token authentication support

**Base URL**: `http://giftlyapp.runasp.net/api/`

### 4. Dependency Injection

**File**: `core/services/services_locator.dart`

Uses **GetIt** for dependency injection implementing the Service Locator pattern:

```dart
final sl = GetIt.instance;

class ServicesLocator {
  void init() {
    // Register Cubits as factories (new instance each time)
    sl.registerFactory(() => AuthCubit(...));
    sl.registerFactory(() => HomeCubit(...));
    
    // Register Use Cases as lazy singletons
    sl.registerLazySingleton(() => LoginUseCase(sl()));
    
    // Register Repositories as lazy singletons
    sl.registerLazySingleton<AuthBaseRepository>(() => AuthRepository(sl()));
    
    // Register Data Sources as lazy singletons
    sl.registerLazySingleton<AuthBaseRemoteDataSource>(() => AuthRemoteDataSource());
  }
}
```

**Registration Strategy**:
- **Factories** for Cubits (new instance per widget tree)
- **Lazy Singletons** for Use Cases, Repositories, and Data Sources

### 5. Utilities

#### Shared Preferences (`shared_pref.dart`)
Wrapper for local data persistence:
```dart
class PreferenceUtils {
  static Future<void> init();
  static String getString(String key);
  static Future<bool> setString(String key, String value);
  static bool getBool(String key);
  static Future<bool> setBool(String key, bool value);
}
```

**Stored Data**:
- User authentication token
- Onboarding completion status
- User preferences

#### Constants (`constant.dart`)
- Global variables (token, onBoarding status)
- Navigation helper functions
- Custom toast/snackbar implementations
- Onboarding data models

---

## Features Layer

Each feature follows the same three-layer structure:

### Feature: Authentication

**Screens**:
1. `on_Boarding_screen.dart` - App introduction
2. `welcome_screen.dart` - Initial landing
3. `login_screen.dart` - User login
4. `register_screen.dart` - User registration
5. `forget_your_password_screen.dart` - Password recovery initiation
6. `verification_code_screen.dart` - Email verification
7. `create_anew_password_screen.dart` - Password reset

**Use Cases**:
- `LoginUseCase`
- `RegisterUseCase`
- `ForgetPasswordUseCase`
- `VerifyCodeUseCase`
- `ResendCodeUseCase`
- `ResetPasswordUseCase`

**Main Entity**: `UserDataEntity`

**State Management**: `AuthCubit`
- Manages password visibility toggle
- Handles login/register operations
- Manages authentication flow states

### Feature: Home

**Screens**:
1. `home_screen.dart` - Main product listing
2. `products_category_screen.dart` - Category-specific products
3. `products_details_screen.dart` - Product details
4. `search_screen.dart` - Product search
5. `filter_screen.dart` - Advanced filtering
6. `result_screen.dart` - Search/filter results
7. `favorites_screen.dart` - User favorites
8. `favorites_empty_screen.dart` - Empty favorites state
9. `merchant_screen.dart` - Merchant/seller profile
10. `review_screen.dart` - Product reviews
11. `bottom_nav_screen.dart` - Main navigation

**Use Cases**:
- `GetAllCategoryUseCase` - Fetch all categories
- `GetCategoryByIdUseCase` - Fetch specific category
- `GetAllProductUseCase` - Fetch all products
- `GetProductByIdUseCase` - Fetch product details
- `SearchByNameUseCase` - Search products by name
- `FilterSearchUseCase` - Advanced product filtering
- `AddFavouriteUseCase` - Add product to favorites
- `DeleteFavouriteUseCase` - Remove from favorites
- `GetAllProductFavouritesUseCase` - Fetch user favorites
- `GetUserWithHisProductsUseCase` - Fetch merchant products
- `GetAllColorsUseCase` - Fetch available colors
- `GetAllSizesUseCase` - Fetch available sizes

**Main Entities**:
- `ProductEntity` - Product information
- `CategoryByIdEntity` - Category details
- `ProductByIdEntity` - Detailed product
- `ColorSizeEntity` - Product variants

**State Management**: `HomeCubit`
- Bottom navigation management (4 tabs: Home, Favorites, Cart, Profile)
- Product listing and filtering
- Favorites management
- Search functionality
- Category selection
- Quantity management for cart

**Data Source**: `HomeRemoteDataSource`
- Implements `HomeBaseRemoteDataSource` interface
- Handles all HTTP requests for home feature
- Maps JSON responses to domain models

### Feature: Cart

**Screens**:
1. `shopping_cart_screen.dart` - Cart items view
2. `shopping_cart_empty_screen.dart` - Empty cart state
3. `cart_details_screen.dart` - Checkout details
4. `payment_screen.dart` - Payment method selection
5. `confirm_payment_screen.dart` - Payment confirmation
6. `payment_successfully_screen.dart` - Success feedback

**Use Cases**:
- `GetCartUseCase` - Fetch cart items
- `AddProductToCartUseCase` - Add item to cart
- `DeleteItemFromCartUseCase` - Remove item
- `IncreaseItemInCartUseCase` - Increase quantity
- `DecreaseItemInCartUseCase` - Decrease quantity
- `GetAllShippingCostUseCase` - Fetch shipping options
- `ChooseShippingCartUseCase` - Select shipping method
- `CreateOrderUseCase` - Place order

**Main Entity**: `CartEntity`

**State Management**: `CartCubit`

### Feature: Profile

**Screens**:
1. `profile_screen.dart` - User profile dashboard
2. `account_settings_screen.dart` - Account settings
3. `my_order_screen.dart` - Order history
4. `order_tracking_screen.dart` - Track order status
5. `order_empty_screen.dart` - Empty orders state
6. `canceled_screen.dart` - Canceled orders
7. `under_review_tabBar_screen.dart` - Pending orders
8. `delivery_address_screen.dart` - Saved addresses
9. `add_or_edit_address_screen.dart` - Address management
10. `notifications_screen.dart` - User notifications
11. `privacy_policy_screen.dart` - Privacy policy

**Use Cases**:
- `GetUserUseCase` - Fetch user profile
- `UpdateUserUseCase` - Update profile
- `AddProfilePhotoUseCase` - Upload profile photo
- `ChangePasswordUseCase` - Change password
- `LogOutUseCase` - User logout
- `AddAddressUseCase` - Add new address
- `EditAddressUseCase` - Edit existing address
- `GetUserAddressesUseCase` - Fetch all addresses
- `GetAddressUseCase` - Fetch specific address
- `GetAllOrdersUseCase` - Fetch order history
- `GetSpecificOrderUseCase` - Fetch order details
- `CancelOrderUseCase` - Cancel order
- `ReOrderUseCase` - Reorder previous order

**State Management**: `ProfileCubit`

---

## State Management

### BLoC/Cubit Pattern

The application uses **Flutter BLoC** (specifically Cubit) for state management.

**Structure**:
```dart
class HomeCubit extends Cubit<HomeState> {
  // Dependencies injected via constructor
  HomeCubit(this.getAllProductUseCase, ...) : super(HomeInitial());
  
  // Static getter for easy access
  static HomeCubit get(context) => BlocProvider.of(context);
  
  // Use case instances
  GetAllProductUseCase getAllProductUseCase;
  
  // State variables
  List<ProductEntity> products = [];
  
  // Methods that emit states
  Future<void> getAllProducts() async {
    emit(GetAllProductsLoadingState());
    final data = await getAllProductUseCase(NoParameters());
    data.fold(
      (failure) => emit(GetAllProductsErrorState(failure.message)),
      (products) {
        this.products = products;
        emit(GetAllProductsSuccessState(products));
      }
    );
  }
}
```

**State Files Structure**:
Each Cubit has a corresponding state file with multiple state classes:
```dart
part of 'home_cubit.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}
class GetAllProductsLoadingState extends HomeState {}
class GetAllProductsSuccessState extends HomeState {
  final List<ProductEntity> products;
  GetAllProductsSuccessState(this.products);
}
class GetAllProductsErrorState extends HomeState {
  final String message;
  GetAllProductsErrorState(this.message);
}
```

**BLoC Observer**:
The application uses a custom BLoC observer for debugging:
```dart
class MyBlocObserver extends BlocObserver {
  // Logs state changes, events, and errors
}
```

Registered in `main.dart`:
```dart
Bloc.observer = MyBlocObserver();
```

---

## Data Flow

### Complete Flow Example: Fetching Products

1. **UI Layer** - User opens home screen
   ```dart
   BlocProvider(
     create: (context) => sl<HomeCubit>()..getAllProducts(),
     child: HomeScreen(),
   )
   ```

2. **Cubit Layer** - Emits loading state and calls use case
   ```dart
   Future<void> getAllProducts() async {
     emit(GetAllProductsLoadingState());
     final data = await getAllProductUseCase(NoParameters());
     ...
   }
   ```

3. **Use Case Layer** - Executes business logic
   ```dart
   class GetAllProductUseCase extends BaseUseCase<List<ProductEntity>, NoParameters> {
     Future<Either<Failure, List<ProductEntity>>> call(NoParameters parameters) {
       return homeBaseRepository.getAllProducts();
     }
   }
   ```

4. **Repository Layer** - Coordinates data sources
   ```dart
   class HomeRepository extends HomeBaseRepository {
     Future<Either<Failure, List<ProductEntity>>> getAllProducts() async {
       try {
         final result = await homeBaseRemoteDataSource.getAllProducts();
         return Right(result);
       } on ServerException catch (failure) {
         return Left(ServerFailure(failure.errorMessageModel.message));
       }
     }
   }
   ```

5. **Data Source Layer** - Makes API call
   ```dart
   class HomeRemoteDataSource extends HomeBaseRemoteDataSource {
     Future<List<ProductModel>> getAllProducts() async {
       final response = await DioHelper.getData(
         bearerToken: token,
         url: ApiConstant.getAllProducts,
       );
       return (response.data as List)
         .map((e) => ProductModel.fromJson(e))
         .toList();
     }
   }
   ```

6. **UI Layer** - Rebuilds based on state
   ```dart
   BlocBuilder<HomeCubit, HomeState>(
     builder: (context, state) {
       if (state is GetAllProductsLoadingState) {
         return LoadingWidget();
       } else if (state is GetAllProductsSuccessState) {
         return ProductsListView(products: state.products);
       } else if (state is GetAllProductsErrorState) {
         return ErrorWidget(message: state.message);
       }
       return EmptyWidget();
     },
   )
   ```

---

## Dependency Injection

### GetIt Service Locator

**Initialization** (`main.dart`):
```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DioHelper.init();
  ServicesLocator().init();  // Initialize DI
  await PreferenceUtils.init();
  runApp(MyApp());
}
```

**Usage in Widgets**:
```dart
BlocProvider(
  create: (context) => sl<HomeCubit>(),  // Retrieve from service locator
  child: HomeScreen(),
)
```

**Dependency Graph**:
```
HomeCubit
  ├─ GetAllProductUseCase
  │    └─ HomeBaseRepository
  │          └─ HomeBaseRemoteDataSource
  ├─ GetCategoryByIdUseCase
  │    └─ HomeBaseRepository
  └─ ... (other use cases)
```

---

## Key Dependencies

### Production Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| `flutter_bloc` | ^8.1.3 | State management |
| `get_it` | ^7.6.0 | Dependency injection |
| `dio` | latest | HTTP client |
| `dartz` | latest | Functional programming (Either) |
| `equatable` | latest | Value equality |
| `flutter_screenutil` | latest | Responsive UI |
| `google_fonts` | latest | Custom fonts |
| `cached_network_image` | ^3.2.3 | Image caching |
| `shimmer` | ^3.0.0 | Loading skeletons |
| `skeletonizer` | ^1.4.2 | Skeleton screens |
| `firebase_core` | latest | Firebase initialization |
| `firebase_auth` | latest | Firebase authentication |
| `firebase_messaging` | latest | Push notifications |
| `google_sign_in` | latest | Google authentication |
| `sign_in_with_apple` | latest | Apple authentication |
| `shared_preferences` | ^2.5.3 | Local storage |
| `image_picker` | ^1.1.2 | Image selection |
| `file_picker` | ^8.1.4 | File selection |
| `url_launcher` | ^6.3.1 | Launch URLs |
| `fluttertoast` | ^9.0.0 | Toast notifications |
| `intl` | ^0.19.0 | Internationalization |
| `pinput` | latest | OTP input |
| `readmore` | latest | Expandable text |
| `curved_navigation_bar` | latest | Bottom navigation |
| `stylish_bottom_bar` | ^1.1.0 | Stylish bottom bar |
| `carousel_slider` | ^5.0.0 | Image carousel |
| `smooth_page_indicator` | ^1.1.0 | Page indicators |
| `country_code_picker` | ^3.0.0 | Country selection |

### Development Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| `flutter_test` | SDK | Testing framework |
| `flutter_launcher_icons` | ^0.14.1 | App icon generation |

---

## Navigation

### Navigation Strategy

The app uses Flutter's built-in `Navigator` with custom helper functions:

**Helper Functions** (`constant.dart`):
```dart
// Push new screen
void navigateTo(context, widget) => 
  Navigator.push(context, MaterialPageRoute(builder: (context) => widget));

// Push and remove all previous routes
void navigateAndRemove(context, widget) => 
  Navigator.pushAndRemoveUntil(
    context, 
    MaterialPageRoute(builder: (context) => widget), 
    (route) => false
  );

// Replace current route
void navigateAndReplacement(context, widget) => 
  Navigator.pushReplacement(
    context, 
    MaterialPageRoute(builder: (context) => widget)
  );
```

### Bottom Navigation

Managed by `HomeCubit`:
```dart
int currentIndex = 0;
List<Widget> screen = [
  HomeScreen(),
  token == '' ? LoginScreen() : FavoritesScreen(),
  token == '' ? LoginScreen() : ShoppingCartScreen(),
  token == '' ? LoginScreen() : ProfileScreen()
];

void changeBottom(int index) {
  currentIndex = index;
  emit(ChangeBottomNavState());
}
```

**Authentication Guard**: Unauthenticated users see `LoginScreen` for protected tabs.

---

## Theming

### Theme Configuration

**File**: `core/theme/light_theme.dart`

**Material Version**: Material 2 (`useMaterial3: false`)

**Primary Colors**:
- Primary: `#80172B` (Deep Red)
- Secondary Color defined in `AppColors`
- Scaffold Background: White

**Typography**:
- **Primary Font**: Almarai (Arabic support)
- **Secondary Font**: Poppins, Inter
- **Google Fonts** integration

**Text Styles**:
```dart
textTheme: TextTheme(
  bodyMedium: GoogleFonts.almarai(fontSize: 19, fontWeight: FontWeight.bold),
  bodySmall: GoogleFonts.almarai(fontSize: 18, fontWeight: FontWeight.bold),
  bodyLarge: GoogleFonts.almarai(fontSize: 15, fontWeight: FontWeight.w400),
  labelSmall: GoogleFonts.almarai(fontSize: 14, fontWeight: FontWeight.w400),
  labelMedium: GoogleFonts.almarai(fontSize: 12, fontWeight: FontWeight.w500),
  // ... more styles
)
```

**Button Theme**:
```dart
elevatedButtonTheme: ElevatedButtonThemeData(
  style: ButtonStyle(
    backgroundColor: MaterialStateProperty.resolveWith((states) {
      return AppColors.primaryColor;
    }),
    foregroundColor: MaterialStateProperty.resolveWith((states) {
      return AppColors.whiteColor;
    }),
    shape: MaterialStateProperty.resolveWith((_) {
      return RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.r),
      );
    }),
  ),
)
```

**Bottom Navigation Theme**:
- Selected color: Primary color
- Unselected color: Secondary color
- Font: Almarai 12sp

---

## Localization

### Current Setup

**Language**: Arabic (ar)
**Locale Configuration** (`main.dart`):
```dart
MaterialApp(
  locale: Locale('ar'),
  supportedLocales: [Locale('ar')],
  localizationsDelegates: [
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  // ...
)
```

**Assets**:
- Localization files stored in `assets/locale/`

**String Management**:
- `app_string.dart` contains hardcoded strings
- `app_localization.dart` handles localization logic

---

## Application Initialization Flow

### Main Entry Point

```dart
void main() async {
  // 1. Initialize Flutter binding
  final binding = WidgetsFlutterBinding.ensureInitialized();
  
  // 2. Initialize Dio HTTP client
  await DioHelper.init();
  
  // 3. Setup dependency injection
  ServicesLocator().init();
  
  // 4. Initialize shared preferences
  await PreferenceUtils.init();
  
  // 5. Setup BLoC observer for debugging
  Bloc.observer = MyBlocObserver();
  
  // 6. Ensure screen size for responsive design
  await ScreenUtil.ensureScreenSize();
  
  // 7. Lock device orientation to portrait
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitDown,
    DeviceOrientation.portraitUp
  ]);
  
  // 8. Configure status bar
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarBrightness: Brightness.light,
    statusBarIconBrightness: Brightness.dark,
  ));
  
  // 9. Retrieve stored token and onboarding status
  token = PreferenceUtils.getString(SharedKeys.token);
  onBoarding = PreferenceUtils.getBool(SharedKeys.onBoarding);
  
  // 10. Determine initial route
  Widget widget;
  if (onBoarding == false) {
    widget = OnBoardingScreen();
  } else if (token == '') {
    widget = WelcomeScreen();
  } else {
    widget = BottomNavScreen(currentIndex: 0);
  }
  
  // 11. Run app
  runApp(MyApp(widgetStart: widget));
}
```

### Initial Route Logic

1. **First Launch** (`onBoarding == false`):
   - Show `OnBoardingScreen`
   - User sees app introduction

2. **Subsequent Launches, Not Authenticated** (`token == ''`):
   - Show `WelcomeScreen`
   - User can login or register

3. **Authenticated** (`token` exists):
   - Show `BottomNavScreen`
   - User accesses main app features

---

## API Integration

### Base URL
```
http://giftlyapp.runasp.net/api/
```

### Authentication Flow

1. **Register**: `POST /Accountt/register`
2. **Login**: `POST /Accountt/login`
3. **Forget Password**: `POST /Accountt/forgetpassword`
4. **Verify Code**: `POST /Accountt/VerifyCode`
5. **Resend Code**: `POST /Accountt/ResendCode`
6. **Reset Password**: `POST /Accountt/ResetPassword`

**Token Storage**:
- Received in login/register response
- Stored in `SharedPreferences` with key `SharedKeys.token`
- Included as Bearer token in subsequent requests

### API Request/Response Handling

**Request**:
```dart
final response = await DioHelper.postData(
  token: token,
  url: ApiConstant.login,
  query: {
    "emailOrUserName": emailOrUserName,
    "password": password
  },
);
```

**Response Parsing**:
```dart
factory ProductModel.fromJson(Map<String, dynamic> json) {
  return ProductModel(
    id: json['id'] ?? json['productId'],
    name: json['name'],
    totalPrice: json['totalPrice'] ?? json['price'],
    photoUrl: json['photoURL'] ?? json['photoUrl'] ?? json['photo'],
    // ... other fields
  );
}
```

**Error Handling**:
```dart
try {
  final response = await DioHelper.getData(...);
  return (response.data as List)
    .map((e) => ProductModel.fromJson(e))
    .toList();
} on DioException catch (error) {
  throw ServerException(
    errorMessageModel: ErrorMessageModel.fromJson(error.response!.data)
  );
}
```

---

## Widget Structure

### Screen Composition Pattern

Typical screen structure:
```
Screen (StatefulWidget/StatelessWidget)
  └─ BlocProvider (if needed)
       └─ Scaffold
            ├─ AppBar
            ├─ Body
            │    └─ BlocBuilder/BlocConsumer
            │         ├─ LoadingState → Shimmer/Skeleton
            │         ├─ SuccessState → Content Widgets
            │         └─ ErrorState → Error Widget
            └─ BottomNavigationBar (if applicable)
```

### Responsive Design

Uses `flutter_screenutil`:
```dart
ScreenUtilInit(
  designSize: const Size(375, 812),  // iPhone X dimensions
  minTextAdapt: true,
  splitScreenMode: true,
  builder: (context, child) {
    return MaterialApp(...);
  }
)
```

**Usage**:
```dart
Container(
  height: 200.h,   // Responsive height
  width: 100.w,    // Responsive width
  padding: EdgeInsets.all(16.r),  // Responsive padding
);

Text(
  'Hello',
  style: TextStyle(fontSize: 18.sp),  // Responsive font size
);
```

---

## Best Practices Implemented

### 1. Separation of Concerns
- Clear separation between presentation, business, and data layers
- Each layer has well-defined responsibilities

### 2. Dependency Inversion Principle
- High-level modules don't depend on low-level modules
- Both depend on abstractions (base repositories, base use cases)

### 3. Single Responsibility Principle
- Each use case handles one specific business operation
- Each cubit manages state for one feature

### 4. Functional Error Handling
- Uses `Either<Failure, Success>` pattern
- Avoids throwing exceptions in business logic
- Predictable error handling flow

### 5. Immutable Entities
- Domain entities extend `Equatable`
- Entities are immutable (final fields)
- Value-based equality

### 6. Repository Pattern
- Abstract repository interfaces in domain layer
- Concrete implementations in data layer
- Easy to swap data sources (e.g., network to local cache)

### 7. Use Case Pattern
- Encapsulates single business operation
- Reusable across different parts of the app
- Easy to test in isolation

---

## Testing Strategy

### Testable Architecture

The clean architecture setup facilitates:

1. **Unit Tests**:
   - Test use cases in isolation
   - Mock repository dependencies
   - Test business logic without UI

2. **Widget Tests**:
   - Test individual widgets
   - Mock cubits/blocs
   - Verify UI behavior

3. **Integration Tests**:
   - Test complete user flows
   - Test repository ↔ data source interaction

### Mock Strategy

Example using mockito:
```dart
class MockHomeRepository extends Mock implements HomeBaseRepository {}

void main() {
  late GetAllProductUseCase useCase;
  late MockHomeRepository mockRepository;
  
  setUp(() {
    mockRepository = MockHomeRepository();
    useCase = GetAllProductUseCase(mockRepository);
  });
  
  test('should return products when repository call is successful', () async {
    // Arrange
    when(mockRepository.getAllProducts())
      .thenAnswer((_) async => Right([tProductEntity]));
    
    // Act
    final result = await useCase(NoParameters());
    
    // Assert
    expect(result, Right([tProductEntity]));
    verify(mockRepository.getAllProducts());
  });
}
```

---

## Future Enhancements

### Recommended Improvements

1. **Multi-language Support**:
   - Implement English localization
   - Use `flutter_localizations` more extensively

2. **Offline Support**:
   - Add local database layer (Hive/SQLite)
   - Implement caching strategy
   - Sync mechanism

3. **Enhanced Error Handling**:
   - Network-specific failures
   - Cache failures
   - Retry mechanisms

4. **Performance Optimization**:
   - Implement pagination for product lists
   - Optimize image loading
   - Lazy loading for screens

5. **Security**:
   - Implement token refresh mechanism
   - Secure storage for sensitive data
   - Certificate pinning

6. **Analytics**:
   - Firebase Analytics integration
   - User behavior tracking
   - Crash reporting

7. **Testing**:
   - Add comprehensive unit tests
   - Integration tests for critical flows
   - Widget tests for complex UI

---

## Conclusion

The Giftly application demonstrates a well-structured Flutter project following clean architecture principles. The codebase is modular, testable, and maintainable, with clear separation between layers. The use of modern Flutter packages and patterns ensures scalability and developer productivity.

**Key Strengths**:
- ✅ Clean Architecture implementation
- ✅ Consistent code organization
- ✅ Feature-based structure
- ✅ Proper state management with BLoC
- ✅ Dependency injection setup
- ✅ Functional error handling

**Areas for Growth**:
- 📈 Comprehensive testing coverage
- 📈 Offline-first architecture
- 📈 Multi-language support
- 📈 Performance optimization
- 📈 Documentation expansion

---

**Document Version**: 1.0  
**Last Updated**: December 2024  
**Author**: Generated from codebase analysis
