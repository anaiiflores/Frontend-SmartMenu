import 'package:flutter/material.dart';
import 'plan_screen.dart';
import 'search_recipe_screen.dart';
import 'shop_screen.dart';
import 'settings_screen.dart';

class IndividualHomeScreen extends StatefulWidget {
  const IndividualHomeScreen({super.key});

  @override
  State<IndividualHomeScreen> createState() => _IndividualHomeScreenState();
}

class _IndividualHomeScreenState extends State<IndividualHomeScreen> {
  int _selectedIndex = 0;

  List<Widget> get _pages => [
    _buildHomePage(), // Inicio
    const PlanScreen(), // Plan
    const SearchRecipeScreen(), // Recetas
    const ShopScreen(), // Compras
    const SettingsScreen(), // Ajustes
  ];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  // ===================== HOME (diseño como tus imágenes) =====================
  static Widget _buildHomePage() {
    const Color primaryGreen = Color.fromARGB(255, 11, 153, 101);
    const Color screenBg = Color(0xFFEFF7F5);
    const Color textGrey = Color(0xFF5A5565);
    const Color lineGrey = Color(0xFFE9E9EE);

    // Datos demo
    const String userName = "María";
    const String dateText = "Lunes, 20 de Octubre";

    const int caloriesConsumed = 720;
    const int caloriesGoal = 2100;
    final int caloriesRemaining = caloriesGoal - caloriesConsumed;
    final double progress = caloriesConsumed / caloriesGoal;

    Widget sectionTitle(String t) => Padding(
      padding: const EdgeInsets.only(top: 18),
      child: Text(
        t,
        style: const TextStyle(
          fontSize: 15.5,
          fontWeight: FontWeight.w600,
          color: Color(0xFF1A1A1A),
        ),
      ),
    );

    Widget smallLink(String t, {VoidCallback? onTap}) => InkWell(
      onTap: onTap,
      child: Text(
        t,
        style: const TextStyle(
          fontSize: 13.5,
          fontWeight: FontWeight.w500,
          color: primaryGreen,
        ),
      ),
    );

    return Scaffold(
      backgroundColor: screenBg,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ================= Header verde =================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
              decoration: const BoxDecoration(
                color: primaryGreen,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(26),
                  bottomRight: Radius.circular(26),
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            "Hola, María 👋",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 26,
                              fontWeight: FontWeight.w700,
                              height: 1.1,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            "Lunes, 20 de Octubre",
                            style: TextStyle(
                              color: Color.fromARGB(190, 255, 255, 255),
                              fontSize: 13.5,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: const Center(
                        child: Text("👩", style: TextStyle(fontSize: 20)),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ================= Contenido =================
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --------- Calorías de hoy (card) ----------
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: const [
                        BoxShadow(
                          color: Color.fromARGB(18, 0, 0, 0),
                          blurRadius: 12,
                          offset: Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Calorías de hoy",
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w500,
                            color: textGrey,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // izquierda: números
                            Expanded(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    "$caloriesConsumed",
                                    style: const TextStyle(
                                      fontSize: 30,
                                      fontWeight: FontWeight.w700,
                                      color: primaryGreen,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 4),
                                    child: Text(
                                      "/ $caloriesGoal kcal",
                                      style: const TextStyle(
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w400,
                                        color: textGrey,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // derecha: icono + restantes
                            Column(
                              children: [
                                Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFEAF7F2),
                                    borderRadius: BorderRadius.circular(22),
                                  ),
                                  child: const Center(
                                    child: Icon(
                                      Icons.local_fire_department_rounded,
                                      color: primaryGreen,
                                      size: 22,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  "$caloriesRemaining restantes",
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w400,
                                    color: textGrey,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),

                        // barra de progreso
                        ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: LinearProgressIndicator(
                            value: progress.clamp(0, 1),
                            minHeight: 10,
                            backgroundColor: const Color(0xFFE9E9EE),
                            valueColor: const AlwaysStoppedAnimation(
                              primaryGreen,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Center(
                          child: Text(
                            "${(progress * 100).toInt()}% del objetivo diario",
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w400,
                              color: textGrey,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // --------- Tu próxima comida ----------
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      sectionTitle("Tu próxima comida"),
                      Padding(
                        padding: const EdgeInsets.only(top: 18),
                        child: smallLink("Ver plan completo", onTap: () {}),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F6FF),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: const Color(0xFFCFE0FF),
                        width: 2,
                      ),
                    ),
                    child: Row(
                      children: [
                        // icono comida (placeholder)
                        Container(
                          width: 46,
                          height: 46,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Center(
                            child: Text("🥤", style: TextStyle(fontSize: 22)),
                          ),
                        ),
                        const SizedBox(width: 12),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: const [
                                  // tag
                                  DecoratedBox(
                                    decoration: BoxDecoration(
                                      color: Color(0xFF2F73FF),
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(999),
                                      ),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 4,
                                      ),
                                      child: Text(
                                        "Snack",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Icon(
                                    Icons.access_time,
                                    size: 16,
                                    color: textGrey,
                                  ),
                                  SizedBox(width: 6),
                                  Text(
                                    "11:00",
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w400,
                                      color: textGrey,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                "Smoothie de frutas",
                                style: TextStyle(
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF1A1A1A),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: const [
                                  Icon(
                                    Icons.local_fire_department_rounded,
                                    size: 16,
                                    color: Color(0xFFFF8A00),
                                  ),
                                  SizedBox(width: 6),
                                  Text(
                                    "180 kcal",
                                    style: TextStyle(
                                      fontSize: 12.8,
                                      fontWeight: FontWeight.w400,
                                      color: textGrey,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        // botón ojo
                        Container(
                          width: 46,
                          height: 46,
                          decoration: BoxDecoration(
                            color: const Color(0xFF2F73FF),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(
                            Icons.remove_red_eye_rounded,
                            color: Colors.white,
                            size: 22,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // --------- Siguientes comidas ----------
                  sectionTitle("Siguientes comidas de hoy"),
                  const SizedBox(height: 10),

                  _mealRowCard(
                    icon: "🥗",
                    title: "Ensalada César",
                    tag: "Comida",
                    time: "14:00",
                    kcal: "320",
                  ),
                  const SizedBox(height: 10),
                  _mealRowCard(
                    icon: "☕",
                    title: "Café con leche",
                    tag: "Snack",
                    time: "16:30",
                    kcal: "120",
                  ),
                  const SizedBox(height: 10),
                  _mealRowCard(
                    icon: "🍝",
                    title: "Pasta al pesto",
                    tag: "Cena",
                    time: "20:30",
                    kcal: "600",
                  ),

                  // --------- Inspiración ----------
                  const SizedBox(height: 18),
                  const Text(
                    "¿Buscas inspiración?",
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1A1A1A),
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Descubre nuevas recetas para añadir a tu plan",
                    style: TextStyle(
                      fontSize: 12.8,
                      fontWeight: FontWeight.w400,
                      color: textGrey,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // card morada
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFF7C3AED), Color(0xFF6D28D9)],
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: Color.fromARGB(22, 0, 0, 0),
                          blurRadius: 14,
                          offset: Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 46,
                              height: 46,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.18),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: const Icon(
                                Icons.camera_alt_rounded,
                                color: Colors.white,
                                size: 22,
                              ),
                            ),
                            const SizedBox(width: 12),
                            const Expanded(
                              child: Text(
                                "Foto de tu nevera",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          "La IA te sugiere recetas\ncon lo que tienes disponible",
                          style: TextStyle(
                            color: Color.fromARGB(220, 255, 255, 255),
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(height: 14),
                        ElevatedButton.icon(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 12,
                            ),
                          ),
                          icon: const Icon(
                            Icons.photo_camera_rounded,
                            color: Color(0xFF6D28D9),
                          ),
                          label: const Text(
                            "Abrir cámara",
                            style: TextStyle(
                              color: Color(0xFF6D28D9),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  // buscar recetas (card borde verde)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: const Color(0xFFBFEBDD),
                        width: 2,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 46,
                          height: 46,
                          decoration: BoxDecoration(
                            color: const Color(0xFFEAF7F2),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(
                            Icons.search_rounded,
                            color: primaryGreen,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Buscar recetas",
                                style: TextStyle(
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF1A1A1A),
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                "Por nombre o ingrediente",
                                style: TextStyle(
                                  fontSize: 12.8,
                                  fontWeight: FontWeight.w400,
                                  color: textGrey,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.chevron_right_rounded,
                          color: primaryGreen,
                          size: 26,
                        ),
                      ],
                    ),
                  ),

                  // --------- Lo que has comido ----------
                  sectionTitle("Lo que has comido hoy"),
                  const SizedBox(height: 10),

                  // item comido
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: lineGrey, width: 1.2),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 46,
                          height: 46,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF3FBF7),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Center(
                            child: Text("🥑", style: TextStyle(fontSize: 22)),
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Tostadas con\naguacate",
                                style: TextStyle(
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF1A1A1A),
                                  height: 1.1,
                                ),
                              ),
                              SizedBox(height: 6),
                              Text(
                                "08:30",
                                style: TextStyle(
                                  fontSize: 12.8,
                                  fontWeight: FontWeight.w400,
                                  color: textGrey,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: const [
                            DecoratedBox(
                              decoration: BoxDecoration(
                                color: Color(0xFFF4F6FA),
                                borderRadius: BorderRadius.all(
                                  Radius.circular(999),
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                child: Text(
                                  "Desayuno",
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    color: textGrey,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 6),
                            Text(
                              "420\nkcal",
                              textAlign: TextAlign.right,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: primaryGreen,
                                height: 1.1,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 10),

                  // dashed add
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFECFBF5),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: const Color(0xFF7EE7C2),
                        width: 1.6,
                        style: BorderStyle.solid,
                      ),
                    ),
                    child: const Center(
                      child: Text(
                        "+   Registrar algo más que comí",
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w500,
                          color: primaryGreen,
                        ),
                      ),
                    ),
                  ),

                  // --------- Mi lista de compras ----------
                  const SizedBox(height: 14),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF7C3AED),
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: const [
                        BoxShadow(
                          color: Color.fromARGB(22, 0, 0, 0),
                          blurRadius: 14,
                          offset: Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.16),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(
                            Icons.shopping_cart_rounded,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Mi lista de\ncompras",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  height: 1.1,
                                ),
                              ),
                              SizedBox(height: 6),
                              Text(
                                "12 productos\npendientes",
                                style: TextStyle(
                                  color: Color.fromARGB(220, 255, 255, 255),
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                  height: 1.1,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Icon(
                            Icons.chevron_right_rounded,
                            color: Color(0xFF7C3AED),
                            size: 26,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // --------- Planifica un evento ----------
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: primaryGreen,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: const [
                        BoxShadow(
                          color: Color.fromARGB(18, 0, 0, 0),
                          blurRadius: 14,
                          offset: Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 52,
                              height: 52,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.16),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: const Icon(
                                Icons.group_rounded,
                                color: Colors.white,
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 12),
                            const Expanded(
                              child: Text(
                                "Planifica un evento",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          "Organiza menús para\ncumpleaños, cenas\nfamiliares o reuniones\ncon muchas personas",
                          style: TextStyle(
                            color: Color.fromARGB(225, 255, 255, 255),
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(height: 14),
                        ElevatedButton.icon(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 12,
                            ),
                          ),
                          icon: const Icon(
                            Icons.calendar_month_rounded,
                            color: primaryGreen,
                          ),
                          label: const Text(
                            "Crear evento especial",
                            style: TextStyle(
                              color: primaryGreen,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _mealRowCard({
    required String icon,
    required String title,
    required String tag,
    required String time,
    required String kcal,
  }) {
    const Color textGrey = Color(0xFF5A5565);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE9E9EE), width: 1.2),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: const Color(0xFFF3FBF7),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(
              child: Text(icon, style: const TextStyle(fontSize: 20)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A1A1A),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  time,
                  style: const TextStyle(
                    fontSize: 12.8,
                    fontWeight: FontWeight.w400,
                    color: textGrey,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFF4F6FA),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              tag,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: textGrey,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            "$kcal\nkcal",
            textAlign: TextAlign.right,
            style: const TextStyle(
              fontSize: 12.8,
              fontWeight: FontWeight.w500,
              color: textGrey,
              height: 1.1,
            ),
          ),
        ],
      ),
    );
  }

  // ===================== NAV BAR (NO TOCAR) =====================
  @override
  Widget build(BuildContext context) {
    final List<String> icons = [
      "home_ico.png",
      "plan_ico.png",
      "search_ico.png",
      "shop_ico.png",
      "settings_ico.png",
    ];

    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Línea superior gris clara
          Container(height: 1, color: Colors.grey[300]),
          BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.white,
            showSelectedLabels: false,
            showUnselectedLabels: false,
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
            items: icons.map((iconPath) {
              int index = icons.indexOf(iconPath);
              bool isSelected = index == _selectedIndex;

              return BottomNavigationBarItem(
                icon: TweenAnimationBuilder<double>(
                  tween: Tween<double>(
                    begin: 1.0,
                    end: isSelected ? 1.25 : 1.0, // más grande al seleccionar
                  ),
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeOut,
                  builder: (context, scale, child) {
                    return Transform.scale(
                      scale: scale,
                      child: Image.asset(
                        iconPath,
                        width: 26,
                        height: 26,
                        color: isSelected
                            ? Colors.green[300] // verde pastel
                            : Colors.grey[500], // gris apagado
                      ),
                    );
                  },
                ),
                label: "",
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
