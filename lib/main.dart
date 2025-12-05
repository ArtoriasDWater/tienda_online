import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:formulario/screens/producto.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDarkMode = false;

  //Funcion para alternar el tema
  void toggleTheme() {
    setState(() {
      isDarkMode = !isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    const seedColor = Colors.teal;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Diseño Pro',
      //-------------------------------------------------
      //Tema Claro
      //-------------------------------------------------
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: seedColor,
          brightness: Brightness.light,
        ),
        textTheme: GoogleFonts.montserratTextTheme(),
        //Estilo global de los imputs
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.grey.shade100,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          prefixIconColor: seedColor,
        ),
      ),
      //--------------------------------------------
      //DarK theme
      //--------------------------------------------
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: seedColor,
          brightness: Brightness.dark,
        ),
        textTheme: GoogleFonts.montserratTextTheme(ThemeData.dark().textTheme),
        //Estilo global de los imputs
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF2a2a2a),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          prefixIconColor: seedColor,
        ),
      ),
      //Interruptor cambio de tema
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      //Llamamos a nuestra pantalla pasamos los argumentos
      home: ProductScreen(onThemeToggle: toggleTheme, isDarkMode: isDarkMode),
    );
  }
}
