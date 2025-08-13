import 'package:findoc_app/features/auth/bloc/login_bloc.dart';
import 'package:findoc_app/features/auth/screens/login_screen.dart';
import 'package:findoc_app/features/home/bloc/home_bloc.dart';
import 'package:findoc_app/features/home/repositories/photo_repository.dart';
import 'package:findoc_app/features/home/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

// lib/main.dart

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (context) => PhotoRepository(),
      child: MaterialApp(
        title: 'Findoc App',
        // --- NEW THEME DATA ---
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: Colors.grey[50], // A nice light background
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),

          // Configure AppBar theme
          appBarTheme: AppBarTheme(
            backgroundColor: Colors.deepPurple, // A strong color for the AppBar
            foregroundColor: Colors.white, // White text for titles
            elevation: 2,
            titleTextStyle: GoogleFonts.montserrat(
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          
          // Configure Button theme
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple, // Match AppBar color
              foregroundColor: Colors.white, // White text on buttons
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              textStyle: GoogleFonts.montserrat(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
        // --- END OF NEW THEME DATA ---
        initialRoute: '/login',
        onGenerateRoute: (settings) {
          // ... rest of the file is the same
          switch (settings.name) {
            case '/login':
              return MaterialPageRoute(
                builder: (_) => BlocProvider(
                  create: (context) => LoginBloc(),
                  child: const LoginScreen(),
                ),
              );
            case '/home':
              return MaterialPageRoute(
                builder: (_) => BlocProvider(
                  create: (context) => HomeBloc(
                    photoRepository: RepositoryProvider.of<PhotoRepository>(context),
                  )..add(FetchPhotos()),
                  child: const HomeScreen(),
                ),
              );
            default:
              return null;
          }
        },
      ),
    );
  }
}