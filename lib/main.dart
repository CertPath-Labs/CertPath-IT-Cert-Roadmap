import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:file_picker/file_picker.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ITCertApp());
}

class ITCertApp extends StatelessWidget {
  const ITCertApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CertPath: IT Cert Roadmap',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6366F1),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        useMaterial3: true,
      ),
      home: const InitialRouter(),
    );
  }
}

class InitialRouter extends StatefulWidget {
  const InitialRouter({super.key});

  @override
  State<InitialRouter> createState() => _InitialRouterState();
}

class _InitialRouterState extends State<InitialRouter> {
  bool _initialized = false;
  bool _hasSeenOnboarding = false;

  @override
  void initState() {
    super.initState();
    _checkAppState();
  }

  Future<void> _checkAppState() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _hasSeenOnboarding = prefs.getBool('has_seen_onboarding') ?? false;
      _initialized = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!_initialized) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (!_hasSeenOnboarding) {
      return const OnboardingCarouselScreen();
    }
    return const MainScreen();
  }
}

// -----------------------------------------------------------------------------
// DICCIONARIOS DE TRADUCCIÓN
// -----------------------------------------------------------------------------
final Map<String, Map<String, String>> i18n = {
  'es': {
    'app_title': 'CertPath: IT Cert Roadmap',
    'tagline': 'Diseña tu carrera tecnológica paso a paso con las certificaciones clave del mercado.',
    'slide1_title': 'Tu Hoja de Ruta Personalizada',
    'slide1_desc': 'No todas las certificaciones valen para todo el mundo. Filtramos según tu punto de partida real.',
    'slide2_title': 'Aumenta tu Valor de Mercado',
    'slide2_desc': 'Accede a enlaces oficiales, duraciones y precios en tiempo real para AWS, Cisco, Red Hat u OffSec.',
    'btn_next': 'Siguiente',
    'btn_start': 'Comenzar',
    'quiz_title': 'Configura tu Perfil Inicial',
    'quiz_desc': 'Introduce tus datos para personalizar tu itinerario profesional:',
    'quiz_name': '¿Cómo te llamas?',
    'quiz_name_hint': 'Escribe tu nombre...',
    'quiz_q1': '¿De qué formación o nivel vienes?',
    'quiz_q2': '¿Cuál es tu objetivo profesional principal?',
    'origin_label': 'Origen',
    'target_label': 'Meta',
    'btn_change': 'Cambiar Perfil',
    'recommended_steps': 'Itinerario Sugerido:',
    'duration': 'Duración',
    'price': 'Precio',
    'level': 'Nivel',
    'mins': 'mins',
    'adjust_profile': 'Ajustar tu perfil',
    'btn_apply': 'Aplicar Cambios',
    'menu_route': 'Mi Ruta Activa',
    'menu_catalog': 'Catálogo Completo',
    'search_hint': 'Buscar por nombre o proveedor...',
    'no_search_results': 'No se encontraron certificaciones con esa búsqueda.',
    'menu_vault': 'Mis Certificados',
    'vault_title': 'Bóveda de Certificados',
    'vault_empty': 'Aún no has subido ningún certificado.',
    'vault_empty_sub': 'Completa las certificaciones de tu ruta y adjunta tus diplomas en PDF o imagen para guardarlos aquí.',
    'btn_contents': 'Acceso a los contenidos',
    'btn_exam': 'Acceso al examen',
    'btn_upload': 'Subir certificado / diploma',
    'cert_completed': 'Certificado Guardado 🏆',
    'view_cert': 'Ver mi certificado',
    'save_to_downloads': 'Guardar en Descargas',
    'share_cert': 'Compartir / Exportar',
    'select_source_title': 'Origen del certificado',
    'select_source_sub': '¿De dónde quieres adjuntar tu diploma?',
    'source_gallery': 'Galería de fotos (Imagen)',
    'source_documents': 'Documentos (Archivo PDF)',
    'cert_options_title': 'Opciones del diploma',
    'coffee_title': '¿Te ayuda esta app?',
    'coffee_sub': 'CertPath es 100% gratuita y sin anuncios. Si te es útil, ¡invítanos a un café para apoyar el proyecto!',
    'coffee_btn': 'Invitar a un café',
  },
  'en_US': {
    'app_title': 'CertPath: IT Cert Roadmap',
    'tagline': 'Design your tech career step-by-step with top industry certifications.',
    'slide1_title': 'Your Personalized Career Path',
    'slide1_desc': 'Not all certifications fit everyone. We filter based on your real starting point.',
    'slide2_title': 'Boost Your Market Value',
    'slide2_desc': 'Access official resources, exam durations, and real-time pricing for AWS, Cisco, Red Hat, or OffSec.',
    'btn_next': 'Next',
    'btn_start': 'Get Started',
    'quiz_title': 'Set Up Your Initial Profile',
    'quiz_desc': 'Enter your details to customize your career roadmap:',
    'quiz_name': 'What is your name?',
    'quiz_name_hint': 'Enter your name...',
    'quiz_q1': 'What is your background or education level?',
    'quiz_q2': 'What is your main career goal?',
    'origin_label': 'Background',
    'target_label': 'Goal',
    'btn_change': 'Change Profile',
    'recommended_steps': 'Suggested Roadmap:',
    'duration': 'Duration',
    'price': 'Price',
    'level': 'Level',
    'mins': 'mins',
    'adjust_profile': 'Adjust Profile',
    'btn_apply': 'Apply Changes',
    'menu_route': 'My Active Roadmap',
    'menu_catalog': 'Full Catalog',
    'search_hint': 'Search by name or provider...',
    'no_search_results': 'No certifications found matching your search.',
    'menu_vault': 'My Certificates',
    'vault_title': 'Certificate Vault',
    'vault_empty': 'No certificates uploaded yet.',
    'vault_empty_sub': 'Complete certifications in your roadmap and attach your PDF or image diplomas to save them here.',
    'btn_contents': 'Study Resources',
    'btn_exam': 'Book Exam',
    'btn_upload': 'Upload Certificate / Diploma',
    'cert_completed': 'Certificate Saved 🏆',
    'view_cert': 'View Certificate',
    'save_to_downloads': 'Save to Downloads',
    'share_cert': 'Share / Export',
    'select_source_title': 'Certificate Source',
    'select_source_sub': 'Where do you want to attach your diploma from?',
    'source_gallery': 'Photo Gallery (Image)',
    'source_documents': 'Documents (PDF File)',
    'cert_options_title': 'Diploma Options',
    'coffee_title': 'Finding this app useful?',
    'coffee_sub': 'CertPath is 100% free and ad-free. If it helps your IT career, buy us a coffee to support development!',
    'coffee_btn': 'Buy Me a Coffee',
  },
  'en_GB': {
    'app_title': 'CertPath: IT Cert Roadmap',
    'tagline': 'Customise your tech career step-by-step with key industry certifications.',
    'slide1_title': 'Your Personalised Career Path',
    'slide1_desc': 'Not all certifications suit everyone. We filter according to your actual starting point.',
    'slide2_title': 'Maximise Your Market Value',
    'slide2_desc': 'Explore official resources, exam durations, and real-time prices for AWS, Cisco, Red Hat, or OffSec.',
    'btn_next': 'Next',
    'btn_start': 'Get Started',
    'quiz_title': 'Set Up Your Initial Profile',
    'quiz_desc': 'Enter your details to tailor your career roadmap:',
    'quiz_name': 'What is your name?',
    'quiz_name_hint': 'Enter your name...',
    'quiz_q1': 'What is your educational background?',
    'quiz_q2': 'What is your primary career target?',
    'origin_label': 'Background',
    'target_label': 'Target',
    'btn_change': 'Change Profile',
    'recommended_steps': 'Suggested Roadmap:',
    'duration': 'Duration',
    'price': 'Price',
    'level': 'Level',
    'mins': 'mins',
    'adjust_profile': 'Adjust Profile',
    'btn_apply': 'Apply Changes',
    'menu_route': 'My Active Roadmap',
    'menu_catalog': 'Full Catalogue',
    'search_hint': 'Search by name or provider...',
    'no_search_results': 'No certifications found matching your search.',
    'menu_vault': 'My Certificates',
    'vault_title': 'Certificate Vault',
    'vault_empty': 'No certificates uploaded yet.',
    'vault_empty_sub': 'Complete certifications in your roadmap and attach your PDF or image diplomas to save them here.',
    'btn_contents': 'Study Resources',
    'btn_exam': 'Book Exam',
    'btn_upload': 'Upload Certificate / Diploma',
    'cert_completed': 'Certificate Saved 🏆',
    'view_cert': 'View Certificate',
    'save_to_downloads': 'Save to Downloads',
    'share_cert': 'Share / Export',
    'select_source_title': 'Certificate Source',
    'select_source_sub': 'Where do you want to attach your diploma from?',
    'source_gallery': 'Photo Gallery (Image)',
    'source_documents': 'Documents (PDF File)',
    'cert_options_title': 'Diploma Options',
    'coffee_title': 'Finding this app useful?',
    'coffee_sub': 'CertPath is 100% free and ad-free. If it helps your IT career, buy us a coffee to support development!',
    'coffee_btn': 'Buy Me a Coffee',
  },
};

// -----------------------------------------------------------------------------
// PANTALLA 1: ONBOARDING / QUIZ (100% LOCAL)
// -----------------------------------------------------------------------------
class OnboardingCarouselScreen extends StatefulWidget {
  const OnboardingCarouselScreen({super.key});

  @override
  State<OnboardingCarouselScreen> createState() => _OnboardingCarouselScreenState();
}

class _OnboardingCarouselScreenState extends State<OnboardingCarouselScreen> {
  final PageController _pageController = PageController();
  final TextEditingController _nombreController = TextEditingController();
  int _currentPage = 0;

  String perfilSeleccionado = 'ASIR';
  String metaSeleccionada = 'Cloud / DevOps Engineer';
  String _idiomaActual = 'es';

  final List<String> perfiles = ['SMR', 'ASIR', 'DAW / DAM', 'Autodidacta'];
  final List<String> metas = [
    'Cloud / DevOps Engineer',
    'Ciberseguridad Pentesting / Red Team',
    'Ciberseguridad SOC / Blue Team',
    'Administrador de Sistemas Linux & Automatización',
    'Ingeniero de Redes y Seguridad Perimetral'
  ];

  @override
  void initState() {
    super.initState();
    _detectarIdiomaInicial();
  }

  void _detectarIdiomaInicial() {
    final locale = WidgetsBinding.instance.platformDispatcher.locale;
    final String languageCode = locale.languageCode.toLowerCase();
    final String countryCode = locale.countryCode?.toUpperCase() ?? '';

    final Set<String> paisesEuro = {
      'ES', 'FR', 'DE', 'IT', 'PT', 'NL', 'BE', 'AT', 'IE', 'FI', 
      'GR', 'SK', 'SI', 'EE', 'LV', 'LT', 'CY', 'MT', 'LU', 'HR'
    };

    if (languageCode == 'es') {
      _idiomaActual = 'es';
    } else if (countryCode == 'GB' || paisesEuro.contains(countryCode)) {
      _idiomaActual = 'en_GB';
    } else {
      _idiomaActual = 'en_US';
    }
  }

  Future<void> _completarOnboarding() async {
    final String nombreIngresado = _nombreController.text.trim().isEmpty 
        ? 'Usuario' 
        : _nombreController.text.trim();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('has_seen_onboarding', true);
    await prefs.setString('user_nombre', nombreIngresado);
    await prefs.setString('user_perfil', perfilSeleccionado);
    await prefs.setString('user_meta', metaSeleccionada);

    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MainScreen()),
      );
    }
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = i18n[_idiomaActual] ?? i18n['es']!;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (i) => setState(() => _currentPage = i),
                children: [
                  _buildSlide(
                    icon: Icons.map_outlined,
                    title: t['slide1_title']!,
                    description: t['slide1_desc']!,
                  ),
                  _buildSlide(
                    icon: Icons.trending_up_rounded,
                    title: t['slide2_title']!,
                    description: t['slide2_desc']!,
                  ),
                  _buildQuizSlide(t),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: List.generate(
                      3,
                      (index) => Container(
                        margin: const EdgeInsets.only(right: 6),
                        width: _currentPage == index ? 20 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: _currentPage == index ? const Color(0xFF818CF8) : const Color(0xFF334155),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6366F1),
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      if (_currentPage < 2) {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      } else {
                        _completarOnboarding();
                      }
                    },
                    child: Text(_currentPage == 2 ? t['btn_start']! : t['btn_next']!),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSlide({required IconData icon, required String title, required String description}) {
    return Padding(
      padding: const EdgeInsets.all(32.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 100, color: const Color(0xFF818CF8)),
          const SizedBox(height: 30),
          Text(title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Text(description, textAlign: TextAlign.center, style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildQuizSlide(Map<String, String> t) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Text(t['quiz_title']!, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(t['quiz_desc']!, style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 13)),
            const SizedBox(height: 24),

            Text(t['quiz_name']!, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            TextField(
              controller: _nombreController,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                hintText: t['quiz_name_hint'],
                hintStyle: const TextStyle(color: Color(0xFF64748B)),
                filled: true,
                fillColor: const Color(0xFF1E293B),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 20),

            Text(t['quiz_q1']!, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: perfilSeleccionado,
              decoration: InputDecoration(
                filled: true,
                fillColor: const Color(0xFF1E293B),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              items: perfiles.map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(),
              onChanged: (v) => setState(() => perfilSeleccionado = v!),
            ),
            const SizedBox(height: 20),

            Text(t['quiz_q2']!, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              isExpanded: true,
              value: metaSeleccionada,
              decoration: InputDecoration(
                filled: true,
                fillColor: const Color(0xFF1E293B),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              items: metas.map((m) => DropdownMenuItem(value: m, child: Text(m, overflow: TextOverflow.ellipsis))).toList(),
              onChanged: (v) => setState(() => metaSeleccionada = v!),
            ),
          ],
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// PANTALLA 2: DASHBOARD PRINCIPAL
// -----------------------------------------------------------------------------
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  List<dynamic> certificaciones = [];
  List<dynamic> rutas = [];
  Map<String, String> certificadosGuardados = {};
  bool isLoading = true;
  int vistaActual = 0; // 0: Mi Ruta, 1: Catálogo, 2: Bóveda de Certificados

  // CONTROLADOR DE BÚSQUEDA PARA EL CATÁLOGO
  final TextEditingController _searchController = TextEditingController();
  String _filtroBusqueda = '';

  String nombreUsuario = 'Usuario';
  String perfilSeleccionado = 'ASIR';
  String metaSeleccionada = 'Cloud / DevOps Engineer';
  String monedaSeleccionada = 'EUR';
  String idiomaSeleccionado = 'es';

  Map<String, double> tasasCambio = {
    'USD': 1.0,
    'EUR': 0.865,
    'GBP': 0.77,
  };

  final Map<String, String> simbolosMoneda = {
    'USD': '\$',
    'EUR': '€',
    'GBP': '£',
  };

  final List<String> perfiles = ['SMR', 'ASIR', 'DAW / DAM', 'Autodidacta'];
  final List<String> metas = [
    'Cloud / DevOps Engineer',
    'Ciberseguridad Pentesting / Red Team',
    'Ciberseguridad SOC / Blue Team',
    'Administrador de Sistemas Linux & Automatización',
    'Ingeniero de Redes y Seguridad Perimetral'
  ];

  @override
  void initState() {
    super.initState();
    _cargarDatosYPreferencias();
    _obtenerTasasEnTiempoReal();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _abrirBuyMeACoffee() async {
    final Uri url = Uri.parse('https://buymeacoffee.com/certpathlabs');
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No se pudo abrir la página de apoyo.')),
        );
      }
    }
  }

  Future<void> _obtenerTasasEnTiempoReal() async {
    try {
      final url = Uri.parse('https://open.er-api.com/v6/latest/USD');
      final res = await http.get(url).timeout(const Duration(seconds: 4));
      if (res.statusCode == 200) {
        final data = json.decode(res.body);
        final rates = data['rates'];
        if (rates != null && mounted) {
          setState(() {
            tasasCambio['EUR'] = (rates['EUR'] as num).toDouble();
            tasasCambio['GBP'] = (rates['GBP'] as num).toDouble();
          });
        }
      }
    } catch (_) {}
  }

  void _detectarIdiomaYMonedaDefault() {
    final locale = WidgetsBinding.instance.platformDispatcher.locale;
    final String languageCode = locale.languageCode.toLowerCase();
    final String countryCode = locale.countryCode?.toUpperCase() ?? '';

    // Países de la Zona Euro
    final Set<String> paisesEuro = {
      'ES', 'FR', 'DE', 'IT', 'PT', 'NL', 'BE', 'AT', 'IE', 'FI', 
      'GR', 'SK', 'SI', 'EE', 'LV', 'LT', 'CY', 'MT', 'LU', 'HR'
    };

    // 1. Moneda según ubicación
    if (countryCode == 'GB') {
      monedaSeleccionada = 'GBP';
    } else if (paisesEuro.contains(countryCode)) {
      monedaSeleccionada = 'EUR';
    } else {
      monedaSeleccionada = 'USD';
    }

    // 2. Idioma según idioma del sistema y región
    if (languageCode == 'es') {
      idiomaSeleccionado = 'es';
    } else if (countryCode == 'GB' || paisesEuro.contains(countryCode) || _esPaisEuropeoNoEuro(countryCode)) {
      idiomaSeleccionado = 'en_GB';
    } else {
      idiomaSeleccionado = 'en_US';
    }
  }

  bool _esPaisEuropeoNoEuro(String countryCode) {
    final Set<String> otrosEuropeos = {
      'CH', 'NO', 'SE', 'DK', 'PL', 'CZ', 'HU', 'RO', 'BG', 'IS', 'AL', 'RS'
    };
    return otrosEuropeos.contains(countryCode);
  }

  Future<void> _cargarDatosYPreferencias() async {
    final prefs = await SharedPreferences.getInstance();
    nombreUsuario = prefs.getString('user_nombre') ?? 'Usuario';
    perfilSeleccionado = prefs.getString('user_perfil') ?? 'ASIR';
    metaSeleccionada = prefs.getString('user_meta') ?? 'Cloud / DevOps Engineer';
    
    final certsJson = prefs.getString('saved_certs_map') ?? '{}';
    final Map<String, dynamic> decodedMap = json.decode(certsJson);
    certificadosGuardados = decodedMap.map((k, v) => MapEntry(k, v.toString()));

    final idiomaGuardado = prefs.getString('user_idioma');
    final monedaGuardada = prefs.getString('user_moneda');

    setState(() {
      if (idiomaGuardado != null && monedaGuardada != null) {
        idiomaSeleccionado = idiomaGuardado;
        monedaSeleccionada = monedaGuardada;
      } else {
        _detectarIdiomaYMonedaDefault();
      }
    });

    try {
      final String response = await rootBundle.loadString('assets/base_datos_v1.json');
      final data = await json.decode(response);
      setState(() {
        certificaciones = data['certificaciones'];
        rutas = data['rutas_recomendadas'];
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
    }
  }

  Future<bool> _seleccionarYGuardarCertificado(String certId) async {
    final t = i18n[idiomaSeleccionado] ?? i18n['es']!;

    final FileType? tipoSeleccionado = await showDialog<FileType>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1E293B),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Text(t['select_source_title']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          content: Text(t['select_source_sub']!, style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 13)),
          actions: [
            ListTile(
              leading: const Icon(Icons.photo_library_outlined, color: Color(0xFF818CF8)),
              title: Text(t['source_gallery']!, style: const TextStyle(fontSize: 14)),
              onTap: () => Navigator.pop(dialogContext, FileType.image),
            ),
            ListTile(
              leading: const Icon(Icons.picture_as_pdf_outlined, color: Colors.amberAccent),
              title: Text(t['source_documents']!, style: const TextStyle(fontSize: 14)),
              onTap: () => Navigator.pop(dialogContext, FileType.custom),
            ),
          ],
        );
      },
    );

    if (tipoSeleccionado == null) return false;

    FilePickerResult? result;
    if (tipoSeleccionado == FileType.image) {
      result = await FilePicker.platform.pickFiles(type: FileType.image);
    } else {
      result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
      );
    }

    if (result != null && result.files.single.path != null) {
      final filePath = result.files.single.path!;
      final prefs = await SharedPreferences.getInstance();
      
      setState(() {
        certificadosGuardados[certId] = filePath;
      });

      await prefs.setString('saved_certs_map', json.encode(certificadosGuardados));
      return true;
    }
    return false;
  }

  void _verCertificadoGuardado(String certNombre, String rutaArchivo) {
    final bool esImagen = rutaArchivo.endsWith('.jpg') ||
        rutaArchivo.endsWith('.jpeg') ||
        rutaArchivo.endsWith('.png');

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1E293B),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Text(certNombre, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (esImagen && File(rutaArchivo).existsSync())
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    constraints: const BoxConstraints(maxHeight: 280),
                    child: Image.file(
                      File(rutaArchivo),
                      fit: BoxFit.contain,
                    ),
                  ),
                )
              else
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0F172A),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      const Icon(Icons.picture_as_pdf_rounded, size: 50, color: Colors.amberAccent),
                      const SizedBox(height: 12),
                      const Text(
                        'Documento PDF Guardado',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        rutaArchivo.split('/').last,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 11),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cerrar', style: TextStyle(color: Color(0xFF818CF8))),
            ),
          ],
        );
      },
    );
  }

  Future<void> _guardarEnDescargas(String certNombre, String rutaArchivoOriginal) async {
    try {
      final archivoOriginal = File(rutaArchivoOriginal);
      if (!await archivoOriginal.exists()) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('El archivo original no se encontró.')),
          );
        }
        return;
      }

      final String nombreOriginal = rutaArchivoOriginal.split('/').last;
      Directory carpetaDescargas = Directory('/storage/emulated/0/Download');
      
      if (!await carpetaDescargas.exists()) {
        final pathElegido = await FilePicker.platform.getDirectoryPath();
        if (pathElegido != null) {
          carpetaDescargas = Directory(pathElegido);
        }
      }

      if (await carpetaDescargas.exists()) {
        final String nuevaRuta = '${carpetaDescargas.path}/$nombreOriginal';
        await archivoOriginal.copy(nuevaRuta);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('¡Guardado con éxito en Descargas!\n$nombreOriginal'),
              backgroundColor: const Color(0xFF10B981),
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Guardado localmente en: ${rutaArchivoOriginal.split('/').last}')),
        );
      }
    }
  }

  Future<void> _compartirCertificado(String certNombre, String rutaArchivo) async {
    final file = File(rutaArchivo);
    if (await file.exists()) {
      await Share.shareXFiles(
        [XFile(rutaArchivo)],
        text: 'Mi diploma oficial de $certNombre',
      );
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('El archivo no está disponible para compartir.')),
        );
      }
    }
  }

  void _mostrarOpcionesCertificadoGuardado(String certId, String certNombre, String rutaArchivo, Map<String, String> t) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E293B),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                t['cert_options_title']!,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              Text(
                'Archivo: ${rutaArchivo.split('/').last}',
                style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 12),
              ),
              const Divider(height: 24),

              ListTile(
                leading: const Icon(Icons.visibility_outlined, color: Color(0xFF818CF8)),
                title: Text(t['view_cert']!),
                onTap: () {
                  Navigator.pop(context);
                  _verCertificadoGuardado(certNombre, rutaArchivo);
                },
              ),

              ListTile(
                leading: const Icon(Icons.download_for_offline_outlined, color: Color(0xFF34D399)),
                title: Text(t['save_to_downloads']!),
                onTap: () {
                  Navigator.pop(context);
                  _guardarEnDescargas(certNombre, rutaArchivo);
                },
              ),

              ListTile(
                leading: const Icon(Icons.share_outlined, color: Colors.amberAccent),
                title: Text(t['share_cert']!),
                onTap: () {
                  Navigator.pop(context);
                  _compartirCertificado(certNombre, rutaArchivo);
                },
              ),

              ListTile(
                leading: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent),
                title: const Text('Eliminar de la bóveda', style: TextStyle(color: Colors.redAccent)),
                onTap: () async {
                  Navigator.pop(context);
                  await _eliminarCertificado(certId);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _eliminarCertificado(String certId) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      certificadosGuardados.remove(certId);
    });
    await prefs.setString('saved_certs_map', json.encode(certificadosGuardados));
  }

  String _formatearPrecio(dynamic precioUsd) {
    if (precioUsd == null) return 'N/A';
    double precioBase = double.tryParse(precioUsd.toString()) ?? 0.0;
    double tasa = tasasCambio[monedaSeleccionada] ?? 1.0;
    double precioConvertido = precioBase * tasa;
    String simbolo = simbolosMoneda[monedaSeleccionada] ?? '€';

    if (monedaSeleccionada == 'USD') {
      return '\$${precioBase.toStringAsFixed(0)} USD';
    } else {
      return '\$${precioBase.toStringAsFixed(0)} (~${precioConvertido.toStringAsFixed(0)} $simbolo)';
    }
  }

  Color _obtenerColorCategoria(String? area) {
    if (area == null) return const Color(0xFF10B981);
    final a = area.toLowerCase();
    if (a.contains('cloud') || a.contains('aws') || a.contains('azure')) return const Color(0xFF0284C7);
    if (a.contains('seguridad') || a.contains('pentest') || a.contains('ciber')) return const Color(0xFFE11D48);
    if (a.contains('redes') || a.contains('cisco')) return const Color(0xFFA855F7);
    if (a.contains('linux') || a.contains('sistemas')) return const Color(0xFF10B981);
    return const Color(0xFF10B981);
  }

  Color _obtenerColorNivel(String? nivel) {
    if (nivel == null) return const Color(0xFF3B82F6);
    final n = nivel.toLowerCase();
    if (n.contains('principiante') || n.contains('entry') || n.contains('fundam')) {
      return const Color(0xFF10B981);
    }
    if (n.contains('asociado') || n.contains('associate')) {
      return const Color(0xFF3B82F6);
    }
    if (n.contains('profesional') || n.contains('specialty') || n.contains('expert')) {
      return const Color(0xFF8B5CF6);
    }
    return const Color(0xFF3B82F6);
  }

  dynamic obtenerRutaActiva() {
    if (rutas.isEmpty) return null;
    return rutas.firstWhere(
      (r) =>
          r['titulo_puesto'].toString().toLowerCase().contains(metaSeleccionada.split(' ')[0].toLowerCase()) &&
          r['perfil_origen'].toString().toLowerCase().contains(perfilSeleccionado.split(' ')[0].toLowerCase()),
      orElse: () => rutas.first,
    );
  }

  Future<void> _abrirEnlaceWeb(String? urlString) async {
    if (urlString == null || urlString.isEmpty) return;
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No se pudo abrir el enlace oficial')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final t = i18n[idiomaSeleccionado] ?? i18n['es']!;
    final rutaActiva = obtenerRutaActiva();

    String tituloAppBar = t['app_title']!;
    if (vistaActual == 1) tituloAppBar = t['menu_catalog']!;
    if (vistaActual == 2) tituloAppBar = t['vault_title']!;

    return Scaffold(
      appBar: AppBar(
        title: Text(tituloAppBar),
        elevation: 0,
      ),
      
      drawer: Drawer(
        backgroundColor: const Color(0xFF0F172A),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 50, 20, 20),
              color: const Color(0xFF1E293B),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nombreUsuario,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Formación: $perfilSeleccionado',
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF818CF8),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Objetivo: $metaSeleccionada',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF94A3B8),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),

            ListTile(
              leading: const Icon(Icons.map_outlined, color: Color(0xFF818CF8)),
              title: Text(t['menu_route']!),
              selected: vistaActual == 0,
              onTap: () {
                setState(() => vistaActual = 0);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.grid_view_rounded, color: Color(0xFF94A3B8)),
              title: Text(t['menu_catalog']!),
              selected: vistaActual == 1,
              onTap: () {
                setState(() => vistaActual = 1);
                Navigator.pop(context);
              },
            ),

            ListTile(
              leading: const Icon(Icons.folder_special_outlined, color: Colors.amberAccent),
              title: Row(
                children: [
                  Text(t['menu_vault']!),
                  if (certificadosGuardados.isNotEmpty) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.amberAccent.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '${certificadosGuardados.length}',
                        style: const TextStyle(color: Colors.amberAccent, fontSize: 11, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ],
              ),
              selected: vistaActual == 2,
              onTap: () {
                setState(() => vistaActual = 2);
                Navigator.pop(context);
              },
            ),

            const Spacer(),

            // TARJETA BUY ME A COFFEE
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFF59E0B).withOpacity(0.4)),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Text('☕', style: TextStyle(fontSize: 18)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          t['coffee_title']!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    t['coffee_sub']!,
                    style: const TextStyle(
                      color: Color(0xFF94A3B8),
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _abrirBuyMeACoffee,
                      icon: const Text('☕', style: TextStyle(fontSize: 16)),
                      label: Text(
                        t['coffee_btn']!,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                          fontSize: 12,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFF59E0B),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 8),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const Divider(color: Color(0xFF334155)),

            ListTile(
              leading: const Icon(Icons.tune_rounded, color: Color(0xFF94A3B8)),
              title: Text(t['btn_change']!),
              onTap: () {
                Navigator.pop(context);
                _mostrarFiltros(context, t);
              },
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  DropdownButton<String>(
                    value: idiomaSeleccionado,
                    underline: const SizedBox(),
                    dropdownColor: const Color(0xFF1E293B),
                    items: const [
                      DropdownMenuItem(value: 'es', child: Text('🇪🇸 ES', style: TextStyle(fontSize: 12))),
                      DropdownMenuItem(value: 'en_US', child: Text('🇺🇸 US', style: TextStyle(fontSize: 12))),
                      DropdownMenuItem(value: 'en_GB', child: Text('🇬🇧 UK', style: TextStyle(fontSize: 12))),
                    ],
                    onChanged: (v) async {
                      if (v != null) {
                        setState(() => idiomaSeleccionado = v);
                        final prefs = await SharedPreferences.getInstance();
                        await prefs.setString('user_idioma', v);
                      }
                    },
                  ),

                  DropdownButton<String>(
                    value: monedaSeleccionada,
                    underline: const SizedBox(),
                    dropdownColor: const Color(0xFF1E293B),
                    items: ['EUR', 'USD', 'GBP'].map((m) {
                      return DropdownMenuItem(
                        value: m,
                        child: Text('${simbolosMoneda[m]} $m', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                      );
                    }).toList(),
                    onChanged: (v) async {
                      if (v != null) {
                        setState(() => monedaSeleccionada = v);
                        final prefs = await SharedPreferences.getInstance();
                        await prefs.setString('user_moneda', v);
                      }
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),

      body: vistaActual == 0
          ? _buildVistaRutaActiva(t, rutaActiva)
          : vistaActual == 1
              ? _buildVistaCatalogoCompleto(t)
              : _buildVistaBovedaCertificados(t),
    );
  }

  Widget _buildVistaRutaActiva(Map<String, String> t, dynamic rutaActiva) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFF334155)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${t['origin_label']}: $perfilSeleccionado',
                        style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF818CF8)),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${t['target_label']}: $metaSeleccionada',
                        style: const TextStyle(fontSize: 12, color: Color(0xFFCBD5E1)),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.edit_outlined, size: 20, color: Color(0xFF818CF8)),
                  onPressed: () => _mostrarFiltros(context, t),
                )
              ],
            ),
          ),
          const SizedBox(height: 16),

          if (rutaActiva != null && rutaActiva['consejo_itinerario'] != null)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.amber.withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.amber.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.lightbulb_outline, color: Colors.amber, size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      rutaActiva['consejo_itinerario'],
                      style: const TextStyle(fontSize: 12, color: Colors.amberAccent),
                    ),
                  ),
                ],
              ),
            ),

          const SizedBox(height: 16),
          Text(t['recommended_steps']!, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),

          Expanded(
            child: rutaActiva == null
                ? const Center(child: Text('No route found'))
                : ListView.builder(
                    itemCount: (rutaActiva['pasos_certificaciones'] as List).length,
                    itemBuilder: (context, index) {
                      final certId = rutaActiva['pasos_certificaciones'][index];
                      final cert = certificaciones.firstWhere(
                        (c) => c['id'] == certId,
                        orElse: () => {'id': certId, 'nombre': certId, 'proveedor': 'Unknown', 'precio_usd': 0},
                      );

                      return _buildTarjetaCertificacion(cert, index + 1, t);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // CATÁLOGO COMPLETO CON BUSCADOR INCORPORADO
  Widget _buildVistaCatalogoCompleto(Map<String, String> t) {
    // 1. Filtrar la lista de certificaciones según la búsqueda ingresada
    final certificacionesFiltradas = certificaciones.where((cert) {
      final nombre = (cert['nombre'] ?? '').toString().toLowerCase();
      final proveedor = (cert['proveedor'] ?? '').toString().toLowerCase();
      final query = _filtroBusqueda.toLowerCase().trim();
      return nombre.contains(query) || proveedor.contains(query);
    }).toList();

    // 2. Agrupar las certificaciones filtradas por área/temario
    final Map<String, List<dynamic>> certificacionesPorArea = {};

    for (var cert in certificacionesFiltradas) {
      final area = cert['area'] ?? 'Otros';
      if (!certificacionesPorArea.containsKey(area)) {
        certificacionesPorArea[area] = [];
      }
      certificacionesPorArea[area]!.add(cert);
    }

    final Map<String, int> jerarquiaNivel = {
      'Principiante': 1,
      'Asociado': 2,
      'Profesional': 3,
    };

    certificacionesPorArea.forEach((area, lista) {
      lista.sort((a, b) {
        int nivelA = jerarquiaNivel[a['nivel']] ?? 99;
        int nivelB = jerarquiaNivel[b['nivel']] ?? 99;
        return nivelA.compareTo(nivelB);
      });
    });

    final ordenAreas = ['Cloud', 'DevOps', 'Ciberseguridad', 'Redes', 'Sistemas'];
    final areasOrdenadas = certificacionesPorArea.keys.toList()
      ..sort((a, b) {
        int indexA = ordenAreas.indexOf(a);
        int indexB = ordenAreas.indexOf(b);
        if (indexA == -1) indexA = 99;
        if (indexB == -1) indexB = 99;
        return indexA.compareTo(indexB);
      });

    return Column(
      children: [
        // CAMPO DE TEXTO DEL BUSCADOR
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: TextField(
            controller: _searchController,
            onChanged: (val) {
              setState(() {
                _filtroBusqueda = val;
              });
            },
            decoration: InputDecoration(
              hintText: t['search_hint'],
              hintStyle: const TextStyle(color: Color(0xFF64748B), fontSize: 13),
              prefixIcon: const Icon(Icons.search_rounded, color: Color(0xFF818CF8)),
              suffixIcon: _filtroBusqueda.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear_rounded, color: Color(0xFF94A3B8), size: 20),
                      onPressed: () {
                        _searchController.clear();
                        setState(() {
                          _filtroBusqueda = '';
                        });
                      },
                    )
                  : null,
              filled: true,
              fillColor: const Color(0xFF1E293B),
              contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFF334155)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFF334155)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFF818CF8)),
              ),
            ),
          ),
        ),

        // RESULTADOS DE BÚSQUEDA / LISTA CATEGORIZADA
        Expanded(
          child: certificacionesFiltradas.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Text(
                      t['no_search_results']!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 14),
                    ),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  itemCount: areasOrdenadas.length,
                  itemBuilder: (context, sectionIndex) {
                    final area = areasOrdenadas[sectionIndex];
                    final listaCertis = certificacionesPorArea[area]!;
                    final colorArea = _obtenerColorCategoria(area);

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 12, bottom: 8, left: 4),
                          child: Row(
                            children: [
                              Container(
                                width: 4,
                                height: 18,
                                decoration: BoxDecoration(
                                  color: colorArea,
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                area.toUpperCase(),
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.1,
                                  color: colorArea,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '(${listaCertis.length})',
                                style: const TextStyle(color: Color(0xFF64748B), fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                        ...listaCertis.map((cert) => _buildTarjetaCertificacion(cert, null, t)),
                        const SizedBox(height: 12),
                      ],
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildVistaBovedaCertificados(Map<String, String> t) {
    if (certificadosGuardados.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.folder_off_outlined, size: 80, color: Color(0xFF64748B)),
            const SizedBox(height: 20),
            Text(
              t['vault_empty']!,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Text(
              t['vault_empty_sub']!,
              style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 13),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6366F1),
                foregroundColor: Colors.white,
              ),
              icon: const Icon(Icons.map_outlined, size: 18),
              label: Text(t['menu_route']!),
              onPressed: () => setState(() => vistaActual = 0),
            ),
          ],
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: certificadosGuardados.entries.map((entry) {
        final certId = entry.key;
        final rutaArchivo = entry.value;
        final nombreArchivo = rutaArchivo.split('/').last;

        final cert = certificaciones.firstWhere(
          (c) => c['id'] == certId,
          orElse: () => {'id': certId, 'nombre': certId, 'proveedor': 'IT Provider'},
        );
        final String nombreCertCompleto = cert['nombre'] ?? certId;

        return Container(
          margin: const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFF10B981)),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => _mostrarOpcionesCertificadoGuardado(certId, nombreCertCompleto, rutaArchivo, t),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  children: [
                    const CircleAvatar(
                      backgroundColor: Color(0xFF10B981),
                      foregroundColor: Colors.white,
                      radius: 20,
                      child: Icon(Icons.verified_rounded, size: 22),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            nombreCertCompleto,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.white),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${cert['proveedor']} • $nombreArchivo',
                            style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 11),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent, size: 20),
                      onPressed: () => _eliminarCertificado(certId),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildTarjetaCertificacion(dynamic cert, int? numeroPaso, Map<String, String> t) {
    final certId = cert['id'] ?? cert['nombre'];
    final bool estaCompletada = certificadosGuardados.containsKey(certId);
    final colorBadge = estaCompletada ? const Color(0xFF10B981) : _obtenerColorCategoria(cert['area'] ?? cert['proveedor']);

    final String nivelTexto = cert['nivel'] ?? 'N/A';
    final Color colorNivel = _obtenerColorNivel(nivelTexto);

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: estaCompletada ? const Color(0xFF10B981) : const Color(0xFF334155),
          width: estaCompletada ? 1.5 : 1.0,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => _mostrarDetalleCertificacion(context, cert, t),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: colorBadge,
                  foregroundColor: Colors.white,
                  radius: 20,
                  child: estaCompletada
                      ? const Icon(Icons.check, size: 20)
                      : Text(
                          numeroPaso != null ? '$numeroPaso' : '${cert['proveedor']?[0] ?? 'C'}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                ),
                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        cert['nombre'] ?? 'Certificación',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Colors.white,
                          decoration: estaCompletada ? TextDecoration.lineThrough : null,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 3),

                      Text(
                        cert['proveedor'] ?? 'Proveedor no especificado',
                        style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 12),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),

                      Row(
                        children: [
                          Text(
                            _formatearPrecio(cert['precio_usd']),
                            style: const TextStyle(color: Color(0xFF34D399), fontSize: 12, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(width: 8),

                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: colorNivel.withOpacity(0.18),
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(color: colorNivel.withOpacity(0.4), width: 0.8),
                            ),
                            child: Text(
                              nivelTexto,
                              style: TextStyle(
                                color: colorNivel,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const Icon(Icons.chevron_right, color: Color(0xFF94A3B8), size: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _mostrarFiltros(BuildContext context, Map<String, String> t) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF0F172A),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(t['adjust_profile']!, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Text('${t['quiz_q1']}'),
            DropdownButtonFormField<String>(
              value: perfilSeleccionado,
              items: perfiles.map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(),
              onChanged: (v) => setState(() => perfilSeleccionado = v!),
            ),
            const SizedBox(height: 16),
            Text('${t['quiz_q2']}'),
            DropdownButtonFormField<String>(
              isExpanded: true,
              value: metaSeleccionada,
              items: metas.map((m) => DropdownMenuItem(value: m, child: Text(m, overflow: TextOverflow.ellipsis))).toList(),
              onChanged: (v) => setState(() => metaSeleccionada = v!),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(50)),
              onPressed: () {
                SharedPreferences.getInstance().then((prefs) {
                  prefs.setString('user_perfil', perfilSeleccionado);
                  prefs.setString('user_meta', metaSeleccionada);
                });
                Navigator.pop(context);
              },
              child: Text(t['btn_apply']!),
            )
          ],
        ),
      ),
    );
  }

  void _mostrarDetalleCertificacion(BuildContext context, dynamic cert, Map<String, String> t) {
    final certId = cert['id'] ?? cert['nombre'];
    
    final List<dynamic> recursos = cert['recursos_oficiales'] ?? [];
    
    String urlContenidos = cert['url_oficial'] ?? '';
    if (urlContenidos.isEmpty && recursos.isNotEmpty) {
      urlContenidos = recursos[0]['url'] ?? '';
    }
    if (urlContenidos.isEmpty) {
      urlContenidos = 'https://aws.amazon.com/es/certification/';
    }

    String urlExamen = cert['url_examen'] ?? '';
    if (urlExamen.isEmpty) {
      if (cert['proveedor'].toString().contains('Amazon')) {
        urlExamen = 'https://www.pearsonvue.com/us/en/aws.html';
      } else if (cert['proveedor'].toString().contains('Microsoft')) {
        urlExamen = 'https://home.pearsonvue.com/microsoft';
      } else if (cert['proveedor'].toString().contains('Cisco')) {
        urlExamen = 'https://home.pearsonvue.com/cisco';
      } else if (recursos.length > 1) {
        urlExamen = recursos[1]['url'] ?? urlContenidos;
      } else {
        urlExamen = urlContenidos;
      }
    }

    final String nivelTexto = cert['nivel'] ?? 'N/A';
    final Color colorNivel = _obtenerColorNivel(nivelTexto);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1E293B),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (bottomSheetContext) => StatefulBuilder(
        builder: (context, setModalState) {
          final bool estaCompletada = certificadosGuardados.containsKey(certId);
          final String? rutaArchivoLocal = certificadosGuardados[certId];

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(cert['nombre'] ?? '', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: colorNivel.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: colorNivel.withOpacity(0.5)),
                        ),
                        child: Text(
                          nivelTexto,
                          style: TextStyle(
                            color: colorNivel,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text('Proveedor: ${cert['proveedor']}', style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 13)),
                  const Divider(height: 24),

                  Text(
                    cert['descripcion_corta'] ?? 'Certificación oficial para validar competencias técnicas.',
                    style: const TextStyle(color: Color(0xFFCBD5E1), fontSize: 13),
                  ),
                  const SizedBox(height: 16),
                  
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F172A),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.sell_outlined, size: 18, color: Color(0xFF34D399)),
                        const SizedBox(width: 8),
                        Text('Precio oficial: ', style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 13)),
                        Text(
                          _formatearPrecio(cert['precio_usd']),
                          style: const TextStyle(color: Color(0xFF34D399), fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6366F1),
                      foregroundColor: Colors.white,
                      minimumSize: const Size.fromHeight(46),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    icon: const Icon(Icons.menu_book_rounded, size: 18),
                    label: Text(t['btn_contents']!),
                    onPressed: () => _abrirEnlaceWeb(urlContenidos),
                  ),
                  const SizedBox(height: 10),

                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(46),
                      side: const BorderSide(color: Color(0xFF818CF8)),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    icon: const Icon(Icons.shopping_cart_outlined, color: Color(0xFF818CF8), size: 18),
                    label: Text(t['btn_exam']!, style: const TextStyle(color: Color(0xFF818CF8), fontWeight: FontWeight.bold)),
                    onPressed: () => _abrirEnlaceWeb(urlExamen),
                  ),
                  const SizedBox(height: 10),

                  if (!estaCompletada)
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(46),
                        side: const BorderSide(color: Colors.amberAccent),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      icon: const Icon(Icons.upload_file_rounded, color: Colors.amberAccent, size: 18),
                      label: Text(
                        t['btn_upload']!,
                        style: const TextStyle(color: Colors.amberAccent, fontWeight: FontWeight.bold),
                      ),
                      onPressed: () async {
                        bool guardado = await _seleccionarYGuardarCertificado(certId);
                        if (guardado) {
                          setModalState(() {});
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('¡Diploma adjuntado con éxito! Certificación Aprobada 🏆'),
                              ),
                            );
                          }
                        }
                      },
                    )
                  else
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF10B981).withOpacity(0.12),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: const Color(0xFF10B981)),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.verified_rounded, color: Color(0xFF10B981), size: 20),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  t['cert_completed']!,
                                  style: const TextStyle(color: Color(0xFF10B981), fontWeight: FontWeight.bold),
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent, size: 20),
                                onPressed: () async {
                                  await _eliminarCertificado(certId);
                                  setModalState(() {});
                                },
                              )
                            ],
                          ),
                          if (rutaArchivoLocal != null) ...[
                            const SizedBox(height: 6),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'Archivo: ${rutaArchivoLocal.split('/').last}',
                                style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 11),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ]
                        ],
                      ),
                    ),

                  const SizedBox(height: 16),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}