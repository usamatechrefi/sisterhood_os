import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/constants/app_colors.dart';
import 'core/config/app_routes.dart';
import 'features/dashboard/ui/customer_home_screen.dart';
import 'features/food/ui/food_home_screen.dart';
import 'features/food/ui/all_home_chefs_screen.dart';
import 'features/ride/ui/pick_drop_screen.dart';
import 'features/self_care/ui/self_care_screen.dart';
import 'features/buy_sell_rent/ui/buy_sell_rent_screen.dart';
import 'features/checkout/ui/checkout_screen.dart';
import 'features/events/ui/event_support_screen.dart';
import 'features/events/ui/photography_services_screen.dart';
import 'features/events/ui/photographer_portfolio_screen.dart';
import 'features/sos/ui/sos_screen.dart';
import 'features/splash/ui/splash_screen.dart';
import 'features/laundry_tailoring/ui/laundry_tailoring_screen.dart';
import 'features/laundry_tailoring/ui/tailoring/tailors_list_screen.dart';
import 'features/registration/ui/provider_registration_screen.dart';
import 'features/auth/ui/signup_screen.dart';
import 'features/auth/ui/login_screen.dart';

import 'features/laundry_tailoring/ui/tailoring/chat_screen.dart';
import 'features/laundry_tailoring/state/laundry_provider.dart';

void main() {
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sisterhood OS',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.deepPurple),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
      ),
      // Set Splash as initial route
      initialRoute: AppRoutes.splash,
      // Define all routes
      routes: {
        AppRoutes.splash: (context) => const SplashScreen(),
        AppRoutes.dashboard: (context) => const CustomerHomeScreen(),
        AppRoutes.food: (context) => const FoodHomeScreen(),
        AppRoutes.allHomeChefs: (context) => const AllHomeChefsScreen(),
        AppRoutes.ride: (context) => const PickDropScreen(),
        AppRoutes.selfCare: (context) => const SelfCareScreen(),
        AppRoutes.marketplace: (context) => const BuySellRentScreen(),
        AppRoutes.checkout: (context) => const CheckoutScreen(),
        AppRoutes.events: (context) => const EventSupportScreen(),
        AppRoutes.photographyServices: (context) => const PhotographyServicesScreen(),
        AppRoutes.photographerPortfolio: (context) => const PhotographerPortfolioScreen(),
        AppRoutes.sos: (context) => const SosScreen(),
        AppRoutes.laundryTailoring: (context) => const LaundryTailoringScreen(),
        AppRoutes.tailorsList: (context) => const TailorsListScreen(),
        AppRoutes.providerRegistration: (context) => const ProviderRegistrationScreen(),
        AppRoutes.signup: (context) => const SignupScreen(),
        AppRoutes.login: (context) => const LoginScreen(),
        AppRoutes.chat: (context) {
          final tailor = ModalRoute.of(context)!.settings.arguments as TailorModel;
          return ChatScreen(tailor: tailor);
        },
      },
    );
  }
}
