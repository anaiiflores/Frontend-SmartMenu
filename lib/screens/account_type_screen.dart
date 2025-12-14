import 'package:flutter/material.dart';

class AccountTypeScreen extends StatefulWidget {
  const AccountTypeScreen({super.key});

  @override
  State<AccountTypeScreen> createState() => _AccountTypeScreenState();
}

class _AccountTypeScreenState extends State<AccountTypeScreen> {
  String selected = "individual"; // valor por defecto

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8F9F5),

      // APPBAR REDONDEADO
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(130),
        child: Container(
          decoration: const BoxDecoration(
            color: Color(0xFF00C6A7),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(40),
              bottomRight: Radius.circular(40),
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(left: 24, top: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "¿Cómo vas a usar SmartMenu?",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "Selecciona el tipo de cuenta que mejor se adapte a ti",
                    style: TextStyle(color: Colors.white70, fontSize: 15),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 22),
        child: Column(
          children: [
            const SizedBox(height: 20),

            // ---------- OPCIÓN: CUENTA INDIVIDUAL ----------
            _optionCard(
              icon: Icons.person,
              title: "Cuenta Individual",
              subtitle: "Solo para mí",
              description: const [
                "Un solo perfil de usuario",
                "Preferencias personalizadas",
                "Menús adaptados a ti",
              ],
              value: "individual",
            ),

            const SizedBox(height: 18),

            // ---------- OPCIÓN: CUENTA FAMILIAR ----------
            _optionCard(
              icon: Icons.family_restroom,
              title: "Cuenta Familiar",
              subtitle: "Para toda la familia",
              description: const [
                "Hasta 6 perfiles diferentes",
                "Preferencias individuales",
                "Plan semanal compartido",
                "Lista de compra unificada",
              ],
              value: "family",
            ),

            const Spacer(),

            // BOTÓN CONTINUAR
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00C6A7),
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                if (selected == "individual") {
                  Navigator.pushNamed(context, '/preferences');
                } else if (selected == "family") {
                  Navigator.pushNamed(context, '/personal_data');
                }
              },
              child: const Text(
                "Continuar",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // ------------------------------
  //       TARJETAS DE OPCIÓN
  // ------------------------------
  Widget _optionCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required List<String> description,
    required String value,
  }) {
    final bool isSelected = selected == value;

    return GestureDetector(
      onTap: () => setState(() => selected = value),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? const Color(0xFF00C6A7) : Colors.transparent,
            width: 2,
          ),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: const Color(0xFFE8F9F5),
                  child: Icon(icon, color: const Color(0xFF00C6A7)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: TextStyle(
                          color: Colors.grey.shade700,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  isSelected
                      ? Icons.check_circle
                      : Icons.radio_button_unchecked,
                  color: isSelected ? const Color(0xFF00C6A7) : Colors.grey,
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Lista de características
            ...description.map(
              (text) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  children: [
                    const Icon(Icons.check, size: 18, color: Color(0xFF00C6A7)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        text,
                        style: TextStyle(color: Colors.grey.shade800),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
