import 'package:flutter/material.dart';

void main() {
  runApp(const AnticipaApp());
}

class AnticipaApp extends StatelessWidget {
  const AnticipaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Anticipa Azángaro',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF121212),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1A2A40),
          elevation: 0,
        ),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HeladasPage(),
    const CalendarioPage(),
    const ConsejosPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Anticipa Azángaro', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            Text('Heladas, cultivos y cuidados del campo', style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.7))),
          ],
        ),
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        backgroundColor: const Color(0xFF1E1E1E),
        selectedItemColor: const Color(0xFF4CAF50),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.ac_unit), label: 'Heladas'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: 'Calendario'),
          BottomNavigationBarItem(icon: Icon(Icons.lightbulb), label: 'Consejos'),
        ],
      ),
    );
  }
}

class HeladasPage extends StatelessWidget {
  const HeladasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF2C2A1A),
              border: Border.all(color: const Color(0xFFD4AF37), width: 1.5),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                const Text('Mañana por la madrugada', style: TextStyle(color: Color(0xFFD4AF37), fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                const Text('2°', style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.white)),
                const Text('mínima prevista', style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 8),
                const Text('Riesgo de helada', style: TextStyle(color: Color(0xFFD4AF37), fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text('Puede helar en el suelo aunque el aire marque más de 0°. Prepara coberturas.', textAlign: TextAlign.center, style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Próximos 7 días', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1A2A40)),
                child: const Text('Actualizar'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text('Actualizado: Hoy, 6:30 a. m.', style: TextStyle(color: Colors.grey[500], fontSize: 12)),
          const SizedBox(height: 16),
          _buildDiaRow('Hoy', '4° / 17°', 'Sin riesgo', true),
          _buildDiaRow('Mañana', '2° / 15°', 'Riesgo de helada', false),
          _buildDiaRow('Jueves 8', '4° / 16°', 'Sin riesgo', true),
          _buildDiaRow('Viernes 9', '5° / 16°', 'Sin riesgo', true),
          _buildDiaRow('Sábado 10', '3° / 14°', 'Riesgo de helada', false),
          _buildDiaRow('Domingo 11', '6° / 17°', 'Sin riesgo', true),
          _buildDiaRow('Lunes 12', '5° / 18°', 'Sin riesgo', true),
        ],
      ),
    );
  }

  Widget _buildDiaRow(String dia, String temp, String estado, bool sinRiesgo) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(dia, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(temp, style: TextStyle(color: Colors.grey[400])),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: sinRiesgo ? const Color(0xFF2E4A2E) : const Color(0xFF4A422E),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(estado, style: TextStyle(fontSize: 10, color: sinRiesgo ? const Color(0xFF81C784) : const Color(0xFFFFD54F), fontWeight: FontWeight.bold)),
          )
        ],
      ),
    );
  }
}

class CalendarioPage extends StatelessWidget {
  const CalendarioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Calendario de cultivos', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: const Color(0xFF1E1E1E), borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFF2E4A2E))),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Este mes (diciembre)', style: TextStyle(color: Color(0xFF81C784), fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                const Text('Sembrar: Cebada, Avena forrajera.', style: TextStyle(fontSize: 16)),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              _buildLeyenda('S', const Color(0xFF81C784), 'Siembra'),
              const SizedBox(width: 16),
              _buildLeyenda('C', const Color(0xFFFFD54F), 'Cosecha'),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            decoration: BoxDecoration(color: const Color(0xFF1E1E1E), borderRadius: BorderRadius.circular(12)),
            child: Column(
              children: [
                _buildMesHeader(),
                _buildFilaCultivo('Papa', [3,4,5,9,10,11]),
                _buildFilaCultivo('Quinua', [3,4,9,10]),
                _buildFilaCultivo('Cañihua', [3,4,9,10]),
                _buildFilaCultivo('Cebada', [3,4,5,9,10,11]),
                _buildFilaCultivo('Avena', [3,4,9,10]),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text('Las fechas son referenciales y cambian según el año y la altura de tu parcela. Confírmalas con la Agencia Agraria de Azángaro.', style: TextStyle(color: Colors.grey[500], fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildLeyenda(String letra, Color color, String texto) {
    return Row(
      children: [
        Container(width: 24, height: 24, decoration: BoxDecoration(color: color.withOpacity(0.2), borderRadius: BorderRadius.circular(4)), alignment: Alignment.center, child: Text(letra, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12))),
        const SizedBox(width: 8),
        Text(texto, style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  Widget _buildMesHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Colors.white10))),
      child: Row(
        children: [
          const Expanded(flex: 2, child: Text('', style: TextStyle(fontSize: 10))),
          ...['E','F','M','A','M','J','J','A','S','O','N','D'].map((m) => Expanded(child: Center(child: Text(m, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold))))).toList(),
        ],
      ),
    );
  }

  Widget _buildFilaCultivo(String nombre, List<int> meses) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Colors.white10))),
      child: Row(
        children: [
          Expanded(flex: 2, child: Padding(padding: const EdgeInsets.only(left: 8), child: Text(nombre, style: const TextStyle(fontSize: 12)))),
          ...List.generate(12, (index) {
            bool siembra = meses.contains(index + 1) && (index + 1) >= 9;
            bool cosecha = meses.contains(index + 1) && (index + 1) < 9;
            return Expanded(
              child: Center(
                child: Container(
                  width: 16, height: 16,
                  decoration: BoxDecoration(
                    color: siembra ? const Color(0xFFFFD54F) : (cosecha ? const Color(0xFF81C784) : Colors.transparent),
                    borderRadius: BorderRadius.circular(2),
                  ),
                  child: Center(child: Text(siembra ? 'C' : (cosecha ? 'S' : ''), style: TextStyle(fontSize: 8, fontWeight: FontWeight.bold, color: Colors.black.withOpacity(0.7)))),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class ConsejosPage extends StatelessWidget {
  const ConsejosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        const Text('Qué hacer ante una helada', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        _buildExpansionTile(context, 'Proteger los cultivos', 'Riega ligeramente por la tarde: el suelo húmedo guarda más calor durante la noche.\n\nCubre plantas jóvenes y almácigos con paja, costales o plástico al atardecer. Retira la cubierta cuando salga el sol.\n\nAl amanecer, haz humo con paja o bosta seca a favor del viento, con cuidado y lejos de viviendas y pastos secos.'),
        _buildExpansionTile(context, 'Proteger a los animales', 'Lleva el ganado a un cobertizo seco antes de que anochezca.\n\nProtege sobre todo a las crías y animales enfermos; dales agua y alimento.\n\nTapa las entradas de viento, pero deja ventilación para evitar humedad.'),
        _buildExpansionTile(context, 'Después de una helada', 'Espera a que salga el sol antes de mover o regar las plantas.\n\nNo cortes de inmediato las hojas dañadas: revisa la planta después de dos días.\n\nDa agua limpia y alimento a los animales, y busca ayuda si alguno no se levanta.'),
      ],
    );
  }

  Widget _buildExpansionTile(BuildContext context, String titulo, String contenido) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(color: const Color(0xFF1E1E1E), borderRadius: BorderRadius.circular(12)),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          title: Text(titulo, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          iconColor: Colors.grey,
          collapsedIconColor: Colors.grey,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Text(contenido, style: TextStyle(color: Colors.grey[400], height: 1.5, fontSize: 13)),
            )
          ],
        ),
      ),
    );
  }
}
