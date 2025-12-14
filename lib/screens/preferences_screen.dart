import 'package:flutter/material.dart';

class PreferencesScreen extends StatefulWidget {
  const PreferencesScreen({super.key});

  @override
  State<PreferencesScreen> createState() => _PreferencesScreenState();
}

class _PreferencesScreenState extends State<PreferencesScreen> {
  String selectedDiet = 'Vegetariana';

  final TextEditingController _customNameCtrl = TextEditingController();
  final TextEditingController _customDescCtrl = TextEditingController();
  String selectedEmoji = '🥗';
  final TextEditingController _newAllergenCtrl = TextEditingController();
  final TextEditingController _newBlacklistCtrl = TextEditingController();

  final List<Map<String, dynamic>> diets = [
    {'name': 'Vegetariana', 'emoji': '🥗', 'desc': 'Sin carne ni pescado'},
    {'name': 'Vegana', 'emoji': '🌱', 'desc': 'Sin productos animales'},
    {'name': 'Omnívora', 'emoji': '🍖', 'desc': 'Todo tipo de alimentos'},
    {'name': 'Pescetariana', 'emoji': '🐟', 'desc': 'Sin carne, con pescado'},
    {'name': 'Keto', 'emoji': '🥑', 'desc': 'Baja en carbohidratos'},
    {
      'name': 'Mediterránea',
      'emoji': '🫒',
      'desc': 'Frutas, verduras, aceite de oliva',
    },
    {'name': 'Paleo', 'emoji': '🍖', 'desc': 'Como en la prehistoria'},
  ];

  final List<String> emojis = ['🥑', '🍊', '🦁', '🍱', '🥗', '🌮'];

  final List<Map<String, dynamic>> fitnessGoals = [
    {'name': 'Perder peso', 'emoji': '⚡', 'selected': false},
    {'name': 'Mantenimiento', 'emoji': '🛡️', 'selected': false},
    {'name': 'Ganar masa muscular', 'emoji': '💪', 'selected': false},
    {'name': 'Mejorar la salud', 'emoji': '❤️', 'selected': false},
  ];

  final List<Map<String, dynamic>> allergens = [
    {'name': 'Gluten', 'emoji': '🌾', 'selected': false},
    {'name': 'Lácteos', 'emoji': '🥛', 'selected': false},
    {'name': 'Frutos secos', 'emoji': '🥜', 'selected': false},
    {'name': 'Huevos', 'emoji': '🥚', 'selected': false},
    {'name': 'Mariscos', 'emoji': '🦐', 'selected': false},
    {'name': 'Soja', 'emoji': '🌱', 'selected': false},
  ];

  final List<Map<String, dynamic>> blacklist = [
    {'name': 'Pimiento', 'emoji': '🫑'},
    {'name': 'Pescado azul', 'emoji': '🐟'},
    {'name': 'Champiñones', 'emoji': '🍄'},
    {'name': 'Espinacas', 'emoji': '🥬'},
    {'name': 'Remolacha', 'emoji': '🫒'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Preferencias'),
        backgroundColor: const Color(0xFF00C6A7),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // -----------------------------
            // TIPOS DE DIETA
            // -----------------------------
            const Text(
              "Tipo de dieta",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: diets.map((diet) {
                bool isSelected = diet['name'] == selectedDiet;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedDiet = diet['name'];
                    });
                  },
                  child: Container(
                    width: 150,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xFF00C6A7)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: const Color(0xFF00C6A7),
                        width: isSelected ? 2 : 1,
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(
                          diet['emoji'],
                          style: const TextStyle(fontSize: 28),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          diet['name'],
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: isSelected ? Colors.white : Colors.black,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          diet['desc'],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12,
                            color: isSelected ? Colors.white70 : Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),

            // -----------------------------
            // DIETA PERSONALIZADA
            // -----------------------------
            const Text(
              "Añadir dieta personalizada",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _customNameCtrl,
              decoration: const InputDecoration(
                labelText: 'Nombre de la dieta',
                border: OutlineInputBorder(),
                hintText: 'Ej: Paleo, Sin azúcar...',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _customDescCtrl,
              decoration: const InputDecoration(
                labelText: 'Descripción breve (opcional)',
                border: OutlineInputBorder(),
                hintText: 'Ej: Basada en alimentos integrales...',
              ),
            ),
            const SizedBox(height: 12),
            const Text("Elige un emoji"),
            const SizedBox(height: 6),
            Wrap(
              spacing: 10,
              children: emojis.map((e) {
                bool isSelected = selectedEmoji == e;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedEmoji = e;
                    });
                  },
                  child: CircleAvatar(
                    backgroundColor: isSelected
                        ? const Color(0xFF00C6A7)
                        : Colors.grey[300],
                    child: Text(e, style: const TextStyle(fontSize: 24)),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  if (_customNameCtrl.text.isEmpty) return;
                  setState(() {
                    diets.add({
                      'name': _customNameCtrl.text,
                      'emoji': selectedEmoji,
                      'desc': _customDescCtrl.text,
                    });
                    _customNameCtrl.clear();
                    _customDescCtrl.clear();
                    selectedEmoji = '🥗';
                  });
                },
                icon: const Icon(Icons.add),
                label: const Text("Crear dieta personalizada"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00C6A7),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),

            const SizedBox(height: 32),
            // -----------------------------
            // META FÍSICA
            // -----------------------------
            const Text(
              "Meta física",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              "¿Qué objetivo tienes?",
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: fitnessGoals.map((goal) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      goal['selected'] = !goal['selected'];
                    });
                  },
                  child: Container(
                    width: 160,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: goal['selected'] ? Colors.blue[100] : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: goal['selected']
                            ? Colors.blue
                            : Colors.grey[300]!,
                        width: 1.5,
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Text(
                          goal['emoji'],
                          style: const TextStyle(fontSize: 24),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            goal['name'],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        if (goal['selected'])
                          const Icon(Icons.check_circle, color: Colors.blue),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 32),
            // -----------------------------
            // ALÉRGENOS
            // -----------------------------
            const Text(
              "Alérgenos",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              "Selecciona o añade tus alergias",
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: allergens.map((allergen) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      allergen['selected'] = !allergen['selected'];
                    });
                  },
                  child: Container(
                    width: 150,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: allergen['selected']
                          ? Colors.red[100]
                          : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: allergen['selected']
                            ? Colors.red
                            : Colors.grey[300]!,
                        width: 1.5,
                      ),
                    ),
                    child: Row(
                      children: [
                        Text(
                          allergen['emoji'],
                          style: const TextStyle(fontSize: 24),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            allergen['name'],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        if (allergen['selected'])
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                allergen['selected'] = false;
                              });
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.red,
                              ),
                              padding: const EdgeInsets.all(2),
                              child: const Icon(
                                Icons.close,
                                color: Colors.white,
                                size: 16,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
            const Divider(height: 20, thickness: 1),
            const SizedBox(height: 12),
            const Text(
              "Añadir otro alérgeno",
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 45,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: TextField(
                      controller: _newAllergenCtrl,
                      decoration: const InputDecoration(
                        hintText: 'Escribe un alérgeno',
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {
                    if (_newAllergenCtrl.text.isEmpty) return;
                    setState(() {
                      allergens.add({
                        'name': _newAllergenCtrl.text,
                        'emoji': '❌',
                        'selected': true,
                      });
                      _newAllergenCtrl.clear();
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text("Añadir"),
                ),
              ],
            ),

            const SizedBox(height: 32),
            // -----------------------------
            // LISTA NEGRA
            // -----------------------------
            // -----------------------------
            // LISTA NEGRA
            // -----------------------------
            const Text(
              "Lista negra",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              "Alimentos que no te gustan",
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: blacklist.map((item) {
                return Container(
                  width: 150,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white, // <-- fondo blanco
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey[300]!, width: 1.5),
                  ),
                  child: Row(
                    children: [
                      Text(item['emoji'], style: const TextStyle(fontSize: 24)),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          item['name'],
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            blacklist.remove(item);
                          });
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors
                                .red[200], // solo el círculo en rojo pastel
                          ),
                          padding: const EdgeInsets.all(2),
                          child: const Icon(
                            Icons.close,
                            color: Colors.redAccent,
                            size: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 12),
            const Divider(height: 20, thickness: 1),
            const SizedBox(height: 12),
            const Text(
              "Añadir alimento que no te gusta",
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 45,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: TextField(
                      controller: _newBlacklistCtrl,
                      decoration: const InputDecoration(
                        hintText: 'Escribe un alimento',
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {
                    if (_newBlacklistCtrl.text.isEmpty) return;
                    setState(() {
                      blacklist.add({
                        'name': _newBlacklistCtrl.text,
                        'emoji': '❌',
                      });
                      _newBlacklistCtrl.clear();
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text("+"),
                ),
              ],
            ),
            const SizedBox(height: 32),
            // -----------------------------
            // BOTÓN GUARDAR PREFERENCIAS
            // -----------------------------
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/individual_home');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "Guardar preferencias",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
