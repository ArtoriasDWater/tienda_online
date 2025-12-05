import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductScreen extends StatelessWidget {
  final VoidCallback onThemeToggle;
  final bool isDarkMode;

  const ProductScreen({
    super.key,
    required this.onThemeToggle,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    //1. Obtener el tema del contexto
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final textStyle = theme.textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Detalle del producto',
          style: TextStyle(
            color: colors.primary,
            fontFamily: GoogleFonts.roboto().fontFamily,
          ),
        ),
        actions: [
          IconButton(
            onPressed: onThemeToggle,
            icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
          ),
        ],
        backgroundColor: colors.secondaryContainer,
      ),
      body: Center(
        child: Column(
          children: [
            Text(
              'Nintendo Switch',
              style: textStyle.displayMedium,
              textAlign: TextAlign.left,
            ),
            Text(
              'Una consola de videojuegos híbrida desarrollada por Nintendo.',
              style: textStyle.bodyMedium,
              textAlign: TextAlign.center,
            ),
            Image(
              image: NetworkImage(
                'https://s3.us-east-2.amazonaws.com/ccp-prd-s3-uploads/2019/3/12/155c4cd3a00d8414e67f8039bf39d0247108f6ee.jpeg',
              ),
            ),
            SizedBox(height: 20),
            TextField(
              decoration: InputDecoration(
                labelText: 'Cantidad',
                prefixIcon: Icon(Icons.confirmation_number),
                alignLabelWithHint: true,
              ),
            ),
            SizedBox(height: 20),
            TextField(
              scrollPadding: EdgeInsets.all(20),
              decoration: InputDecoration(
                labelText: 'Precio',
                prefixIcon: Icon(Icons.confirmation_number),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
