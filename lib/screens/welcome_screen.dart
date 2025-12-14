import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 226, 239, 230),
      body: SafeArea(
        child: SingleChildScrollView(
          // ← añade esto
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              children: [
                const SizedBox(height: 60),

                // LOGO
                Container(
                  width: 150,
                  height: 90,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: AssetImage('logobien2.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                const Text(
                  'Bienvenido a SmartMenu',
                  style: TextStyle(
                    fontSize: 34,
                    color: Colors.black87,
                    fontWeight: FontWeight.w400,
                    height: 0.99,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 12),

                const Text(
                  'Planifica tus comidas, gestiona tus recetas y simplifica tu lista de compras',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color.fromARGB(255, 65, 65, 65),
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 20),

                Padding(
                  padding: const EdgeInsets.only(
                    left: 20,
                    right: 20,
                    bottom: 60,
                  ),
                  child: Image.asset(
                    'cubiertosbien.png',
                    width: 130,
                    height: 130,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 40),

                ElevatedButton(
                  style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.resolveWith<Color>((
                      states,
                    ) {
                      if (states.contains(MaterialState.pressed)) {
                        return const Color.fromARGB(
                          255,
                          8,
                          110,
                          73,
                        ); // color más oscuro al presionar
                      }
                      return const Color.fromARGB(
                        255,
                        11,
                        153,
                        101,
                      ); // color normal
                    }),
                    padding: MaterialStateProperty.all(
                      const EdgeInsets.symmetric(vertical: 14),
                    ),
                    shape: MaterialStateProperty.all(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    minimumSize: MaterialStateProperty.all(
                      const Size(double.infinity, 50),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pushNamed(context, '/login');
                  },
                  child: const Text(
                    'Iniciar sesión',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),

                const SizedBox(height: 15),

                OutlinedButton(
                  style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.resolveWith<Color>((
                      states,
                    ) {
                      if (states.contains(MaterialState.pressed)) {
                        return const Color.fromARGB(
                          255,
                          210,
                          241,
                          229,
                        ); // verde clarito al presionar
                      }
                      return const Color.fromARGB(
                        255,
                        255,
                        255,
                        255,
                      ); // color normal
                    }),
                    side: MaterialStateProperty.all(
                      const BorderSide(
                        color: Color.fromARGB(255, 11, 153, 101),
                        width: 2,
                      ),
                    ),
                    padding: MaterialStateProperty.all(
                      const EdgeInsets.symmetric(vertical: 14),
                    ),
                    shape: MaterialStateProperty.all(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    minimumSize: MaterialStateProperty.all(
                      const Size(double.infinity, 50),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pushNamed(context, '/register');
                  },
                  child: const Text(
                    'Registrarse',
                    style: TextStyle(
                      color: Color.fromARGB(255, 11, 153, 101),
                      fontSize: 16,
                    ),
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
