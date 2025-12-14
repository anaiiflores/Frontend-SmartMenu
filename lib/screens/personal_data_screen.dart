import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PersonalDataScreen extends StatefulWidget {
  const PersonalDataScreen({super.key});

  @override
  State<PersonalDataScreen> createState() => _PersonalDataScreenState();
}

class _PersonalDataScreenState extends State<PersonalDataScreen> {
  final TextEditingController _ageCtrl = TextEditingController();
  final TextEditingController _weightCtrl = TextEditingController();
  final TextEditingController _heightCtrl = TextEditingController();

  String selectedGender = "Mujer";
  String activityLevel = "Ligero (ejercicio 1-3 día)";
  double? _bmi;
  double? _calories;

  String? _ageError;
  String? _weightError;
  String? _heightError;

  bool _submitted = false;
  bool _resultsVisible = false; // << NUEVO: para ocultar/mostrar resultados

  final Map<String, double> _activityFactors = {
    'Bajo (poco o nada)': 1.2,
    'Ligero (ejercicio 1-3 día)': 1.375,
    'Moderado (ejercicio 3-5 día)': 1.55,
    'Alto (ejercicio 6-7 día)': 1.725,
  };

  @override
  void initState() {
    super.initState();
    _loadSavedData();
  }

  @override
  void dispose() {
    _ageCtrl.dispose();
    _weightCtrl.dispose();
    _heightCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadSavedData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _ageCtrl.text = prefs.getString('age') ?? '';
      _weightCtrl.text = prefs.getString('weight') ?? '';
      _heightCtrl.text = prefs.getString('height') ?? '';
      selectedGender = prefs.getString('gender') ?? 'Mujer';
      activityLevel =
          prefs.getString('activity') ?? 'Ligero (ejercicio 1-3 día)';
    });
    _calculate();
  }

  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('age', _ageCtrl.text.trim());
    await prefs.setString('weight', _weightCtrl.text.trim());
    await prefs.setString('height', _heightCtrl.text.trim());
    await prefs.setString('gender', selectedGender);
    await prefs.setString('activity', activityLevel);
  }

  void _calculate() {
    final String ageText = _ageCtrl.text.trim();
    final String weightText = _weightCtrl.text.trim();
    final String heightText = _heightCtrl.text.trim();

    bool hasError = false;

    if (_submitted) {
      setState(() {
        _ageError = null;
        _weightError = null;
        _heightError = null;
      });
    }

    if (_submitted) {
      if (ageText.isEmpty || int.tryParse(ageText) == null) {
        setState(() => _ageError = 'Ingresa una edad válida');
        hasError = true;
      }
      if (weightText.isEmpty ||
          double.tryParse(weightText.replaceAll(',', '.')) == null) {
        setState(() => _weightError = 'Ingresa un peso válido');
        hasError = true;
      }
      if (heightText.isEmpty ||
          double.tryParse(heightText.replaceAll(',', '.')) == null) {
        setState(() => _heightError = 'Ingresa una altura válida');
        hasError = true;
      }
    }

    if (hasError) {
      setState(() {
        _bmi = null;
        _calories = null;
        _resultsVisible = false;
      });
      return;
    }

    if (ageText.isEmpty || weightText.isEmpty || heightText.isEmpty) return;

    double weight = double.parse(weightText.replaceAll(',', '.'));
    double heightCm = double.parse(heightText.replaceAll(',', '.'));
    int age = int.parse(ageText);

    final double heightM = heightCm / 100.0;
    final double bmi = weight / (heightM * heightM);

    double bmr;
    if (selectedGender == "Mujer") {
      bmr = 10 * weight + 6.25 * heightCm - 5 * age - 161;
    } else {
      bmr = 10 * weight + 6.25 * heightCm - 5 * age + 5;
    }

    final double factor = _activityFactors[activityLevel] ?? 1.375;
    final double calories = (bmr * factor);

    setState(() {
      _bmi = double.parse(bmi.toStringAsFixed(1));
      _calories = double.parse(calories.toStringAsFixed(0));
      _resultsVisible = true; // << MOSTRAR RESULTADOS
    });

    _saveData();
  }

  String _bmiCategory(double bmi) {
    if (bmi < 18.5) return "Peso insuficiente";
    if (bmi < 25.0) return "Peso normal (18.5 - 24.9)";
    if (bmi < 30.0) return "Sobrepeso (25.0 - 29.9)";
    return "Obesidad (≥ 30)";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8F9F5),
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
                    "Tus datos personales",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "Para personalizar tu experiencia",
                    style: TextStyle(color: Colors.white70, fontSize: 15),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _numberInput("Edad", "años", _ageCtrl, _ageError),
            const SizedBox(height: 12),
            _numberInput("Peso", "kg", _weightCtrl, _weightError),
            const SizedBox(height: 12),
            _numberInput("Altura", "cm", _heightCtrl, _heightError),
            const SizedBox(height: 16),
            const Text("Género", style: TextStyle(fontSize: 16)),
            const SizedBox(height: 10),
            Row(
              children: [
                _genderButton("Mujer"),
                const SizedBox(width: 10),
                _genderButton("Hombre"),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              "Nivel de actividad física",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: activityLevel,
              items: _activityFactors.keys
                  .map(
                    (k) => DropdownMenuItem(
                      value: k,
                      child: Text(k, style: const TextStyle(fontSize: 14)),
                    ),
                  )
                  .toList(),
              decoration: InputDecoration(
                filled: true,
                fillColor: const Color(0xFFF7F7F7),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
              ),
              onChanged: (v) =>
                  setState(() => activityLevel = v ?? activityLevel),
            ),
            const SizedBox(height: 20),

            // ---------------------------
            // BOTÓN: VER MI IMC
            // ---------------------------
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00C6A7),
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {
                setState(() => _submitted = true);
                _calculate();
              },
              child: const Text(
                "Ver mi IMC",
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),

            const SizedBox(height: 20),

            if (_resultsVisible && _bmi != null) _bmiCard(),
            const SizedBox(height: 12),
            if (_resultsVisible && _calories != null) _caloriesCard(),

            const SizedBox(height: 25),

            // ---------------------------
            // BOTÓN CONTINUAR (solo si hay resultados)
            // ---------------------------
            if (_resultsVisible)
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00C6A7),
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  Navigator.pushNamed(context, '/account_type');
                },
                child: const Text(
                  "Continuar",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _numberInput(
    String label,
    String suffix,
    TextEditingController ctrl,
    String? error,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: ctrl,
          keyboardType: TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            labelText: label,
            suffixText: suffix,
            prefixIcon: const Icon(Icons.calendar_today, color: Colors.grey),
            filled: true,
            fillColor: const Color(0xFFF7F7F7),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 12,
            ),
          ),
        ),
        if (error != null)
          Padding(
            padding: const EdgeInsets.only(top: 4, left: 4),
            child: Text(
              error,
              style: const TextStyle(color: Colors.red, fontSize: 12),
            ),
          ),
      ],
    );
  }

  Widget _genderButton(String text) {
    final bool selected = selectedGender == text;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() => selectedGender = text);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFF00C6A7) : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFF00C6A7), width: 2),
          ),
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 15,
                color: selected ? Colors.white : const Color(0xFF00C6A7),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _bmiCard() {
    final double bmiValue = _bmi ?? 0;
    final String category = _bmiCategory(bmiValue);
    final bool isHealthy = bmiValue >= 18.5 && bmiValue < 25.0;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Tu Índice de Masa Corporal (IMC)",
            style: TextStyle(fontSize: 14, color: Colors.black54),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Text(
                _bmi!.toStringAsFixed(1),
                style: const TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF00C6A7),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      isHealthy
                          ? "Tu IMC indica un peso saludable. ¡Sigue así!"
                          : "Tu IMC indica que deberías revisarlo con un profesional.",
                      style: const TextStyle(fontSize: 13),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _caloriesCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Calorías recomendadas",
            style: TextStyle(fontSize: 14, color: Colors.black54),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Text(
                _calories!.toStringAsFixed(0),
                style: const TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF00C6A7),
                ),
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Text(
                  "Basado en tu edad, peso, altura y nivel de actividad física",
                  style: TextStyle(fontSize: 13),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
