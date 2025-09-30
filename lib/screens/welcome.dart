import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shopping_app/routes.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'app_title',
          style: GoogleFonts.suwannaphum(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ).tr(),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              //* Two images in a row
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  //* Local image
                  Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        'assets/images/hat.png',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.grey[300],
                            child: Icon(Icons.image, size: 80),
                          );
                        },
                      ),
                    ),
                  ),
                  SizedBox(width: 20),
                  //* Online image
                  Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        'https://placehold.co/400x400/png',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.grey[300],
                            child: Icon(Icons.image, size: 80),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 40),
              //* Welcome text
              Text(
                'welcome',
                style: GoogleFonts.suwannaphum(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[800],
                ),
                textAlign: TextAlign.center,
              ).tr(),
              SizedBox(height: 10),
              Text(
                'welcome_subtitle',
                style: GoogleFonts.suwannaphum(
                  fontSize: 16,
                  color: Colors.grey[700],
                ),
                textAlign: TextAlign.center,
              ).tr(),
              SizedBox(height: 50),
              //* Sign Up button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, AppRoutes.signup);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    'sign_up',
                    style: GoogleFonts.suwannaphum(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ).tr(),
                ),
              ),
              SizedBox(height: 15),
              //* Sign In button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, AppRoutes.signin);
                  },
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.blue, width: 2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    'sign_in',
                    style: GoogleFonts.suwannaphum(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ).tr(),
                ),
              ),
              //* Language Switcher
              SizedBox(height: 30),
              DropdownButton<Locale>(
                value: context.locale,
                icon: Icon(Icons.language, color: Colors.blue),
                underline: SizedBox(),
                onChanged: (Locale? newLocale) {
                  if (newLocale != null) {
                    context.setLocale(newLocale);
                  }
                },
                items: [
                  DropdownMenuItem(
                    value: Locale('en', 'US'),
                    child: Text('English ', style: GoogleFonts.suwannaphum()),
                  ),
                  DropdownMenuItem(
                    value: Locale('ar', 'EG'),
                    child: Text('العربية', style: GoogleFonts.suwannaphum()),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
