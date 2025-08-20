import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLocaleStorageKey = '__locale_key__';

class FFLocalizations {
  FFLocalizations(this.locale);

  final Locale locale;

  static FFLocalizations of(BuildContext context) =>
      Localizations.of<FFLocalizations>(context, FFLocalizations)!;

  static List<String> languages() => ['es', 'en'];

  static late SharedPreferences _prefs;
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();
  static Future storeLocale(String locale) =>
      _prefs.setString(_kLocaleStorageKey, locale);
  static Locale? getStoredLocale() {
    final locale = _prefs.getString(_kLocaleStorageKey);
    return locale != null && locale.isNotEmpty ? createLocale(locale) : null;
  }

  String get languageCode => locale.toString();
  String? get languageShortCode =>
      _languagesWithShortCode.contains(locale.toString())
          ? '${locale.toString()}_short'
          : null;
  int get languageIndex => languages().contains(languageCode)
      ? languages().indexOf(languageCode)
      : 0;

  String getText(String key) =>
      (kTranslationsMap[key] ?? {})[locale.toString()] ?? '';

  String getVariableText({
    String? esText = '',
    String? enText = '',
  }) =>
      [esText, enText][languageIndex] ?? '';

  static const Set<String> _languagesWithShortCode = {
    'ar',
    'az',
    'ca',
    'cs',
    'da',
    'de',
    'dv',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'gr',
    'he',
    'hi',
    'hu',
    'it',
    'km',
    'ku',
    'mn',
    'ms',
    'no',
    'pt',
    'ro',
    'ru',
    'rw',
    'sv',
    'th',
    'uk',
    'vi',
  };
}

/// Used if the locale is not supported by GlobalMaterialLocalizations.
class FallbackMaterialLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(FallbackMaterialLocalizationDelegate old) => false;
}

/// Used if the locale is not supported by GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(FallbackCupertinoLocalizationDelegate old) => false;
}

class FFLocalizationsDelegate extends LocalizationsDelegate<FFLocalizations> {
  const FFLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<FFLocalizations> load(Locale locale) =>
      SynchronousFuture<FFLocalizations>(FFLocalizations(locale));

  @override
  bool shouldReload(FFLocalizationsDelegate old) => false;
}

Locale createLocale(String language) => language.contains('_')
    ? Locale.fromSubtags(
        languageCode: language.split('_').first,
        scriptCode: language.split('_').last,
      )
    : Locale(language);

bool _isSupportedLocale(Locale locale) {
  final language = locale.toString();
  return FFLocalizations.languages().contains(
    language.endsWith('_')
        ? language.substring(0, language.length - 1)
        : language,
  );
}

final kTranslationsMap = <Map<String, Map<String, String>>>[
  // SignUpPage
  {
    'n2nj38qf': {
      'es': 'Nombre Completo',
      'en': 'Full Name',
    },
    't3969ulu': {
      'es': 'Nombre Completo',
      'en': 'Full Name',
    },
    'sxrenesa': {
      'es': 'Correo Electrónico',
      'en': 'Email',
    },
    'keu5jg0v': {
      'es': 'Correo Electrónico',
      'en': 'Email',
    },
    'xty723of': {
      'es': 'Contraseña',
      'en': 'Password',
    },
    'pg6yupli': {
      'es': 'Contraseña',
      'en': 'Password',
    },
    'o90iwlf8': {
      'es': 'Confrimar Contraseña',
      'en': 'Confirm Password',
    },
    'ax4chyhp': {
      'es': 'Confirmar Contraseña',
      'en': 'Confirm Password',
    },
    '3al7g5sr': {
      'es': 'Fecha de Nacimiento',
      'en': 'Birthdate',
    },
    '4bsebmiv': {
      'es': 'dd/mm/yyyy',
      'en': 'dd/mm/yyyy',
    },
    'wzq4njp4': {
      'es': 'Rol',
      'en': 'Role',
    },
    'qsiq3cdv': {
      'es': 'Select...',
      'en': 'Select...',
    },
    'p6xukb2f': {
      'es': 'Search...',
      'en': 'Search...',
    },
    'r5e9qzou': {
      'es': 'Crear',
      'en': 'Create',
    },
    '2zxrexr3': {
      'es': 'Crear una Cuenta',
      'en': 'Create an Account',
    },
    'oevz52bc': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // SignInPage
  {
    'pmue3w8p': {
      'es': 'Correo Electrónico',
      'en': 'Email',
    },
    'zkljjw72': {
      'es': 'Correo Electrónico',
      'en': 'Email',
    },
    'axnaumgm': {
      'es': 'Contraseña',
      'en': 'Password',
    },
    'ahxzdhin': {
      'es': 'Contraseña',
      'en': 'Password',
    },
    'dx4h4efu': {
      'es': 'Acceder',
      'en': 'Access',
    },
    'ziha8w6m': {
      'es': '¿No tienes una cuenta?',
      'en': 'Don\'t have an account?',
    },
    'il936ih3': {
      'es': 'Crear Cuenta',
      'en': 'Create Account',
    },
    'vw4hbgfi': {
      'es': 'Acceder a Cuenta',
      'en': 'Access Account',
    },
    'h3g50noq': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // HomePage
  {
    'ro8bfldo': {
      'es': 'Hola, equipo 👋',
      'en': 'Hello, team 👋',
    },
    'agc000lm': {
      'es': 'Home',
      'en': 'Home',
    },
    '9i11sc81': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // SignOutPage
  {
    'ggx8no7r': {
      'es': '¿Quieres Cerrar Sesión?',
      'en': 'Do you want to log out?',
    },
    'l57nnmjk': {
      'es': 'Si cierras tu sesión actual, deberás iniciarla de nuevo.',
      'en':
          'If you log out of your current session, you\'ll need to log in again.',
    },
    'vkpsee63': {
      'es': 'Cerrar Sesión',
      'en': 'Log Out',
    },
    'twpxcqlu': {
      'es': 'Cerrar Sesión',
      'en': 'Log Out',
    },
    'j1m2upgn': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // CreateTaskPage
  {
    'ad0gestx': {
      'es': 'Tipo de emergencia',
      'en': 'Type of emergency',
    },
    'eie9yapz': {
      'es': 'Tipo de emergencia',
      'en': 'Type of emergency',
    },
    'a165scfm': {
      'es': 'Detalles',
      'en': 'Details',
    },
    '6al15tt8': {
      'es': 'Describa brevemente la situación',
      'en': 'Briefly describe the situation',
    },
    'fggccgky': {
      'es': ' Estado',
      'en': 'State',
    },
    '4b9w4k0s': {
      'es': 'Pending',
      'en': 'Pending',
    },
    '4nd7ttzt': {
      'es': 'Estado del reporte',
      'en': 'Report status',
    },
    'mzxqfzwy': {
      'es': 'Search...',
      'en': 'Search...',
    },
    'uhxvxxb6': {
      'es': 'Pending',
      'en': 'Pending',
    },
    'rs0lk2yf': {
      'es': 'Completed',
      'en': 'Completed',
    },
    'z8av5ivp': {
      'es': 'In Progress',
      'en': 'In Progress',
    },
    'kiq4igu3': {
      'es': 'Enviar Reporte',
      'en': 'Submit Report',
    },
    'zjd438sb': {
      'es': 'Crear Reporte',
      'en': 'Create Report',
    },
    '4220shrk': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // CapacitacionPage
  {
    'tuk9f4zl': {
      'es': 'Manuales',
      'en': 'Manuals',
    },
    '4vxd550q': {
      'es': 'Manejo de Quemaduras',
      'en': 'Burn Management',
    },
    'jsu0mhnb': {
      'es': 'Control de Signos Vitales',
      'en': 'Vital Signs Monitoring',
    },
    'rnjxqch8': {
      'es': 'Botiquín de Primeros Auxilios',
      'en': 'First Aid Kit',
    },
    'g2xna9fy': {
      'es': 'Protocolo de Evacuación',
      'en': 'Evacuation Protocol',
    },
    '4e6qi3ne': {
      'es': 'Manual de Emergencias Médicas',
      'en': 'Medical Emergency Manual',
    },
    'xs7xti0l': {
      'es': ' Movilización de Pacientes',
      'en': 'Patient Mobilization',
    },
    'ma13lilf': {
      'es': 'Videos',
      'en': 'Videos',
    },
    'lr37sti7': {
      'es': 'Quemaduras',
      'en': 'Burns',
    },
    'rcmj2ky0': {
      'es': 'Protocolo de Evacuación',
      'en': 'Evacuation Protocol',
    },
    '8b9w90ac': {
      'es': 'Movilización de Pacientes',
      'en': 'Patient Mobilization',
    },
    'l7flx07y': {
      'es': 'Capacitación',
      'en': 'Training',
    },
    '9on6sl8n': {
      'es': 'Shop',
      'en': 'Shop',
    },
  },
  // UnidadesPage
  {
    '111v18m4': {
      'es': 'Unidad San José',
      'en': 'San José Unit',
    },
    'xvlr76s5': {
      'es': 'Ambulancia Central',
      'en': 'Central Ambulance',
    },
    'olec3vyx': {
      'es':
          'Atención inmediata ante accidentes, traslados y emergencias médicas. Unidad disponible en zona centro de San José.\n',
      'en':
          'Immediate care for accidents, transfers, and medical emergencies. Unit available in downtown San José.',
    },
    '0qos6w21': {
      'es': 'Solicitar Unidad',
      'en': 'Request Unit',
    },
    'y7mb445j': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // ChatdelTurnoPage
  {
    'we8zt7xz': {
      'es': 'Conversaciones recientes entre personal en turno',
      'en': 'Recent conversations between staff on duty',
    },
    'q6tcti37': {
      'es': '👤 María Cordero  ',
      'en': '👤 María Cordero',
    },
    'lnsfhwla': {
      'es': 'Voy saliendo de Base Central. Llego en 10 min.',
      'en': 'I\'m leaving from Base Central. I\'ll be there in 10 minutes.',
    },
    'yhzpzyv1': {
      'es': '🕐 Hoy · 8:10 a.m.',
      'en': '🕐 Today · 8:10 a.m.',
    },
    'y84p125w': {
      'es': '👤 Carolina Mora',
      'en': '👤 Carolina Mora',
    },
    'vcsmp9zt': {
      'es':
          '¿Quién cubre la base de Escazú esta noche? No veo a nadie asignado',
      'en':
          'Who\'s covering the Escazú base tonight? I don\'t see anyone assigned.',
    },
    'h0e957za': {
      'es': '🕐 Hoy · 7:42 a.m.',
      'en': '🕐 Today · 7:42 a.m.',
    },
    'hg76c132': {
      'es': '👤 José Araya',
      'en': '👤 José Araya',
    },
    'fl1d7uyv': {
      'es': 'Ya entregué el informe de daños, lo subí al sistema',
      'en':
          'I have already submitted the damage report and uploaded it to the system.',
    },
    'f6v6ycm0': {
      'es': '🕐 Ayer · 6:45 p.m',
      'en': '🕐 Yesterday · 6:45 p.m.',
    },
    '3zqcomwp': {
      'es': '👤 Luis Vargas',
      'en': '👤 Luis Vargas',
    },
    '8av85b7z': {
      'es': 'Listo el parte del accidente en Pavas',
      'en': 'The accident report in Pavas is ready.',
    },
    'fumye05k': {
      'es': '🕐 Ayer · 5:18 p.m',
      'en': '🕐 Yesterday · 5:18 p.m.',
    },
    'm2izplqr': {
      'es': 'Enviar Mensaje',
      'en': 'Send Message',
    },
    'sowcwq68': {
      'es': 'Mensajes del Turno',
      'en': 'Shift Messages',
    },
    'vd1nte44': {
      'es': '__',
      'en': '__',
    },
  },
  // TurnosActualesPage
  {
    'cu4ucqck': {
      'es': 'Personal en turno activo',
      'en': 'Personnel on active duty',
    },
    'hynt1m25': {
      'es': 'Ingresar turno',
      'en': 'Enter shift',
    },
    'r3mvd1bb': {
      'es': 'Turnos Actuales',
      'en': 'Current Shifts',
    },
    'u8uwi484': {
      'es': '__',
      'en': '__',
    },
  },
  // SplashPage
  {
    'hh3uwtxc': {
      'es': 'Cruz Roja',
      'en': '',
    },
    'orfbj3r1': {
      'es':
          'Conectando unidades, personas y emergencias. Accedé a tu cuenta y continuá salvando vidas.',
      'en':
          'Connecting units, people, and emergencies. Log in to your account and continue saving lives.',
    },
    'gmwabdr5': {
      'es': 'Acceder',
      'en': 'Access',
    },
    'tns42a66': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // MovilizacionPage
  {
    '3eeu3kbg': {
      'es': 'Movilización de Pacientes',
      'en': 'Patient Mobilization',
    },
    'xdw6ke18': {
      'es':
          'La movilización de pacientes comprende maniobras y dispositivos para mover o trasladar a una persona de forma segura y digna. Se basa en evaluación primaria (A–B–C), protección de la columna ante sospecha de trauma, control del dolor, comunicación empática y coordinación del equipo. Su objetivo es prevenir daños, optimizar ventilación y perfusión y asegurar un traslado oportuno, con registro de las intervenciones y uso correcto de EPP.',
      'en':
          'Patient mobilization includes maneuvers and devices to move or transfer a person safely and with dignity. It is based on a primary assessment (A–B–C), spinal protection in the event of suspected trauma, pain control, empathetic communication, and team coordination. Its goal is to prevent injury, optimize ventilation and perfusion, and ensure timely transfer, with records of interventions and proper use of PPE.',
    },
    'cj6lm8jb': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // ProtocoloPage
  {
    'zomtfeqe': {
      'es': 'Protocolo de Evacuación',
      'en': 'Evacuation Protocol',
    },
    'ynfy32r3': {
      'es':
          'El protocolo de evacuación establece acciones claras para salir de forma segura ante una emergencia. Prioriza la vida, usa rutas señalizadas, punto de encuentro y conteo de personas, sin usar ascensores ni regresar al edificio hasta autorización.',
      'en':
          'The evacuation protocol establishes clear steps for exiting safely in the event of an emergency. Prioritize life, use marked routes, a meeting point, and a headcount, avoiding using elevators or returning to the building until authorized.',
    },
    'rt1gfxg2': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // QuemdurasPage
  {
    'lzsbzewg': {
      'es': 'Quemaduras',
      'en': 'Burns',
    },
    'nyylta4l': {
      'es':
          'La movilización de pacientes comprende maniobras y dispositivos para mover o trasladar a una persona de forma segura y digna. Se basa en evaluación primaria (A–B–C), protección de la columna ante sospecha de trauma, control del dolor, comunicación empática y coordinación del equipo. Su objetivo es prevenir daños, optimizar ventilación y perfusión y asegurar un traslado oportuno, con registro de las intervenciones y uso correcto de EPP.',
      'en':
          'Patient mobilization includes maneuvers and devices to move or transfer a person safely and with dignity. It is based on a primary assessment (A–B–C), spinal protection in the event of suspected trauma, pain control, empathetic communication, and team coordination. Its goal is to prevent injury, optimize ventilation and perfusion, and ensure timely transfer, with records of interventions and proper use of PPE.',
    },
    'gdszsmmf': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // ManualQuemaduraPage
  {
    '896opbtk': {
      'es': 'Evaluación inicial',
      'en': 'Initial evaluation',
    },
    'aeh0o8bd': {
      'es': 'Quemadura térmica',
      'en': 'Thermal burn',
    },
    'yfeoz1ux': {
      'es': 'Quemadura química',
      'en': 'Chemical burn',
    },
    'vl4hx47r': {
      'es': 'Quemadura eléctrica',
      'en': 'Electrical burn',
    },
    'a59s3ijd': {
      'es': 'Derivación urgente (Referir/911)',
      'en': 'Urgent Referral (Refer/911)',
    },
    'avkpk44m': {
      'es': 'Manual de Quemaduras',
      'en': 'Burn Manual',
    },
    'rxlwrtmb': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // ManualControlPage
  {
    'jluachgv': {
      'es': 'Evaluación inicial',
      'en': 'Initial evaluation',
    },
    'pjizvypw': {
      'es': 'Frecuencia cardiaca',
      'en': 'Heart rate',
    },
    '1uq0k2vo': {
      'es': 'Frecuencia respiratoria',
      'en': 'Respiratory rate',
    },
    '87yzsfxi': {
      'es': 'Presión arterial',
      'en': 'Blood pressure',
    },
    'ley2ku1n': {
      'es': 'Temperatura',
      'en': 'Temperature',
    },
    'o7ckksdp': {
      'es': 'Manual de Control de Signos',
      'en': 'Sign Control Manual',
    },
    'jsfuoiya': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // ManualBotiquinPage
  {
    'bbv1m154': {
      'es': 'Hemorragias',
      'en': 'Hemorrhages',
    },
    '9ig3xhys': {
      'es': 'Bioseguridad',
      'en': 'Biosecurity',
    },
    'fu6bm3hh': {
      'es': 'Inmovilización',
      'en': 'Immobilization',
    },
    '2vvw4yai': {
      'es': 'Desinfección y curación',
      'en': 'Disinfection and healing',
    },
    'b4q7ztq9': {
      'es': 'Instrumental y varios',
      'en': 'Instrumental and miscellaneous',
    },
    '0bzprbqn': {
      'es': 'Manual de Botiquín',
      'en': 'First Aid Kit Manual',
    },
    'iv7lywxl': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // ManualProtocolo
  {
    'x5qhdjxq': {
      'es': 'Activación de la emergencia',
      'en': 'Emergency activation',
    },
    'ag9liv1s': {
      'es': 'Roles y responsabilidades',
      'en': 'Roles and responsibilities',
    },
    'yf5b6jhq': {
      'es': 'Rutas y salidas de evacuación',
      'en': 'Evacuation routes and exits',
    },
    'zlbnu91v': {
      'es': 'Procedimiento durante la evacuación',
      'en': 'Procedure during evacuation',
    },
    'einsmftq': {
      'es': 'Extintores',
      'en': 'Fire extinguishers',
    },
    'g1cx0d1o': {
      'es': 'Manual de Protocolo',
      'en': 'Protocol Manual',
    },
    'c7eem5dc': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // ManualEmergenciasMedicas
  {
    'jjb2ez89': {
      'es': 'Evaluación primaria',
      'en': 'Primary assessment',
    },
    'utbkw2a4': {
      'es': 'RCP adulto',
      'en': 'Adult CPR',
    },
    'dkoxn70v': {
      'es': 'Obstrucción de vía aérea',
      'en': 'Airway obstruction',
    },
    'kj7celjk': {
      'es': 'Dificultad respiratoria',
      'en': 'Breathing difficulty',
    },
    'zsvxjozz': {
      'es': 'Convulsiones',
      'en': 'Seizures',
    },
    'lnf1xq0p': {
      'es': 'Manual de Emergencias',
      'en': 'Emergency Manual',
    },
    'nen421ai': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // ManualMovilizaciondePacientes
  {
    'daxecq0l': {
      'es': 'Seguridad de la escena y EPP',
      'en': 'Scene safety and PPE',
    },
    '068pfrdv': {
      'es': 'Evaluación y decisión de movilizar',
      'en': 'Evaluation and decision to mobilize',
    },
    'acl0gax8': {
      'es': 'Traslado cama',
      'en': 'Bed transfer',
    },
    '1t14c2up': {
      'es': 'Levantamiento desde el suelo',
      'en': 'Lifting from the ground',
    },
    'fqee4hwr': {
      'es': 'Dispositivos y fijación',
      'en': 'Devices and fixation',
    },
    'gzowmymy': {
      'es': 'Manual de Movilización',
      'en': 'Mobilization Manual',
    },
    'mjygojp9': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // CrearTurno
  {
    'ut9e57it': {
      'es': 'Rol',
      'en': 'Role',
    },
    'b59yysgr': {
      'es': 'Select...',
      'en': 'Select...',
    },
    'pu0plgmo': {
      'es': 'Search...',
      'en': 'Search...',
    },
    '88sfpu43': {
      'es': 'Option 1',
      'en': 'Option 1',
    },
    'bz4hi5hb': {
      'es': 'Option 2',
      'en': 'Option 2',
    },
    'kiwizi6g': {
      'es': 'Option 3',
      'en': 'Option 3',
    },
    '6q8s1uo6': {
      'es': 'Nombre del trabajador',
      'en': 'Worker\'s name',
    },
    '1m4zl9bu': {
      'es': 'Select...',
      'en': 'Select...',
    },
    'uxe9yapk': {
      'es': 'Search...',
      'en': 'Search...',
    },
    'njk81io2': {
      'es': 'Option 1',
      'en': 'Option 1',
    },
    '5eg8z0i2': {
      'es': 'Option 2',
      'en': 'Option 2',
    },
    'n4mb5zri': {
      'es': 'Option 3',
      'en': 'Option 3',
    },
    'mf3g9hj9': {
      'es': 'Fecha del turno',
      'en': 'Date of the shift',
    },
    '67rxqsh7': {
      'es': 'dd/mm/yyyy',
      'en': 'dd/mm/yyyy',
    },
    'ow1ohl70': {
      'es': 'Inicio del turno',
      'en': 'Start of shift',
    },
    '4k4amptd': {
      'es': 'HH:mm',
      'en': 'HH:mm',
    },
    'ec0g8l4g': {
      'es': 'Fin del turno',
      'en': 'End of the shift',
    },
    'ojeqt8ev': {
      'es': 'HH:mm',
      'en': 'HH:mm',
    },
    'vuc8gayx': {
      'es': 'Crear Turno',
      'en': 'Create Shift',
    },
    'i28iisnk': {
      'es': 'Crear Turno',
      'en': 'Create Shift',
    },
    '3rjtwntd': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // pagina_quemadura_termica
  {
    '8e8fajrt': {
      'es': 'Quemadura termica',
      'en': 'Thermal burn',
    },
    'gx4e3nm5': {
      'es':
          'Una quemadura térmica es una lesión en la piel y tejidos subyacentes causada por el contacto con una fuente de calor, como llamas, líquidos calientes, superficies calientes o vapor. Este tipo de quemadura puede variar desde leves, como quemaduras solares, hasta graves, como aquellas causadas por fuego o explosiones. \nCausas comunes de quemaduras térmicas:\nContacto con llamas: Incendios, velas, fogatas, etc.\nLíquidos calientes: Agua hirviendo, vapor, aceite caliente, etc.\nSuperficies calientes: Planchas, estufas, hornos, etc.\nExposición al sol: Quemaduras solares. \nTipos de quemaduras térmicas (según la profundidad):\nQuemaduras de primer grado:\nAfectan solo la capa externa de la piel, causando enrojecimiento, dolor leve e hinchazón.\nQuemaduras de segundo grado:\nAfectan tanto la capa externa como la subyacente de la piel, causando dolor intenso, ampollas, hinchazón y enrojecimiento.\nQuemaduras de tercer grado:\nAfectan todas las capas de la piel y pueden dañar los tejidos subyacentes, causando dolor mínimo, piel blanca, marrón o quemada, y en casos graves, daño nervioso. \nTratamiento:\nEl tratamiento de una quemadura térmica depende de su gravedad y extensión. En general, se recomienda enfriar la quemadura con agua fresca (no helada) durante varios minutos, proteger la herida con una venda estéril y buscar atención médica si la quemadura es profunda o extensa, según la Asociación Española de Pediatría (AEP). \nPrevención:\nMantener a los niños alejados de fuentes de calor, como estufas, hornos, líquidos calientes y fuego.\nInstalar detectores de humo y mantenerlos en buen estado.\nNo dejar velas encendidas sin supervisión.\nUsar protectores solares y ropa adecuada para protegerse del sol.\nTomar precauciones al cocinar y usar líquidos calientes',
      'en':
          'A thermal burn is an injury to the skin and underlying tissues caused by contact with a heat source, such as flames, hot liquids, hot surfaces, or steam. This type of burn can range from mild, such as sunburn, to severe, such as those caused by fire or explosions.\nCommon causes of thermal burns:\nContact with flames: Fires, candles, campfires, etc.\nHot liquids: Boiling water, steam, hot oil, etc.\nHot surfaces: Irons, stoves, ovens, etc.\nSun exposure: Sunburn.\nTypes of thermal burns (based on depth):\nFirst-degree burns:\nAffect only the outer layer of skin, causing redness, mild pain, and swelling.\nSecond-degree burns:\nAffect both the outer and underlying layers of skin, causing severe pain, blistering, swelling, and redness.\nThird-degree burns:\nThese affect all layers of the skin and can damage underlying tissues, causing minimal pain, white, brown, or burned skin, and in severe cases, nerve damage.\nTreatment:\nTreatment of a thermal burn depends on its severity and extent. In general, it is recommended to cool the burn with cool (not ice-cold) water for several minutes, protect the wound with a sterile bandage, and seek medical attention if the burn is deep or extensive, according to the Spanish Association of Pediatrics (AEP).\nPrevention:\nKeep children away from heat sources, such as stoves, ovens, hot liquids, and open flames.\nInstall smoke detectors and keep them in good working order.\nDo not leave burning candles unattended.\nUse sunscreen and appropriate clothing to protect yourself from the sun.\nTake precautions when cooking and using hot liquids.',
    },
    'iv4mev6t': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // pagina_quemadura_quimica
  {
    '5hk8tje0': {
      'es': 'Quemadura Quimica',
      'en': 'Chemical Burn',
    },
    '6zkejfic': {
      'es':
          'Las quemaduras químicas son lesiones graves que requieren una actuación rápida y adecuada. A continuación, se presenta una capacitación breve sobre los primeros auxilios en caso de quemadura química. Es importante recordar que esta información no reemplaza la capacitación profesional y que, en caso de quemadura grave, se debe buscar atención médica de emergencia de inmediato.\nPrincipios clave:\n\nPrioridad: ¡Detener la quemadura!\nEl objetivo principal es eliminar el agente químico de la piel lo más rápido posible para evitar que siga dañando los tejidos.\nSeguridad personal:Antes de ayudar a la persona afectada, asegúrate de que no corres peligro. Usa equipo de protección personal (EPP) como guantes, gafas y ropa protectora si la situación lo requiere.\nAgua, agua, y más agua:El agua es el tratamiento más eficaz para la mayoría de las quemaduras químicas. El enjuague debe ser abundante y prolongado.\n\nPasos a seguir:\n\n1.  Eliminar la causa:Si es un polvo, cepíllalo suavemente y con cuidado antes de usar agua para evitar que la reacción química se intensifique. Si es un líquido, retira el exceso con una tela absorbente.\n2.  Retirar la ropa y joyas: Quita rápidamente la ropa, joyas, cinturones, zapatos y cualquier otro elemento que haya estado en contacto con la sustancia química. Hazlo con cuidado para no irritar más la piel.\n3.  Enjuagar con agua:\n    * Mantén la zona afectada bajo un chorro de agua fría (no helada) durante al menos 20 minutos.\n    * No uses un chorro de agua fuerte para no dañar más la piel.\n    * Si la quemadura está en la cara o los ojos, enjuaga con abundante agua, manteniendo los párpados abiertos si es en los ojos.\n    * Si la quemadura es grande, usa una ducha de emergencia si está disponible.\n4.  **Cubrir la quemadura:**\n    * Después del enjuague, cubre la zona con un apósito estéril seco o con una tela limpia (como una sábana).\n    * Evita usar algodón, cremas, ungüentos o hielo directamente sobre la quemadura.\n    * Si los dedos de las manos o los pies están quemados, sepáralos con gasas limpias y secas.\n5.  Buscar ayuda médica:\n    * Las quemaduras químicas siempre requieren atención médica. Llama a los servicios de emergencia (911 o el número local) o traslada a la persona a un centro médico.\n    * Si es posible, lleva el envase o la ficha de seguridad de la sustancia química (MSDS) para que los profesionales médicos sepan qué producto fue el causante de la quemadura.\n6.  Controlar el estado de la persona:\n    Observa si la persona presenta signos de shock (piel fría y húmeda, pulso débil, respiración superficial).\n    * Mantén a la persona tranquila y abrígala para evitar la pérdida de calor corporal.\n\nQué NO hacer:\n\n* No apliques ungüentos, cremas, ni remedios caseros.\n* No intentes neutralizar la sustancia química con otra sustancia. Esto puede causar una reacción aún más fuerte.\n* No rompas las ampollas.\n* No intentes despegar la ropa que esté adherida a la quemadura.\n* No dejes a la persona sola.\n* No enfríes demasiado a la persona, solo la zona afectada.',
      'en':
          'Chemical burns are serious injuries that require quick and appropriate action. Below is a brief chemical burn first aid training. It is important to remember that this information does not replace professional training and that, in the event of a serious burn, emergency medical attention should be sought immediately.\nKey Principles:\n\nPriority: Stop the Burn!\nThe primary objective is to remove the chemical from the skin as quickly as possible to prevent further tissue damage.\nPersonal Safety: Before assisting the affected person, make sure you are not in danger. Wear personal protective equipment (PPE) such as gloves, eyewear, and protective clothing if the situation requires it.\nWater, water, and more water: Water is the most effective treatment for most chemical burns. Rinse thoroughly and thoroughly.\n\nSteps to Follow:\n\n1. Remove the cause: If it is a powder, gently and carefully brush it off before using water to prevent the chemical reaction from intensifying. If it\'s a liquid, remove the excess with an absorbent cloth.\n2. Remove clothing and jewelry: Quickly remove clothing, jewelry, belts, shoes, and any other items that may have come into contact with the chemical. Do this carefully to avoid further skin irritation.\n3. Rinse with water:\n* Hold the affected area under cool (not ice-cold) water for at least 20 minutes.\n* Do not use a strong stream of water to avoid further damage to the skin.\n* If the burn is on the face or eyes, rinse with plenty of water, keeping the eyelids open if it is on the eyes.\n* If the burn is large, use an emergency shower if available.\n4. Cover the burn:\n* After rinsing, cover the area with a dry, sterile dressing or a clean cloth (such as a sheet).\n* Avoid using cotton, creams, ointments, or ice directly on the burn.\n* If fingers or toes are burned, separate them with clean, dry gauze.\n5. Seek medical help:\n* Chemical burns always require medical attention. Call emergency services (911 or local number) or take the person to a medical center.\n* If possible, bring the chemical container or material safety data sheet (MSDS) so medical professionals know which product caused the burn.\n6. Monitor the person\'s condition:\nObserve the person for signs of shock (cold, clammy skin, weak pulse, shallow breathing).\n* Keep the person calm and keep them warm to prevent loss of body heat.\n\nWhat NOT to do:\n\n* Do not apply ointments, creams, or home remedies.\n* Do not try to neutralize the chemical with another substance. This can cause an even more severe reaction.\n* Do not break blisters.\n* Do not try to remove clothing that is stuck to the burn.\n* Do not leave the person alone.\n* Do not overcool the person, only the affected area.',
    },
    '911s3bgi': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // pagina_quemadura_electrica
  {
    'yl7wt4x3': {
      'es': 'Quemadura Electrica',
      'en': 'Electrical Burn',
    },
    'zeelluxs': {
      'es':
          'Pasos de primeros auxilios\nGarantizar la seguridad: 🚨\n\nDesconecta la fuente de energía (baja el interruptor, desenchufa el aparato).\n\nSi no puedes, separa a la persona del contacto eléctrico usando un objeto seco y no conductor.\n\nNO toques a la persona con las manos desnudas si aún está en contacto con la corriente.\n\nLlamar a emergencias:\n\nLlama inmediatamente a los servicios de emergencia (como el 911).\n\nLas quemaduras eléctricas pueden causar un daño interno severo, incluso si las quemaduras externas parecen leves. Es fundamental que un profesional médico evalúe a la víctima.\n\nEvaluar a la víctima:\n\nVerifica si la persona está consciente y si respira.\n\nSi no respira o no tiene pulso, y estás entrenado, inicia la reanimación cardiopulmonar (RCP) inmediatamente.\n\nTratar la quemadura:\n\nUna vez que la persona esté a salvo y la fuente de electricidad esté desconectada, busca las zonas de entrada y salida de la corriente, que suelen ser más oscuras o carbonizadas. El daño interno puede ser mucho mayor que el que se ve en la piel.\n\nCubre las quemaduras con un apósito estéril, una gasa o un paño limpio y seco.\n\nNo uses toallas o mantas, ya que las fibras pueden adherirse a las quemaduras.\n\nNo apliques ungüentos, hielo o remedios caseros.\n\nMonitorear a la persona:\n\nMantén a la persona acostada con las piernas elevadas, si es posible, para ayudar a prevenir el shock.\n\nCúbrela con una manta para mantenerla caliente y evitar la hipotermia.\n\nPermanece con la víctima hasta que llegue la ayuda profesional, observando su estado de conciencia y respiración.\n\nQué NO hacer:\nNo toques a la persona con tus manos desnudas si sigue en contacto con la corriente.\n\nNo muevas a la persona a menos que sea absolutamente necesario para sacarla de peligro.\n\nNo retires la ropa o las joyas que estén pegadas a las quemaduras.\n\nNo apliques cremas, ungüentos ni hielo en la quemadura.\n\nNo rompas las ampollas.',
      'en':
          'First Aid Steps\nEnsure Safety: 🚨\n\nDisconnect the power source (turn off the switch, unplug the appliance).\n\nIf you can\'t, remove the person from the electrical outlet using a dry, non-conductive object.\n\nDO NOT touch the person with your bare hands if they are still energized.\n\nCall Emergency Services:\n\nImmediately call emergency services (such as 911).\n\nElectrical burns can cause severe internal damage, even if the external burns appear minor. It is essential that a medical professional evaluate the victim.\n\nAssess the Victim:\n\nCheck if the person is conscious and breathing.\n\nIf they are not breathing or have no pulse, and you are trained, begin cardiopulmonary resuscitation (CPR) immediately.\n\nTreating the Burn:\n\nOnce the person is safe and the electrical source is disconnected, look for the areas where the current entered and exited, which are usually darker or charred. Internal damage can be much more extensive than what is seen on the skin.\n\nCover burns with a sterile dressing, gauze, or a clean, dry cloth.\n\nDo not use towels or blankets, as fibers can adhere to the burns.\n\nDo not apply ointments, ice, or home remedies.\n\nMonitor the Person:\n\nKeep the person lying down with their legs elevated, if possible, to help prevent shock.\n\nCover them with a blanket to keep them warm and prevent hypothermia.\n\nStay with the victim until professional help arrives, monitoring their consciousness and breathing.\n\nWhat NOT to Do:\nDo not touch the person with your bare hands if they are still in contact with the current.\n\nDo not move the person unless absolutely necessary to get them out of danger.\n\nDo not remove clothing or jewelry that is stuck to the burn.\n\nDo not apply creams, ointments, or ice to the burn.\n\nDo not break the blisters.',
    },
    'rnfutyrj': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // pagina_quemadura_911
  {
    'ppnw14g3': {
      'es': 'Derivacion al 911/Referir',
      'en': '911 Referral',
    },
    '5juur52c': {
      'es':
          'Cuando llamas al 911 (o al número de emergencias local) para reportar una emergencia, es fundamental proporcionar información clara y precisa para que los servicios de emergencia puedan responder de manera rápida y efectiva. A continuación se presenta una guía sobre qué decir y cómo actuar durante la llamada.\n\nPuntos Clave para la llamada al 911\n\n1.  Identifícate y mantén la calma:\n    * Mantente tranquilo y habla con claridad. El operador necesita entenderte.\n    * Indica que tienes una emergencia y, si es posible, proporciona tu nombre.\n\n2.  Proporciona la ubicación exacta:\n    Este es el dato más importante.Di la dirección completa: calle, número, ciudad, y cualquier referencia visual (p.ej., \"frente a la gasolinera\", \"al lado del parque\").\n    * Si no conoces la dirección exacta, describe el lugar lo mejor que puedas: \"estamos en la autopista, en el kilómetro 50, en el carril sur\".\n    * Si estás llamando desde un teléfono móvil, el operador podría tener una ubicación aproximada, pero siempre es mejor confirmarla.\n\n3.  Describe la emergencia:\n    * Sé específico y conciso. Describe lo que está ocurriendo.\n    * Ejemplos: \"Hay un incendio en el edificio\", \"un accidente de tráfico con varias personas heridas\", \"una persona tiene un ataque al corazón\".\n    * En el caso de una quemadura, di: \"una persona tiene una quemadura química/eléctrica grave\", \"el brazo de mi amigo está en llamas\".\n\n4.  Describe el estado de la víctima (o las víctimas):\n    * Informa cuántas personas están afectadas.\n    * Describe la edad aproximada y el sexo de la persona, si es relevante.\n    * Describe el estado de la persona: ¿está consciente?, ¿respira?, ¿sangra?, ¿cuáles son los síntomas que presenta?\n\n5.  **Proporciona detalles adicionales:**\n    * ¿Existe algún riesgo para el personal de emergencia? (p.ej., \"el edificio está a punto de colapsar\", \"hay cables de alta tensión caídos\").\n    * ¿Qué tipo de ayuda necesitas? (ambulancia, bomberos, policía).\n\n Referir a la persona a un centro de salud\n\nDespués de la llamada al 911, es importante prepararse para la llegada de los servicios de emergencia. Sin embargo, en algunos casos, especialmente si la quemadura es menor, se podría considerar trasladar a la persona por cuenta propia a un centro de salud.\n\n**Condiciones en las que se debe llamar al 911 (no transportar por cuenta propia):**\n\n* Cualquier quemadura eléctrica.\n* Quemaduras de tercer grado** (piel carbonizada, blanca o con aspecto de cuero).\n*Quemaduras en áreas críticas:cara, manos, pies, genitales o articulaciones principales.\n* Quemaduras químicas que sean grandes o que la sustancia sea desconocida.\n* Si la víctima es un niño (menor de 5 años) o un adulto mayor.\n* Si la quemadura cubre un área grande del cuerpo (más grande que la palma de la mano de la víctima).\n* Si la víctima tiene dificultad para respirar o está en shock.\n* Si sospechas de un daño interno (en el caso de quemaduras eléctricas).\n\nSi decides transportar a la persona (solo en casos de quemaduras leves):\n\n* Estabiliza a la persona** y haz los primeros auxilios necesarios (como enjuagar la quemadura química).\n* Conduce con cuidado y rápido a la clínica u hospital más cercano.\n* Si es posible, llama al centro de salud con antelación para avisar que vas en camino.',
      'en':
          'When you call 911 (or your local emergency number) to report an emergency, it\'s critical to provide clear and accurate information so emergency services can respond quickly and effectively. Below is a guide on what to say and how to act during the call.\n\nKey Points for Calling 911\n\n1. Identify yourself and remain calm:\n* Remain calm and speak clearly. The operator needs to understand you.\n* State that you have an emergency and, if possible, provide your name.\n\n2. Provide the exact location:\nThis is the most important piece of information. Provide the complete address: street, number, city, and any visual references (e.g., \"in front of the gas station,\" \"next to the park\").\n* If you don\'t know the exact address, describe the location as best you can: \"We\'re on the highway, at mile marker 50, in the southbound lane.\"\n* If you\'re calling from a mobile phone, the operator may have an approximate location, but it\'s always best to confirm it.\n\n3. Describe the emergency:\n* Be specific and concise. Describe what is happening.\n* Examples: \"There is a fire in the building,\" \"a traffic accident with several people injured,\" \"a person is having a heart attack.\"\n* In the case of a burn, say: \"A person has a severe chemical/electrical burn,\" \"My friend\'s arm is on fire.\"\n\n4. Describe the condition of the victim(s):\n* State how many people are affected.\n* Describe the approximate age and sex of the person, if relevant.\n* Describe the person\'s condition: Are they conscious? Are they breathing? Are they bleeding? What symptoms are they experiencing?\n\n5. **Provide additional details:**\n* Is there any risk to emergency personnel? (e.g., \"the building is about to collapse,\" \"there are downed power lines\").\n* What type of help do you need? (ambulance, fire department, police)\n\nRefer the person to a health center\n\nAfter calling 911, it is important to prepare for the arrival of emergency services. However, in some cases, especially if the burn is minor, self-transport may be considered.\n\n**Conditions in which you should call 911 (do not self-transport):**\n\n* Any electrical burn.\n* Third-degree burns** (charred, white, or leathery skin).\n* Burns in critical areas: face, hands, feet, genitals, or major joints.\n* Chemical burns that are large or the substance is unknown.\n* If the victim is a child (under 5 years old) or an older adult.\n* If the burn covers a large area of the body (larger than the palm of the victim\'s hand).\n* If the victim has difficulty breathing or is in shock.\n* If you suspect internal damage (in the case of electrical burns).\n\nIf you decide to transport the person (only in cases of minor burns):\n\n* Stabilize the person** and perform necessary first aid (such as rinsing the chemical burn).\n* Drive carefully and quickly to the nearest clinic or hospital.\n* If possible, call the health center in advance to let them know you are on your way.',
    },
    'ihkhkibm': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // pagina_quemadura_eval_inicial
  {
    'c7ozhibt': {
      'es': 'Evaluación inicial',
      'en': 'Initial evaluation',
    },
    'rsptplt2': {
      'es':
          '1. Evaluación de la profundidad (Grado de la quemadura)\nLa profundidad de una quemadura indica qué tan profundo ha llegado el daño a través de las capas de la piel. Esto afecta el dolor, el aspecto de la quemadura y el tipo de tratamiento necesario.\n\nPrimer Grado (Quemadura superficial):\n\nCaracterísticas: Afecta solo la capa más superficial de la piel (epidermis). La zona se ve roja, está dolorosa y puede estar ligeramente hinchada. No hay ampollas. Un ejemplo común es una quemadura de sol leve.\n\nPronóstico: Generalmente se cura en 3 a 6 días sin dejar cicatriz.\n\nSegundo Grado (Quemadura de espesor parcial):\n\nCaracterísticas: Afecta la epidermis y parte de la siguiente capa (dermis). La zona se ve roja, con ampollas y es muy dolorosa. La piel quemada puede tener un aspecto húmedo o brillante.\n\nPronóstico: La curación puede tardar de 1 a 3 semanas. Las quemaduras de segundo grado profundas pueden dejar cicatrices.\n\nTercer Grado (Quemadura de espesor total):\n\nCaracterísticas: Afecta todas las capas de la piel y puede llegar a la grasa, el músculo o incluso el hueso. La zona puede verse blanca, negra (carbonizada), marrón o con un aspecto de cuero seco.\n\nPronóstico: Las quemaduras de tercer grado no duelen en la zona central porque los nervios han sido destruidos. Requieren atención médica inmediata y, a menudo, injertos de piel para sanar.\n\n2. Evaluación de la extensión (Porcentaje de la superficie corporal quemada)\nLa extensión se refiere al tamaño del área quemada y se mide como un porcentaje de la superficie total del cuerpo. Un método rápido y común para adultos es la Regla de los Nueve de Wallace:\n\nCabeza y cuello: 9%\n\nCada brazo: 9%\n\nParte anterior del tronco: 18%\n\nParte posterior del tronco: 18%\n\nCada pierna: 18%\n\nÁrea genital: 1%\n\nPara los niños, las proporciones son diferentes debido a que la cabeza es más grande y las extremidades son más cortas.\n\nUna manera más simple y rápida para cualquier edad es usar la \"regla de la palma de la mano\", donde la palma de la mano de la víctima (incluyendo los dedos) representa aproximadamente el 1% de su superficie corporal total.\n\n3. Evaluación de la localización\nLa ubicación de la quemadura es un factor crucial para determinar su gravedad. Las quemaduras en ciertas áreas se consideran graves, independientemente de su grado o extensión:\n\nCara y cuello: Pueden causar problemas respiratorios e hinchazón de las vías aéreas.\n\nManos y pies: Pueden afectar la función y el movimiento.\n\nGenitales y perineo: Tienen un alto riesgo de infección y pueden causar problemas a largo plazo.\n\nArticulaciones mayores (codos, rodillas, hombros): Pueden limitar el movimiento y causar deformidades.\n\nResumen de la gravedad de la quemadura\nLa combinación de estos tres factores (profundidad, extensión y localización) ayuda a clasificar la quemadura como menor, moderada o grave.\n\nQuemadura menor: Quemaduras de primer grado que no son extensas, o quemaduras de segundo grado que afectan un área menor al 15% del cuerpo en adultos (10% en niños) y que no están en áreas críticas.\n\nQuemadura mayor o grave: Cualquier quemadura de tercer grado, cualquier quemadura eléctrica, o quemaduras de segundo grado que cubran un área extensa o que afecten las áreas críticas mencionadas. Estas quemaduras requieren atención médica de emergencia y, a menudo, un centro especializado en quemados.',
      'en':
          '1. Assessing Depth (Burn Grade)\nThe depth of a burn indicates how deep the damage has penetrated through the layers of the skin. This affects pain, the appearance of the burn, and the type of treatment needed.\n\nFirst Degree (Superficial Burn):\n\nCharacteristics: Affects only the outermost layer of the skin (epidermis). The area appears red, is painful, and may be slightly swollen. There are no blisters. A common example is a mild sunburn.\n\nPrognosis: Usually heals in 3 to 6 days without scarring.\n\nSecond Degree (Partial Thickness Burn):\n\nCharacteristics: Affects the epidermis and part of the next layer (dermis). The area appears red, blistered, and is very painful. The burned skin may appear moist or shiny.\n\nPrognosis: Healing may take 1 to 3 weeks. Deep second-degree burns may leave scars.\n\nThird Degree (Full-Thickness Burn):\n\nCharacteristics: All layers of the skin are affected and can reach fat, muscle, or even bone. The area may appear white, black (charred), brown, or have the appearance of dry leather.\n\nPrognosis: Third-degree burns are painless in the central area because the nerves have been destroyed. They require immediate medical attention and often skin grafts to heal.\n\n2. Assessment of Extent (Percentage of Body Surface Area Burned)\nExtent refers to the size of the burned area and is measured as a percentage of the total body surface area. A quick and common method for adults is Wallace\'s Rule of Nines:\n\nHead and neck: 9%\n\nEach arm: 9%\n\nFront of trunk: 18%\n\nBack of trunk: 18%\n\nEach leg: 18%\n\nGenital area: 1%\n\nFor children, the proportions are different because their heads are larger and their limbs are shorter.\n\nA simpler and faster method for any age is to use the \"palm of the hand rule,\" where the victim\'s palm (including fingers) represents approximately 1% of their total body surface area.\n\n3. Assessing the location\nThe location of the burn is a crucial factor in determining its severity. Burns in certain areas are considered severe, regardless of their degree or extent:\n\nFace and neck: Can cause breathing problems and swelling of the airways.\n\nHands and feet: Can affect function and movement.\n\nGenitals and perineum: These are at high risk for infection and can cause long-term problems.\n\nMajor joints (elbows, knees, shoulders): These can limit movement and cause deformities.\n\nBurn Severity Summary\nThe combination of these three factors (depth, extent, and location) helps classify the burn as minor, moderate, or severe.\n\nMinor burn: First-degree burns that are not extensive, or second-degree burns that affect less than 15% of the body in adults (10% in children) and are not in critical areas.\n\nMajor or severe burn: Any third-degree burn, any electrical burn, or second-degree burns that cover a large area or affect the critical areas mentioned above. These burns require emergency medical attention and often a specialized burn center.',
    },
    'hd1wb19i': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // pagina_botiquin_hemorragia
  {
    'zsc3l01a': {
      'es': 'Hemorragias',
      'en': 'Hemorrhages',
    },
    'yrepf18i': {
      'es':
          'Controlar una hemorragia es una habilidad crucial en primeros auxilios que puede salvar una vida. La clave es actuar con rapidez, calma y aplicar la técnica correcta. A continuación, se presenta un esquema de capacitación básica para el control de hemorragias externas.\n\n1. Principios Fundamentales\nSeguridad de la escena: Antes de actuar, asegúrese de que el entorno sea seguro para usted y para la víctima.\n\nPriorizar la vida: Una hemorragia grave es una amenaza inmediata. Detener el sangrado es la primera prioridad después de asegurar la escena.\n\nEvaluación rápida: Identifique la fuente del sangrado y su gravedad. Un sangrado intenso, pulsátil o que empapa la ropa rápidamente es una emergencia que requiere atención inmediata.\n\n2. Pasos para el Control de la Hemorragia\nPaso 1: Aplicar presión directa\n\nEsta es la técnica más importante y efectiva para la mayoría de las hemorragias externas.\n\nPida ayuda: Si está solo, pida a alguien que llame a los servicios de emergencia (911, o el número local).\n\nPosición de la víctima: Recueste a la persona y tranquilícela.\n\nUse un apósito o paño limpio: Si es posible, use una gasa estéril o un paño limpio.\n\nPresione firmemente: Con la palma de la mano, aplique presión constante y directa sobre la herida. No levante el apósito para ver si el sangrado ha parado, ya que esto puede romper los coágulos que se están formando.\n\nSi el apósito se empapa: No lo retire. Simplemente coloque otro paño o gasa encima del primero y continúe aplicando presión.\n\nPaso 2: Elevar la extremidad (si es posible)\n\nSi la hemorragia se encuentra en una extremidad (brazo o pierna), elevar la zona afectada por encima del nivel del corazón puede ayudar a reducir el flujo de sangre.\n\nCombine la elevación con la presión directa.\n\nPaso 3: Vendaje compresivo\n\nUna vez que el sangrado ha disminuido, puede aplicar un vendaje para mantener la presión.\n\nManteniendo la presión sobre la herida, envuelva un vendaje (idealmente elástico) alrededor de la zona.\n\nAsegúrese de que el vendaje sea lo suficientemente ajustado para mantener la presión, pero no tanto como para cortar la circulación por completo. Los dedos o el área distal a la herida deben permanecer con color y temperatura normales.\n\n3. Técnicas Avanzadas y Consideraciones\nTorniquete: Un torniquete es una herramienta de último recurso para detener una hemorragia masiva en una extremidad cuando la presión directa no es suficiente, o si hay un riesgo inminente para la vida del rescatista. Solo debe ser usado por personas que hayan recibido una capacitación formal y con torniquetes comerciales. Nunca use un torniquete improvisado (cinturón, cuerda, bufanda), ya que pueden causar más daño a los tejidos. El torniquete debe colocarse por encima de la herida y la hora de aplicación debe anotarse claramente.\n\nEmpaquetamiento de la herida (\"Wound Packing\"): Esta técnica se usa para heridas profundas donde la presión directa no llega a la fuente del sangrado. Consiste en introducir una gasa hemostática (si está disponible) o una gasa estéril dentro de la herida y luego aplicar presión firme. Al igual que el torniquete, requiere una capacitación específica.\n\nObjetos incrustados: Si hay un objeto incrustado en la herida (cuchillo, trozo de madera), nunca lo retire. Esto podría causar un sangrado aún más grave. Aplique presión alrededor del objeto y asegúrelo en su lugar con apósitos voluminosos.',
      'en':
          'Controlling bleeding is a crucial first aid skill that can save a life. The key is to act quickly, calmly, and apply the correct technique. Below is a basic training outline for controlling external bleeding.\n\n1. Fundamental Principles\nScene Safety: Before acting, make sure the environment is safe for you and the victim.\n\nPrioritize Life: Severe bleeding is an immediate threat. Stopping the bleeding is the first priority after securing the scene.\n\nRapid Assessment: Identify the source of the bleeding and its severity. Bleeding that is severe, throbbing, or soaks clothing rapidly is an emergency that requires immediate attention.\n\n2. Steps to Hemorrhage Control\nStep 1: Apply Direct Pressure\n\nThis is the most important and effective technique for most external bleeding.\n\nCall for Help: If you are alone, have someone call emergency services (911 or the local number).\n\nVictim\'s Position: Lie the person down and reassure them.\n\nUse a clean dressing or cloth: If possible, use sterile gauze or a clean cloth.\n\nPress firmly: With the palm of your hand, apply steady, direct pressure to the wound. Do not lift the dressing to see if the bleeding has stopped, as this can break up any clots that are forming.\n\nIf the dressing becomes soaked: Do not remove it. Simply place another cloth or gauze on top of the first and continue applying pressure.\n\nStep 2: Elevate the Extremity (if possible)\n\nIf the bleeding is in an extremity (arm or leg), elevating the affected area above the level of the heart can help reduce blood flow.\n\nCombine elevation with direct pressure.\n\nStep 3: Pressure Bandage\n\nOnce the bleeding has slowed, you can apply a bandage to maintain pressure.\n\nMaintaining pressure on the wound, wrap a bandage (ideally elastic) around the area.\n\nMake sure the bandage is tight enough to maintain pressure, but not so tight as to completely cut off circulation. The fingers or area distal to the wound should remain normal in color and temperature.\n\n3. Advanced Techniques and Considerations\nTourniquet: A tourniquet is a last-resort tool for stopping massive bleeding in an extremity when direct pressure is not sufficient, or if there is an imminent risk to the rescuer\'s life. It should only be used by individuals who have received formal training and with commercial tourniquets. Never use an improvised tourniquet (belt, rope, scarf), as it can cause further tissue damage. The tourniquet should be placed above the wound, and the time of application should be clearly noted.\n\nWound Packing: This technique is used for deep wounds where direct pressure cannot reach the source of the bleeding. It consists of inserting a hemostatic dressing (if available) or sterile gauze into the wound and then applying firm pressure. Like a tourniquet, it requires specific training.\n\nEmbedded objects: If an object is embedded in the wound (a knife, a piece of wood), never remove it. This could cause even more severe bleeding. Apply pressure around the object and secure it in place with bulky dressings.',
    },
    '1ifgkzyj': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // pagina_botiquin_bioseguridad
  {
    'y3vxxneb': {
      'es': 'Bioseguridad en emergencias',
      'en': 'Biosecurity in emergencies',
    },
    'p9r895x3': {
      'es':
          'La bioseguridad en el contexto de las emergencias es un conjunto de protocolos y medidas preventivas que buscan proteger tanto al personal de primeros auxilios como a la persona afectada de la exposición a agentes biológicos (virus, bacterias, hongos, etc.) y fluidos corporales potencialmente infecciosos.\n\nEn situaciones de emergencia, la prioridad es atender a la víctima, pero nunca se debe comprometer la seguridad del rescatista. Aquí se describen los principios y medidas de bioseguridad esenciales.\n\n1. Principios Fundamentales de la Bioseguridad\nPrincipio de universalidad: Considere a todos los pacientes y sus fluidos corporales (sangre, saliva, orina, heces, secreciones) como potencialmente infecciosos, independientemente de su diagnóstico. Siempre use precauciones estándar.\n\nUso de barreras de protección: Utilice equipo de protección personal (EPP) para evitar el contacto directo con cualquier fluido corporal.\n\nManejo seguro de materiales cortopunzantes: Deseche de manera adecuada agujas, bisturís, vidrios rotos y otros objetos que puedan causar lesiones.\n\n2. Equipo de Protección Personal (EPP) Esencial\nEl EPP actúa como una barrera entre el rescatista y los posibles agentes infecciosos.\n\nGuantes desechables: Son la barrera más importante. Deben usarse en cualquier situación donde se pueda tener contacto con sangre, fluidos corporales, heridas o mucosas.\n\nMascarilla de protección: Previene la inhalación de partículas en el aire. Existen diferentes tipos, como las mascarillas quirúrgicas o las N95 (o equivalentes, como FFP2), que ofrecen un mayor nivel de filtración.\n\nProtección ocular: Las gafas de seguridad o protectores faciales evitan que salpicaduras de fluidos corporales entren en los ojos, que son una vía de entrada para muchos patógenos.\n\nBata o delantal impermeable: Protege la ropa y la piel de salpicaduras de sangre y otros fluidos.\n\n3. Protocolos de Actuación en la Emergencia\nEvaluación de la escena: Antes de acercarse a la víctima, evalúe los riesgos. Busque objetos punzocortantes, peligros ambientales y asegúrese de que la escena es segura para usted.\n\nColocación del EPP: Una vez que la escena es segura, póngase el EPP necesario antes de tocar a la víctima.\n\nManejo de heridas y fluidos:\n\nControl de hemorragias: Siempre use guantes al aplicar presión directa sobre una herida.\n\nLimpieza de la herida: Use gasas estériles y evite el contacto directo con la sangre.\n\nResiduos: Deseche todos los materiales contaminados (guantes, gasas, apósitos) en bolsas de plástico selladas o contenedores especiales.\n\nManejo de incidentes con objetos punzocortantes: Si tiene que manejar vidrios rotos o agujas, use pinzas. Nunca los manipule directamente con las manos. Deséchelos en un contenedor rígido y resistente a pinchazos.\n\nReanimación cardiopulmonar (RCP): Si es necesario realizar RCP, use una mascarilla de barrera con válvula unidireccional para evitar el contacto directo con la boca y los fluidos de la víctima.\n\n4. Acciones Posteriores a la Atención\nRetiro del EPP: Retírese los guantes de manera cuidadosa para evitar el contacto con la superficie exterior contaminada. El orden recomendado es: guantes, protección ocular, bata y, por último, la mascarilla.\n\nLavado de manos: Lávese las manos inmediatamente con agua y jabón después de quitarse el EPP. Si no hay acceso a agua, use un desinfectante de manos a base de alcohol.\n\nNotificación de exposición: Si su piel o mucosas (ojos, nariz, boca) han estado en contacto con fluidos corporales de la víctima, informe de inmediato a su supervisor o a un profesional de la salud para recibir la atención y seguimiento médico necesarios.\n\nLa bioseguridad no es una opción, es una responsabilidad. La correcta aplicación de estas medidas asegura la protección del rescatista y le permite brindar una ayuda efectiva y segura.',
      'en':
          'Biosafety in the context of emergencies is a set of protocols and preventive measures that seek to protect both first aid personnel and the affected person from exposure to biological agents (viruses, bacteria, fungi, etc.) and potentially infectious body fluids.\n\nIn emergency situations, the priority is caring for the victim, but the safety of the rescuer should never be compromised. The essential biosafety principles and measures are described here.\n\n1. Fundamental Principles of Biosafety\nPrinciple of Universality: Consider all patients and their body fluids (blood, saliva, urine, feces, secretions) as potentially infectious, regardless of their diagnosis. Always use standard precautions.\n\nUse of protective barriers: Use personal protective equipment (PPE) to avoid direct contact with any body fluids.\n\nSafe handling of sharps: Properly dispose of needles, scalpels, broken glass, and other objects that can cause injury.\n\n2. Essential Personal Protective Equipment (PPE)\nPPE acts as a barrier between the rescuer and potential infectious agents.\n\nDisposable gloves: These are the most important barrier. They should be worn in any situation where contact with blood, body fluids, wounds, or mucous membranes may occur.\n\nProtective mask: Prevents inhalation of airborne particles. Different types exist, such as surgical masks or N95 masks (or equivalent, such as FFP2 masks), which offer a higher level of filtration.\n\nEye protection: Safety goggles or face shields prevent splashes of body fluids from entering the eyes, which are an entry point for many pathogens.\n\nWaterproof gown or apron: Protects clothing and skin from splashes of blood and other fluids.\n\n3. Emergency Response Protocols\nScene assessment: Before approaching the victim, assess the risks. Look for sharps and environmental hazards, and ensure the scene is safe for you.\n\nPPE Donning: Once the scene is secure, put on the necessary PPE before touching the victim.\n\nWound and Fluid Management:\n\nBleeding Control: Always wear gloves when applying direct pressure to a wound.\n\nWound Cleaning: Use sterile gauze and avoid direct contact with blood.\n\nWaste: Dispose of all contaminated materials (gloves, gauze, dressings) in sealed plastic bags or special containers.\n\nSharps Incident Management: If you must handle broken glass or needles, use tweezers. Never handle them directly with your hands. Dispose of them in a rigid, puncture-resistant container.\n\nCardiopulmonary Resuscitation (CPR): If CPR is necessary, use a barrier mask with a one-way valve to avoid direct contact with the victim\'s mouth and fluids.\n\n4. Post-Care Actions\nRemoval of PPE: Carefully remove gloves to avoid contact with the contaminated outer surface. The recommended order is: gloves, eye protection, gown, and finally, the mask.\n\nHandwashing: Wash your hands immediately with soap and water after removing the PPE. If water is unavailable, use an alcohol-based hand sanitizer.\n\nExposure Notification: If your skin or mucous membranes (eyes, nose, mouth) have come into contact with the victim\'s body fluids, immediately inform your supervisor or a healthcare professional to receive the necessary medical care and follow-up.\n\nBiosecurity is not an option; it is a responsibility. Correct implementation of these measures ensures the protection of the rescuer and allows them to provide effective and safe assistance.',
    },
    'qj1nnhhm': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // pagina_botiquin_inmovilizacion
  {
    '92w8kcl0': {
      'es': 'Inmovilizacion',
      'en': 'Immobilization',
    },
    'mi9rbq02': {
      'es':
          'La inmovilización de una lesión es una técnica de primeros auxilios que tiene como objetivo prevenir un mayor daño en huesos, articulaciones o tejidos blandos. Se utiliza en casos de fracturas, luxaciones o esguinces graves. La inmovilización adecuada reduce el dolor, evita que los fragmentos de hueso lesionen nervios o vasos sanguíneos y facilita el traslado seguro del paciente.\n\n1. Principios Fundamentales de la Inmovilización\nEvaluación inicial: Antes de inmovilizar, evalúe la lesión. No mueva la extremidad a menos que sea absolutamente necesario para la seguridad del paciente. Si hay sangrado, contrólelo primero.\n\nReducción del dolor: La inmovilización correcta alivia el dolor al evitar el movimiento de la zona lesionada.\n\nPrevención de daño adicional: Una fractura inestable puede dañar los tejidos circundantes con el movimiento. La inmovilización previene este daño.\n\nPosición neutra: Inmovilice la extremidad en la posición en la que la encontró. Si la extremidad está en una posición antinatural o torcida, no intente enderezarla, ya que podría causar más daño.\n\nVerificación de la circulación: Después de inmovilizar, siempre verifique la circulación, la sensibilidad y el movimiento (CSM) de la extremidad distal a la lesión (por ejemplo, los dedos de la mano o del pie).\n\n2. Tipos de Inmovilización\na) Inmovilización de Extremidades Superiores (Brazo y Antebrazo)\nEvaluación: Revise la circulación (pulsos en la muñeca), sensibilidad (si puede sentir el tacto) y movimiento (si puede mover los dedos, aunque no lo haga si le causa dolor).\n\nPreparación de la férula: Puede usar una férula comercial o materiales improvisados como un periódico enrollado, una revista, o cartón. La férula debe ser lo suficientemente larga para inmovilizar la articulación por encima y por debajo de la fractura.\n\nColocación de la férula: Con cuidado, deslice la férula debajo de la extremidad lesionada. Si es posible, pida a alguien que sostenga la extremidad en una posición neutra mientras usted coloca la férula.\n\nAsegurar la férula: Use vendajes, cinta adhesiva o tiras de tela para asegurar la férula. No apriete demasiado. Evite colocar los vendajes directamente sobre la lesión.\n\nUso de cabestrillo: Una vez inmovilizado, use un cabestrillo para sostener el brazo y mantener la inmovilización. Un pañuelo o una bufanda grande pueden servir.\n\nb) Inmovilización de Extremidades Inferiores (Pierna y Tobillo)\nEvaluación: Revise la circulación (pulsos en el pie), la sensibilidad y el movimiento de los dedos del pie.\n\nPreparación de la férula: Use un objeto rígido y largo (como una tabla o un palo) que se extienda más allá de las articulaciones del tobillo y la rodilla.\n\nColocación de la férula: Con la ayuda de otra persona, coloque la férula a un lado de la pierna.\n\nAsegurar la férula: Fije la férula con vendajes o tiras de tela en varios puntos, evitando la zona de la fractura.\n\nInmovilización del tobillo: Si la lesión es en el tobillo, puede usar dos férulas (una a cada lado) y asegurarlas con vendajes.\n\nc) Inmovilización de la Columna Vertebral y el Cuello\n¡PRECAUCIÓN! La inmovilización de la columna cervical es una técnica avanzada. Solo debe ser realizada por personal capacitado. El manejo incorrecto puede causar parálisis o la muerte.\n\nSospecha de lesión: Siempre sospeche de una lesión en la columna vertebral si la persona ha sufrido un trauma de alta energía (caída de altura, accidente de tránsito) o tiene dolor de cuello o espalda.\n\nProtocolo: No mueva a la víctima. Pida a la persona que no mueva la cabeza, el cuello o la espalda.\n\nEstabilización manual: Un rescatista debe sostener manualmente la cabeza de la víctima en una posición neutra, sin aplicar fuerza, hasta que llegue personal médico especializado con equipos adecuados (collarín cervical, tabla espinal).\n\n3. Materiales para la Inmovilización\nFérulas comerciales: Existen férulas de diferentes tipos, como las férulas de aire o las moldeables.\n\nMateriales improvisados:\n\nRígidos: Palos, cartones, periódicos enrollados, revistas, ramas.\n\nBlandos: Ropa, mantas, cojines.\n\nVendaje: Vendas elásticas, tiras de tela, cinturones.\n\n4. Puntos Clave para Recordar\nNo intente enderezar la extremidad: Inmovilice en la posición en que la encontró.\n\nEvalúe constantemente: Revise la circulación, sensibilidad y movimiento después de inmovilizar.\n\nBusque ayuda profesional: La inmovilización es una medida temporal. El paciente siempre debe ser evaluado por un médico.\n\nPriorice la seguridad: La inmovilización del cuello y la columna vertebral es una tarea de alto riesgo. Deje que el personal profesional se encargue de ello.\n\nPara una formación completa, se recomienda encarecidamente inscribirse en un curso de primeros auxilios certificado, donde podrá practicar estas técnicas bajo la supervisión de instructores calificados.\n\n\n\n\n\n\n\n',
      'en':
          'Immobilization of an injury is a first aid technique that aims to prevent further damage to bones, joints, or soft tissues. It is used in cases of fractures, dislocations, or severe sprains. Proper immobilization reduces pain, prevents bone fragments from injuring nerves or blood vessels, and facilitates safe patient transfer.\n\n1. Fundamental Principles of Immobilization\nInitial Assessment: Before immobilizing, assess the injury. Do not move the limb unless absolutely necessary for the patient\'s safety. If bleeding is present, control it first.\n\nPain Reduction: Proper immobilization relieves pain by preventing movement of the injured area.\n\nPrevention of Further Damage: An unstable fracture can damage surrounding tissues with movement. Immobilization prevents this damage.\n\nNeutral Position: Immobilize the limb in the position in which it was found. If the limb is in an unnatural or twisted position, do not attempt to straighten it, as this could cause further damage.\n\nChecking Circulation: After immobilizing, always check the circulation, sensation, and movement (CSM) of the limb distal to the injury (e.g., fingers or toes).\n\n2. Types of Immobilization\na) Upper Extremity Immobilization (Arm and Forearm)\nAssessment: Check circulation (pulses in the wrist), sensation (if you can feel touch), and movement (if you can move your fingers, although not if it causes pain).\n\nPreparing the Splint: You can use a commercial splint or improvised materials such as a rolled-up newspaper, magazine, or cardboard. The splint should be long enough to immobilize the joint above and below the fracture.\n\nApplying the Splint: Carefully slide the splint under the injured limb. If possible, have someone hold the limb in a neutral position while you apply the splint.\n\nSecuring the Splint: Use bandages, adhesive tape, or strips of cloth to secure the splint. Do not apply too tightly. Avoid placing bandages directly over the injury.\n\nUsing a Sling: Once immobilized, use a sling to support the arm and maintain immobilization. A bandana or large scarf can help.\n\nb) Lower Extremity Immobilization (Leg and Ankle)\nAssessment: Check circulation (pulses in the foot), sensation, and movement of the toes.\n\nPreparing the Splint: Use a long, rigid object (such as a board or stick) that extends beyond the ankle and knee joints.\n\nApplying the Splint: With the help of another person, place the splint on the side of the leg.\n\nSecuring the Splint: Secure the splint with bandages or cloth strips at several points, avoiding the fracture area.\n\nAnkle Immobilization: If the injury is to the ankle, you can use two splints (one on each side) and secure them with bandages.\n\nc) Spinal and Neck Immobilization\nCAUTION! Cervical spine immobilization is an advanced technique. It should only be performed by trained personnel. Improper handling can cause paralysis or death.\n\nSuspected Injury: Always suspect a spinal cord injury if the person has suffered a high-energy trauma (fall from a height, traffic accident) or has neck or back pain.\n\nProtocol: Do not move the victim. Ask the person not to move their head, neck, or back.\n\nManual Stabilization: A rescuer should manually support the victim\'s head in a neutral position, without applying force, until specialized medical personnel arrive with appropriate equipment (cervical collar, spinal board).\n\n3. Immobilization Materials\nCommercial Splints: Different types of splints are available, such as air splints or moldable splints.\n\nImprovised Materials:\n\nHard: Sticks, cardboard, rolled-up newspapers, magazines, branches.\n\nSoft: Clothing, blankets, cushions.\n\nBandage: Elastic bandages, strips of cloth, belts.\n\n4. Key Points to Remember\nDo not attempt to straighten the limb: Immobilize it in the position you found it.\n\nConstantly Assess: Check circulation, sensation, and movement after immobilization.\n\nSeek Professional Help: Immobilization is a temporary measure. The patient should always be evaluated by a physician.\n\nPrioritize safety: Neck and spinal immobilization is a high-risk task. Let professional personnel handle it.\n\nFor complete training, it is highly recommended to enroll in a certified first aid course, where you can practice these techniques under the supervision of qualified instructors.',
    },
    't8yh1kxl': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // pagina_botiquin_curacion
  {
    'o3qt409y': {
      'es': 'Desinfeccion y Curacion',
      'en': 'Disinfection and Healing',
    },
    'zd55yls5': {
      'es':
          'La correcta desinfección y curación de heridas son pasos fundamentales en la atención de primeros auxilios. Un manejo adecuado previene infecciones, reduce el dolor y acelera el proceso de cicatrización. A continuación, se presenta una guía de capacitación básica sobre este tema.\n\n1. Desinfección de Heridas\nEl objetivo de la desinfección es limpiar la herida y eliminar los microorganismos (bacterias, virus, hongos) que pueden causar una infección.\n\nPaso a paso:\n\nLávese las manos: Antes de tocar la herida, lávese bien las manos con agua y jabón para evitar la transferencia de gérmenes. Si es posible, use guantes desechables.\n\nLimpie la herida: Use agua corriente (a ser posible, estéril) o solución salina para enjuagar la herida. Esto ayuda a eliminar la suciedad, los escombros y las bacterias superficiales.\n\nUse un antiséptico: Aplique un antiséptico como povidona yodada o clorhexidina. El peróxido de hidrógeno (agua oxigenada) y el alcohol no se recomiendan para heridas abiertas, ya que pueden dañar los tejidos sanos. Aplique el antiséptico desde el centro de la herida hacia afuera.\n\nSeque con cuidado: Use una gasa estéril para secar la herida con suaves toques. No frote, ya que podría irritar el tejido.\n\n2. Curación de Heridas\nUna vez desinfectada, la herida debe ser protegida para favorecer la cicatrización y evitar una nueva contaminación.\n\nPaso a paso:\n\nAplique un ungüento: Si tiene a la mano, puede aplicar una capa fina de pomada antibiótica. Esto ayuda a mantener la herida húmeda, lo cual es ideal para la cicatrización, y previene la infección.\n\nCubra la herida: Use una gasa estéril o un apósito adhesivo (curita) del tamaño adecuado. Asegúrese de que la gasa sea lo suficientemente grande para cubrir la herida completamente y que el adhesivo no quede sobre el área lesionada.\n\nFije el apósito: Use cinta adhesiva médica para asegurar la gasa. Si la herida es pequeña, una curita es suficiente.\n\nCambie el apósito: El apósito debe cambiarse al menos una vez al día, o con mayor frecuencia si se moja o se ensucia. Al cambiarlo, repita los pasos de limpieza y desinfección si es necesario.\n\nMonitoree la herida: Observe la herida para detectar signos de infección, como enrojecimiento, hinchazón, aumento del dolor, pus o un olor desagradable. Si observa alguno de estos síntomas, busque atención médica.\n\nPuntos Clave para Recordar\nPriorice la seguridad: Siempre lávese las manos y use guantes si es posible.\n\nNo use alcohol ni agua oxigenada para heridas abiertas.\n\nEvite el uso de algodón ya que puede dejar residuos en la herida.\n\nBusque atención médica si la herida es profunda, sangra abundantemente, no deja de sangrar, está en la cara o articulaciones, o si sospecha de una infección.\n\nEsta capacitación es un primer paso para la atención básica. Si desea profundizar en el tema o certificarse en primeros auxilios, le recomiendo buscar cursos con instituciones reconocidas en su área, como la Cruz Roja o la Media Luna Roja.',
      'en':
          'Proper wound disinfection and treatment are fundamental steps in first aid care. Proper handling prevents infection, reduces pain, and speeds the healing process. Below is a basic training guide on this topic.\n\n1. Wound Disinfection\nThe goal of disinfection is to clean the wound and eliminate microorganisms (bacteria, viruses, fungi) that can cause infection.\n\nStep by Step:\n\nWash your hands: Before touching the wound, wash your hands thoroughly with soap and water to prevent the transfer of germs. If possible, wear disposable gloves.\n\nClean the wound: Use running water (preferably sterile) or saline solution to rinse the wound. This helps remove dirt, debris, and surface bacteria.\n\nUse an antiseptic: Apply an antiseptic such as povidone-iodine or chlorhexidine. Hydrogen peroxide and alcohol are not recommended for open wounds, as they can damage healthy tissue. Apply the antiseptic from the center of the wound outward.\n\nDry carefully: Use sterile gauze to gently pat the wound dry. Do not rub, as this could irritate the tissue.\n\n2. Wound Healing\nOnce disinfected, the wound should be protected to promote healing and prevent recontamination.\n\nStep by step:\n\nApply ointment: If you have it on hand, you can apply a thin layer of antibiotic ointment. This helps keep the wound moist, which is ideal for healing, and prevents infection.\n\nCover the wound: Use sterile gauze or an adhesive bandage of the appropriate size. Make sure the gauze is large enough to cover the wound completely and that the adhesive does not remain on the injured area.\n\nSecure the dressing: Use medical tape to secure the gauze. If the wound is small, a bandage is sufficient.\n\nChange the dressing: The dressing should be changed at least once a day, or more frequently if it becomes wet or dirty. When changing it, repeat the cleaning and disinfection steps if necessary.\n\nMonitor the wound: Observe the wound for signs of infection, such as redness, swelling, increasing pain, pus, or an unpleasant odor. If you notice any of these symptoms, seek medical attention.\n\nKey Points to Remember\nPrioritize safety: Always wash your hands and wear gloves if possible.\n\nDo not use alcohol or hydrogen peroxide on open wounds.\n\nAvoid using cotton, as it can leave residue in the wound.\n\nSeek medical attention if the wound is deep, bleeds profusely, does not stop bleeding, is on the face or joints, or if you suspect an infection.\n\nThis training is a first step in basic care. If you\'d like to delve deeper into the subject or become certified in first aid, I recommend seeking courses from recognized institutions in your field, such as the Red Cross or Red Crescent.',
    },
    '0i82bhd9': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // pagina_botiquin_intrumental
  {
    'chvb4fat': {
      'es': 'Instrumental',
      'en': 'Instrumental',
    },
    'dna7lbq5': {
      'es':
          'El instrumental de primeros auxilios se refiere al conjunto de herramientas y materiales que se utilizan para brindar atención inmediata a una persona que ha sufrido un accidente o una enfermedad repentina. Estos elementos se encuentran organizados en lo que comúnmente se conoce como \"botiquín de primeros auxilios\".\n\nEl contenido de un botiquín puede variar dependiendo del entorno (casa, automóvil, oficina, etc.) y las necesidades específicas de las personas. Sin embargo, hay un conjunto de elementos básicos que son esenciales para la mayoría de las situaciones.\n\nA continuación, se detalla el instrumental de primeros auxilios más común y su uso:\n\n1. Elementos de Protección Personal\nGuantes desechables (de látex o nitrilo): Son fundamentales para proteger tanto al socorrista como a la víctima del contacto con sangre y otros fluidos corporales, previniendo la transmisión de enfermedades.\n\nMascarilla de protección facial: Se utiliza para realizar reanimación cardiopulmonar (RCP) boca a boca, evitando el contacto directo con la persona.\n\n2. Instrumental para Curación de Heridas\nGasas estériles: Se usan para limpiar, cubrir heridas y aplicar presión directa para controlar hemorragias. Vienen en diferentes tamaños.\n\nVendas elásticas y de gasa: Sirven para sujetar apósitos, aplicar presión en heridas y realizar vendajes compresivos o de inmovilización.\n\nApósitos adhesivos (curitas): Vienen en varios tamaños y se usan para cubrir pequeñas heridas o cortes.\n\nEsparadrapo o cinta adhesiva médica: Para fijar gasas, vendajes y apósitos.\n\nAlgodón: Aunque no se recomienda su uso directamente en heridas abiertas (ya que puede dejar residuos), es útil para aplicar antisépticos en la piel sana o limpiar instrumental.\n\n3. Instrumental de Corte y Manipulación\nTijeras de punta roma o de botón: Son esenciales para cortar vendas, gasas, ropa de la víctima (en caso de ser necesario para exponer una herida) y otros materiales de curación sin riesgo de dañar la piel.\n\nPinzas: Se utilizan para retirar astillas, pequeños objetos o escombros de una herida.\n\n4. Soluciones y Cremas\nAntisépticos (povidona yodada o clorhexidina): Previenen la infección de las heridas. Se aplican sobre la zona afectada.\n\nSuero fisiológico: Se usa para limpiar heridas, lavar ojos en caso de irritación o cuerpos extraños, o enjuagar áreas lesionadas.\n\nJabón neutro: Para limpiar las manos del socorrista y lavar la piel alrededor de la herida antes de desinfectarla.\n\nUngüento antibiótico: Se aplica sobre la herida una vez limpia y desinfectada para prevenir infecciones y mantenerla húmeda, lo que favorece la cicatrización.\n\n5. Instrumental de Diagnóstico y Otros\nTermómetro: Para medir la temperatura corporal y detectar fiebre.\n\nLinterna: Útil para examinar heridas en condiciones de poca luz o para iluminar la zona de trabajo.\n\nVendaje triangular (pañuelo): Un elemento versátil que se puede usar como cabestrillo para inmovilizar un brazo, como vendaje para la cabeza o como compresa para controlar una hemorragia.\n\nFérulas improvisadas (o comerciales): Para inmovilizar fracturas o luxaciones. Se pueden usar tablillas de madera, cartón, periódicos enrollados, etc.\n\nPuntos Clave\nRevisión periódica: Es fundamental revisar el botiquín regularmente para reponer materiales usados y desechar aquellos que estén caducados.\n\nAlmacenamiento: El botiquín debe estar en un lugar accesible y conocido, pero fuera del alcance de los niños.\n\nCapacitación: El instrumental es solo una parte. Lo más importante es saber cómo y cuándo utilizar cada elemento. La capacitación en primeros auxilios es esencial para usar estos instrumentos de manera segura y efectiva.',
      'en':
          'First aid supplies refer to the set of tools and materials used to provide immediate care to a person who has suffered an accident or sudden illness. These items are organized in what is commonly known as a \"first aid kit.\"\n\nThe contents of a kit can vary depending on the environment (home, car, office, etc.) and the specific needs of the individual. However, there are a set of basic items that are essential for most situations.\n\nThe most common first aid supplies and their uses are detailed below:\n\n1. Personal Protective Equipment\nDisposable gloves (latex or nitrile): These are essential for protecting both the rescuer and the victim from contact with blood and other bodily fluids, preventing the transmission of diseases.\n\nFace shield: Used to perform mouth-to-mouth cardiopulmonary resuscitation (CPR), avoiding direct contact with the person.\n\n2. Wound Healing Instruments\nSterile Gauze: Used for cleaning, covering wounds, and applying direct pressure to control bleeding. They come in various sizes.\n\nElastic and Gauze Bandages: Used to secure dressings, apply pressure to wounds, and create compression or immobilization bandages.\n\nAdhesive Bandages (Band-Aids): These come in various sizes and are used to cover small wounds or cuts.\n\nMedical Tape: Used to secure gauze, bandages, and dressings.\n\nCotton: Although not recommended for direct use on open wounds (as it can leave residue), it is useful for applying antiseptic to healthy skin or cleaning instruments.\n\n3. Cutting and Manipulation Instruments\nBlunt-tipped or button-tipped scissors: These are essential for cutting bandages, gauze, the victim\'s clothing (if necessary to expose a wound), and other healing materials without risking skin damage.\n\nTweezers: Used to remove splinters, small objects, or debris from a wound.\n\n4. Solutions and Creams\nAntiseptics (povidone-iodine or chlorhexidine): Prevent wound infection. Apply to the affected area.\n\nPhysiological saline solution: Used to clean wounds, wash eyes in case of irritation or foreign bodies, or rinse injured areas.\n\nNeutral soap: To clean the first aider\'s hands and wash the skin around the wound before disinfecting it.\n\nAntibiotic ointment: Apply to the wound once it has been cleaned and disinfected to prevent infection and keep it moist, which promotes healing.\n\n5. Diagnostic Instruments and Others\nThermometer: To measure body temperature and detect fever.\n\nFlashlight: Useful for examining wounds in low-light conditions or to illuminate the work area.\n\nTriangular bandage (scarf): A versatile item that can be used as a sling to immobilize an arm, as a head bandage, or as a compress to control bleeding.\n\nImprovised (or commercial) splints: To immobilize fractures or dislocations. Wooden splints, cardboard, rolled newspapers, etc. can be used.\n\nKey Points\nPeriodic Review: It is essential to check the first-aid kit regularly to replace used materials and discard those that have expired.\n\nStorage: The kit should be in an accessible and familiar location, but out of reach of children.\n\nTraining: The instruments are only part of the kit. The most important thing is to know how and when to use each item. First aid training is essential to use these instruments safely and effectively.',
    },
    '8r34f03x': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // EscribirMensajePage
  {
    '9w25sriy': {
      'es': 'Escriba su Mensaje..',
      'en': 'Write your message..',
    },
    'h50hivpx': {
      'es': 'Enviar',
      'en': 'Send',
    },
    'g56lrvl4': {
      'es': 'Please enter the patients full name.',
      'en': 'Please enter the patients full name.',
    },
    'ggrp4ypb': {
      'es': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'le3ptcn7': {
      'es': 'Please enter an age for the patient.',
      'en': 'Please enter an age for the patient.',
    },
    '82cj0kie': {
      'es': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'f5tc4hsz': {
      'es': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'orgniseq': {
      'es': 'Please enter the date of birth of the patient.',
      'en': 'Please enter the date of birth of the patient.',
    },
    'fl4d8wna': {
      'es': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'om3dssp3': {
      'es': 'Field is required',
      'en': 'Field is required',
    },
    'badewpnr': {
      'es': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'xri3mvl5': {
      'es': 'Escribir Mensaje',
      'en': 'Write Message',
    },
    'xb5bpb4t': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // PanelAdminUsuarios
  {
    'ade8epfj': {
      'es': 'BORRAR',
      'en': 'DELETE',
    },
    'dexmdqzq': {
      'es': 'Roles',
      'en': '',
    },
    'j088vcve': {
      'es': 'Eliminar usuarios',
      'en': 'Delete users',
    },
    'naa7ml7b': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // pagina_signos_evaluacion
  {
    '742i272e': {
      'es': 'Evaluacion inicial de signos vitales',
      'en': 'Initial assessment of vital signs',
    },
    '2wl3f0y9': {
      'es':
          '\"La evaluación inicial es el primer y más importante paso en cualquier emergencia médica. Su objetivo es identificar rápidamente situaciones de riesgo vital que necesiten atención inmediata. Esta evaluación se basa en una secuencia lógica para asegurar que no se omita ningún punto crítico.\n\nEl método más reconocido es el ABCDE o la revisión de la conciencia y los signos vitales. Este protocolo es esencial para guiar nuestras acciones y determinar si la persona necesita asistencia profesional urgente (llamando a los servicios de emergencia como el 911).\"\n\nABCDE: El Protocolo de Evaluación Inicial\nA continuación, puedes incluir una breve descripción de cada letra para que el usuario entienda el concepto. Puedes usar viñetas o pequeños párrafos para cada una.\n\nA (Airway - Vía Aérea):\n\n¿Qué evaluar? Asegurar que la vía aérea de la persona esté despejada. ¿Está consciente? ¿Puede hablar? Si no, ¿hay algún objeto obstruyendo su garganta?\n\nAcción: Si la persona no está consciente y su respiración es ruidosa o ausente, se debe abrir la vía aérea inclinando la cabeza hacia atrás y elevando la barbilla.\n\nB (Breathing - Respiración):\n\n¿Qué evaluar? Comprobar si la persona respira de manera normal y con facilidad.\n\nAcción: Si no respira, es una emergencia. Se debe iniciar la Reanimación Cardiopulmonar (RCP).\n\nC (Circulation - Circulación):\n\n¿Qué evaluar? Revisar si el corazón está latiendo y si hay hemorragias graves.\n\nAcción: Si la persona no tiene pulso, se debe iniciar RCP. Si hay sangrado visible, se debe aplicar presión directa para controlarlo.\n\nD (Disability - Discapacidad o Nivel de Consciencia):\n\n¿Qué evaluar? Evaluar el nivel de conciencia. ¿Responde al llamado? ¿Reacciona al dolor?\n\nAcción: Este punto ayuda a determinar la gravedad del estado neurológico de la persona.\n\nE (Exposure - Exposición):\n\n¿Qué evaluar? Exponer a la persona para buscar otras lesiones no visibles (por ejemplo, en la espalda o el abdomen) y protegerla del entorno (frío, calor).\n\nAcción: Cubrir al paciente después de la evaluación para mantener su temperatura corporal.\n\n\n\n',
      'en':
          '\"The initial assessment is the first and most important step in any medical emergency. Its objective is to quickly identify life-threatening situations that require immediate attention. This assessment is based on a logical sequence to ensure no critical point is missed.\n\nThe most recognized method is ABCDE, or the review of consciousness and vital signs. This protocol is essential for guiding our actions and determining if the person needs urgent professional assistance (by calling emergency services such as 911).\"\n\nABCDEs: The Initial Assessment Protocol\nBelow, you can include a brief description of each letter so the user understands the concept. You can use bullet points or short paragraphs for each one.\n\nA (Airway):\n\nWhat to assess? Ensure the person\'s airway is clear. Is they conscious? Can they speak? If not, is there an object obstructing their throat?\n\nAction: If the person is unconscious and breathing is noisy or absent, open the airway by tilting the head back and lifting the chin.\n\nB (Breathing):\n\nWhat to assess? Check if the person is breathing normally and easily.\n\nAction: If they are not breathing, it is an emergency. Start cardiopulmonary resuscitation (CPR).\n\nC (Circulation):\n\nWhat to assess? Check for heartbeat and severe bleeding.\n\nAction: If the person has no pulse, start CPR. If bleeding is visible, apply direct pressure to control it.\n\nD (Disability or Level of Consciousness):\n\nWhat to assess? Assess the level of consciousness. Does the person respond to calls? Does the person react to pain?\n\nAction: This item helps determine the severity of the person\'s neurological status.\n\nE (Exposure):\n\nWhat to assess? Expose the patient to other hidden injuries (e.g., on the back or abdomen) and protect them from the environment (cold, heat).\n\nAction: Cover the patient after the assessment to maintain body temperature.',
    },
    'v6glyvwj': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // pagina_signos_ritmocardiaco
  {
    '3tdg0omh': {
      'es': 'Frecuencia cardiaca',
      'en': 'Heart rate',
    },
    'ostwwldp': {
      'es':
          'La frecuencia cardíaca es el número de veces que el corazón late en un minuto. Medir el pulso es una forma sencilla de conocerla, y es un indicador vital del estado de salud de una persona. Una frecuencia cardíaca normal varía según la edad, el nivel de actividad y el estado de salud.\n\n¿Por qué es importante medir el pulso?\nIndica la función cardíaca: Un pulso muy rápido (taquicardia) o muy lento (bradicardia) puede ser señal de un problema médico.\n\nEvalúa la circulación: Un pulso débil o ausente puede indicar una circulación deficiente o un shock.\n\nResponde a situaciones de estrés: El pulso aumenta durante el ejercicio, la ansiedad o en una emergencia.\n\nCómo medir el pulso de forma correcta\nEncuentra el punto de pulso: El pulso radial (en la muñeca, del lado del pulgar) y el pulso carotídeo (en el cuello, al lado de la tráquea) son los más comunes.\n\nUsa los dedos correctos: Coloca tus dedos índice y medio (nunca el pulgar) sobre el punto de pulso.\n\nSiente los latidos: Aplica una presión suave hasta que sientas los latidos del corazón.\n\nCuenta los latidos: Usa un reloj con segundero. Cuenta los latidos durante 15 segundos y multiplica el resultado por 4. O, para mayor precisión, cuenta los latidos durante un minuto completo.\n\nValores de Referencia (Valores promedio de Frecuencia Cardíaca en reposo)\nAdultos: 60 - 100 latidos por minuto.\n\nNiños (1-12 años): 80 - 120 latidos por minuto.\n\nBebés: 100 - 160 latidos por minuto.\n\nNota: Estos valores son una guía. Es importante considerar la condición de la persona y si ha realizado actividad física recientemente.\"\n\n\n\n\n\n',
      'en':
          'Heart rate is the number of times the heart beats per minute. Measuring your pulse is a simple way to measure it and is a vital indicator of a person\'s health. A normal heart rate varies depending on age, activity level, and health status.\n\nWhy is measuring your pulse important?\nIt indicates heart function: A very rapid (tachycardia) or very slow (bradycardia) pulse can be a sign of a medical problem.\n\nIt assesses circulation: A weak or absent pulse can indicate poor circulation or shock.\n\nIt responds to stress: The pulse increases during exercise, anxiety, or in an emergency.\n\nHow to measure your pulse correctly\nFind the pulse point: The radial pulse (at the wrist, on the thumb side) and the carotid pulse (in the neck, next to the windpipe) are the most common.\n\nUse the correct fingers: Place your index and middle fingers (never your thumb) over the pulse point.\n\nFeel the heartbeat: Apply gentle pressure until you feel the heartbeat.\n\nCount the beats: Use a watch with a second hand. Count the beats for 15 seconds and multiply the result by 4. Or, for greater accuracy, count the beats for a full minute.\n\nReference Values (Average Resting Heart Rate Values)\nAdults: 60-100 beats per minute.\n\nChildren (1-12 years): 80-120 beats per minute.\n\nInfants: 100-160 beats per minute.\n\nNote: These values are a guideline. It is important to consider the person\'s condition and recent physical activity.',
    },
    'cs7zqmh2': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // SolicitarUnidadPage
  {
    'kjpuxb2z': {
      'es': 'Teléfono de contacto',
      'en': 'Contact telephone number',
    },
    'rhauwb3a': {
      'es': 'Ubicación',
      'en': 'Location',
    },
    'mw9aygv2': {
      'es': 'Observaciones...',
      'en': 'Observations...',
    },
    '51i2citp': {
      'es': 'Enviar Solicitud',
      'en': 'Submit Request',
    },
    'lvcmrjnh': {
      'es': 'Please enter the patients full name.',
      'en': 'Please enter the patients full name.',
    },
    'dnvmbnf0': {
      'es': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'cbb31liy': {
      'es': 'Please enter an age for the patient.',
      'en': 'Please enter an age for the patient.',
    },
    'z28j5cua': {
      'es': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'dzrgnyde': {
      'es': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    '4gplp2dr': {
      'es': 'Please enter the date of birth of the patient.',
      'en': 'Please enter the date of birth of the patient.',
    },
    '24dbgyef': {
      'es': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'wrr0hyen': {
      'es': 'Field is required',
      'en': 'Field is required',
    },
    'l6jbkiip': {
      'es': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'tke8jyss': {
      'es': 'Solicitar Unidad',
      'en': 'Request Unit',
    },
    'zek95odb': {
      'es': 'Complete los datos para enviar la solicitud',
      'en': 'Complete the information to submit the application',
    },
    'v6zswi5d': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // pagina_signos_respiracion
  {
    'qk2b00u1': {
      'es': 'Frecuencia respiratoria',
      'en': 'Respiratory rate',
    },
    'zn9bebc9': {
      'es':
          'La frecuencia respiratoria es el número de respiraciones que una persona realiza en un minuto. Al igual que el pulso, es un signo vital que nos da información crucial sobre el estado de salud y el funcionamiento del sistema respiratorio. Una respiración normal es silenciosa, sin esfuerzo y rítmica.\n\n¿Por qué es importante medir la frecuencia respiratoria?\nIdentifica problemas respiratorios: Una respiración muy rápida (taquipnea) o muy lenta (bradipnea) puede indicar problemas graves, como dificultades respiratorias, shock o incluso la presencia de toxinas.\n\nEvalúa la función pulmonar: Nos ayuda a saber si los pulmones están oxigenando el cuerpo de manera efectiva.\n\nResponde a emergencias: La frecuencia respiratoria cambia rápidamente en respuesta a una lesión, enfermedad o estrés emocional.\n\nCómo medir la frecuencia respiratoria de forma correcta\nObserva discretamente: El mejor momento para medir la frecuencia respiratoria es mientras tomas el pulso, sin que la persona se dé cuenta. Esto evita que cambie voluntariamente su patrón de respiración.\n\nObserva el movimiento: Cuenta cada vez que el pecho de la persona se eleva y baja (una respiración completa).\n\nUsa un reloj con segundero: Cuenta las respiraciones durante 30 segundos y multiplica el resultado por 2 para obtener el total de respiraciones por minuto.\n\nValores de Referencia (en reposo)\nAdultos: 12 - 20 respiraciones por minuto.\n\nNiños: 18 - 30 respiraciones por minuto.\n\nBebés: 30 - 60 respiraciones por minuto.\n\nNota: Una respiración anormalmente lenta o rápida, o una respiración ruidosa, es una señal de alarma que requiere atención médica profesional.\"\n',
      'en':
          'Respiratory rate is the number of breaths a person takes in one minute. Like the pulse, it is a vital sign that gives us crucial information about the health and functioning of the respiratory system. Normal breathing is quiet, effortless, and rhythmic.\n\nWhy is it important to measure respiratory rate?\nIdentifies breathing problems: Very rapid (tachypnea) or very slow (bradypnea) breathing can indicate serious problems, such as respiratory distress, shock, or even the presence of toxins.\n\nEvaluates lung function: It helps us know if the lungs are oxygenating the body effectively.\n\nResponds to emergencies: Respiratory rate changes rapidly in response to injury, illness, or emotional stress.\n\nHow to Measure Respiratory Rate Correctly\nObserve discreetly: The best time to measure respiratory rate is while taking a pulse, without the person noticing. This prevents them from voluntarily changing their breathing pattern.\n\nObserve the movement: Count each time the person\'s chest rises and falls (a full breath).\n\nUse a watch with a second hand: Count the breaths for 30 seconds and multiply the result by 2 to get the total breaths per minute.\n\nReference Values (at rest)\nAdults: 12-20 breaths per minute.\n\nChildren: 18-30 breaths per minute.\n\nInfants: 30-60 breaths per minute.\n\nNote: Abnormally slow or rapid breathing, or noisy breathing, is a warning sign that requires professional medical attention.',
    },
    'i2n045kh': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // pagina_signos_presion
  {
    '645xpjw0': {
      'es': 'Presion Arterial',
      'en': 'Blood pressure',
    },
    '7zlqmhcy': {
      'es':
          'La presión arterial es la fuerza que ejerce la sangre contra las paredes de las arterias mientras el corazón bombea. Es una medida vital de cuán bien está funcionando el sistema circulatorio. Se compone de dos valores:\n\nPresión Sistólica: Es el número más alto y representa la presión cuando el corazón late y empuja la sangre hacia las arterias.\n\nPresión Diastólica: Es el número más bajo y representa la presión en las arterias cuando el corazón está en reposo, entre latidos.\n\nAmbos números son importantes para evaluar la salud del corazón y de los vasos sanguíneos.\n\n¿Por qué es importante medir la presión arterial?\nDiagnóstico de Emergencias: Una presión arterial anormalmente baja (hipotensión) puede ser un signo de shock, sangrado interno o una reacción alérgica grave.\n\nMonitoreo de la Salud: Una presión alta (hipertensión) a largo plazo aumenta el riesgo de ataque cardíaco, accidente cerebrovascular y daño renal.\n\nCómo medir la presión arterial\nLa medición se realiza con un tensiómetro (esfigmomanómetro) y, a menudo, un estetoscopio. Aunque los dispositivos automáticos son más comunes, entender el proceso manual es fundamental:\n\nPreparación: La persona debe estar sentada en calma, con el brazo apoyado a la altura del corazón.\n\nColocación: El brazalete se coloca en la parte superior del brazo, justo por encima del codo.\n\nMedición: El brazalete se infla para detener temporalmente el flujo de sangre. Luego, se desinfla lentamente mientras se escucha (con el estetoscopio) el primer latido (presión sistólica) y el último latido (presión diastólica).\n\nNota: Para una capacitación en primeros auxilios, es más importante reconocer los síntomas de presión anormal (mareos, desmayos, dolor de pecho) que dominar la técnica de medición manual, ya que requiere equipo especializado.\n\nValores de Referencia (Adultos)\nNormal: Menos de 120 / 80 mmHg.\n\nElevada: 120-129 / menos de 80 mmHg.\n\nHipertensión (etapa 1): 130-139 / 80-89 mmHg.\n\nHipertensión (etapa 2): 140 / 90 mmHg o más.\n\nRecuerda que estos valores son guías generales y un médico es quien debe realizar el diagnóstico.\n',
      'en':
          'Blood pressure is the force exerted by blood against the walls of the arteries as the heart pumps. It is a vital measure of how well the circulatory system is functioning. It consists of two values:\n\nSystolic Pressure: This is the highest number and represents the pressure when the heart beats and pushes blood into the arteries.\n\nDiastolic Pressure: This is the lowest number and represents the pressure in the arteries when the heart is at rest, between beats.\n\nBoth numbers are important for assessing the health of the heart and blood vessels.\n\nWhy is measuring blood pressure important?\nEmergency Diagnosis: Abnormally low blood pressure (hypotension) can be a sign of shock, internal bleeding, or a severe allergic reaction.\n\nHealth Monitoring: Long-term high blood pressure (hypertension) increases the risk of heart attack, stroke, and kidney damage.\n\nHow to Measure Blood Pressure\nMeasuring is done with a blood pressure monitor (sphygmomanometer) and, often, a stethoscope. Although automatic devices are more common, understanding the manual process is critical:\n\nPreparation: The person should be seated calmly, with their arm supported at heart level.\n\nPlacement: The cuff is placed on the upper arm, just above the elbow.\n\nMeasurement: The cuff is inflated to temporarily stop blood flow. It is then slowly deflated while listening (with a stethoscope) for the first beat (systolic pressure) and the last beat (diastolic pressure).\n\nNote: For first aid training, it is more important to recognize the symptoms of abnormal blood pressure (dizziness, fainting, chest pain) than to master the manual measurement technique, as it requires specialized equipment.\n\nReference Values (Adults)\nNormal: Less than 120/80 mmHg.\n\nElevated: 120-129/less than 80 mmHg.\n\nHypertension (stage 1): 130-139 / 80-89 mmHg.\n\nHypertension (stage 2): 140 / 90 mmHg or higher.\n\nRemember that these values are general guidelines and a diagnosis should be made by a doctor.',
    },
    'atk3rqni': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // pagina_signos_Temperatura
  {
    '9a7qd3jk': {
      'es': 'Temperatura corporal',
      'en': 'Body temperature',
    },
    '6y97mwk6': {
      'es':
          'La temperatura corporal es una medida de la capacidad del cuerpo para generar y eliminar calor. Mantener una temperatura interna estable es esencial para el buen funcionamiento de los órganos. Es un indicador clave de si el cuerpo está luchando contra una infección o si se expone a condiciones extremas de calor o frío.\n\n¿Por qué es importante medir la temperatura?\nFiebre (Hipertermia): Una temperatura elevada es un signo común de que el cuerpo está luchando contra una infección o enfermedad. Una fiebre muy alta puede ser peligrosa, especialmente en niños pequeños.\n\nHipotermia: Una temperatura corporal anormalmente baja puede ser el resultado de una exposición prolongada al frío. Es una condición de emergencia que requiere atención médica inmediata.\n\nCómo medir la temperatura de forma correcta\nLa medición se realiza con un termómetro. Los más comunes son los termómetros digitales, que son rápidos, precisos y seguros.\n\nLimpieza: Limpia la punta del termómetro con alcohol o agua y jabón antes de usarlo.\n\nColocación:\n\nBucal (Oral): Coloca la punta del termómetro debajo de la lengua y mantén la boca cerrada.\n\nAxilar: Coloca la punta en la axila y presiona el brazo firmemente contra el cuerpo. Este método es menos preciso que el oral o rectal.\n\nRectal: (Más común en bebés y niños pequeños) Es la forma más precisa, pero requiere mucho cuidado.\n\nEspera: Mantén el termómetro en su lugar hasta que emita un pitido o una señal.\n\nLectura: Retira el termómetro y lee el resultado.\n\nValores de Referencia (Adultos)\nTemperatura Normal: 36.5°C a 37.5°C (97.7°F a 99.5°F).\n\nFiebre Baja: 37.6°C a 38°C (99.7°F a 100.4°F).\n\nFiebre Moderada: 38.1°C a 39°C (100.5°F a 102.2°F).\n\nFiebre Alta: Por encima de 39°C (102.2°F).\n\nNota: La temperatura axilar suele ser 0.5°C más baja que la temperatura oral.\"',
      'en':
          'Body temperature is a measure of the body\'s ability to generate and eliminate heat. Maintaining a stable internal temperature is essential for proper organ function. It is a key indicator of whether the body is fighting an infection or is exposed to extreme heat or cold.\n\nWhy is it important to measure temperature?\nFever (Hyperthermia): A high temperature is a common sign that the body is fighting an infection or illness. A very high fever can be dangerous, especially in young children.\n\nHypothermia: An abnormally low body temperature can result from prolonged exposure to cold. It is an emergency condition that requires immediate medical attention.\n\nHow to Measure Temperature Correctly\nThe measurement is done with a thermometer. The most common are digital thermometers, which are fast, accurate, and safe.\n\nCleaning: Clean the tip of the thermometer with alcohol or soap and water before use.\n\nPlacement:\n\nOral: Place the tip of the thermometer under your tongue and keep your mouth closed.\n\nAxillary: Place the tip in the armpit and press the arm firmly against the body. This method is less accurate than oral or rectal methods.\n\nRectal: (More common in infants and young children) This is the most accurate method, but requires great care.\n\nWait: Keep the thermometer in place until it beeps or signals.\n\nReading: Remove the thermometer and read the result.\n\nReference Values (Adults)\nNormal Temperature: 36.5°C to 37.5°C (97.7°F to 99.5°F).\n\nLow Fever: 37.6°C to 38°C (99.7°F to 100.4°F).\n\nModerate Fever: 38.1°C to 39°C (100.5°F to 102.2°F).\n\nHigh Fever: Above 39°C (102.2°F).\n\nNote: An axillary temperature is usually 0.5°C lower than an oral temperature.',
    },
    'b47f7l1d': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // pagina_protocolo_activacion
  {
    'pl2ax115': {
      'es': 'Activacion de la emergencia',
      'en': 'Emergency activation',
    },
    '55e7ziei': {
      'es':
          'El protocolo de activación de la emergencia es una guía crucial para actuar de manera rápida y segura. El objetivo principal es garantizar que la ayuda profesional llegue lo antes posible, mientras se protege a la víctima y a uno mismo.\n\nEste protocolo se puede resumir en 3 sencillos pasos, conocidos como P.A.S.O. o P.A.S.E.:\n\nProteger\n\nAvisar\n\nSocorrer\n\nPaso 1: P - Proteger\nAntes de ayudar, debes proteger la escena para evitar que ocurran más accidentes. Es el primer paso y el más importante.\n\nProtege a la víctima y a ti mismo: Asegúrate de que no haya peligros inmediatos como tráfico, cables eléctricos caídos, fuego, gases tóxicos, etc. Si la situación es peligrosa, no te acerques. Tu seguridad es lo primero.\n\nAsegura el lugar: Si es posible y seguro, señaliza la zona para evitar que otras personas resulten heridas (por ejemplo, con un triángulo de seguridad en caso de accidente de tráfico).\n\nPaso 2: A - Avisar / Alertar\nUna vez que la escena es segura, el siguiente paso es alertar a los servicios de emergencia.\n\nMarca el número de emergencia: En la mayoría de los países, el número universal es 911. Tenlo a la mano en tu app.\n\nHabla con claridad y calma: Proporciona la siguiente información al operador:\n\nIdentifícate: Di tu nombre y, si es el caso, que eres un voluntario de la Cruz Roja.\n\nLugar Exacto: Proporciona la dirección, el nombre de la calle, la intersección, y cualquier punto de referencia que ayude a localizarlos rápidamente.\n\nLo que pasó: Describe brevemente el tipo de emergencia (accidente de tráfico, caída, paro cardíaco, etc.).\n\nNúmero de víctimas: Informa cuántas personas necesitan ayuda.\n\nCondición de las víctimas: Describe su estado de conciencia, si están respirando, si hay sangrado visible, etc.\n\nNo cuelgues: No termines la llamada hasta que el operador te lo indique. Es posible que te den instrucciones adicionales mientras esperas la llegada de la ayuda.\n\nPaso 3: S - Socorrer\nDespués de proteger la escena y avisar, es hora de brindar ayuda.\n\nAplica los primeros auxilios: Utiliza los conocimientos que has aprendido en los manuales de esta aplicación (control de signos vitales, manejo de hemorragias, RCP, etc.) para ayudar a la víctima en lo que llegue la ayuda profesional.\n\nMantén la calma: Transmite tranquilidad a la persona lesionada y quédate con ella en todo momento.\"',
      'en':
          'The emergency activation protocol is a crucial guide for acting quickly and safely. The main objective is to ensure that professional help arrives as soon as possible, while protecting the victim and yourself.\n\nThis protocol can be summarized in 3 simple steps, known as P.A.S.O. or P.A.S.E.:\n\nProtect\n\nNotify\n\nAssist\n\nStep 1: P - Protect\nBefore assisting, you must protect the scene to prevent further accidents from occurring. This is the first and most important step.\n\nProtect the victim and yourself: Make sure there are no immediate hazards such as traffic, downed power lines, fire, toxic gases, etc. If the situation is dangerous, do not approach. Your safety comes first.\n\nSecure the scene: If possible and safe, mark the area to prevent injury to others (for example, with a safety triangle in the event of a traffic accident).\n\nStep 2: A - Notify / Alert\nOnce the scene is secure, the next step is to alert emergency services.\n\nDial the emergency number: In most countries, the universal number is 911. Keep it handy in your app.\n\nSpeak clearly and calmly: Provide the following information to the operator:\n\nIdentify yourself: State your name and, if applicable, that you are a Red Cross volunteer.\n\nExact location: Provide the address, street name, intersection, and any landmarks that will help locate them quickly.\n\nWhat happened: Briefly describe the type of emergency (traffic accident, fall, cardiac arrest, etc.).\n\nNumber of victims: State how many people need help.\n\nCondition of the victims: Describe their level of consciousness, whether they are breathing, if there is visible bleeding, etc.\n\nDo not hang up: Do not end the call until the operator tells you to. You may be given additional instructions while you wait for help to arrive.\n\nStep 3: S - Assist\nAfter securing the scene and alerting others, it\'s time to provide assistance.\n\nPerform first aid: Use the knowledge you\'ve learned in the manuals for this application (monitoring vital signs, bleeding management, CPR, etc.) to assist the victim until professional help arrives.\n\nRemain calm: Remain calm to the injured person and stay with them at all times.',
    },
    '64kppy6u': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // pagina_protocolo_roles
  {
    'ar2c4bw9': {
      'es': 'Roles y Responsabilidades en una Emergencia',
      'en': 'Roles and Responsibilities in an Emergency',
    },
    'i1fv5sjp': {
      'es':
          'En una situación de emergencia, cada persona presente tiene un rol, ya sea de forma activa o pasiva. Entender estas responsabilidades es clave para garantizar una respuesta coordinada y efectiva.\n\nEl protocolo de la Cruz Roja establece roles claros para el primer interviniente, el personal de emergencia y los testigos.\n\nEl Primer Interviniente (Tú)\nTu rol es crucial, ya que eres la primera persona en actuar y la más importante en los minutos iniciales. Tus responsabilidades son:\n\nP.A.S.O. (Proteger, Avisar, Socorrer): Este es tu principal deber. Siguiendo el protocolo, debes asegurar la escena, alertar a los servicios de emergencia y brindar los primeros auxilios básicos de forma inmediata.\n\nEvaluar la situación: Tu responsabilidad es realizar una evaluación inicial para identificar los peligros y el estado de la o las víctimas.\n\nComunicar con claridad: Debes ser los \"ojos y oídos\" de los servicios de emergencia. Tu comunicación clara y precisa al operador es vital para que la ayuda llegue con la información correcta.\n\nNo exceder tus límites: Solo debes realizar las maniobras para las que estás capacitado. No intentes realizar procedimientos complejos que puedan poner en riesgo la vida de la víctima o la tuya.\n\nServicios de Emergencia (Paramédicos, Bomberos, etc.)\nEllos son los profesionales capacitados para manejar la situación. Cuando llegan a la escena, su rol es tomar el control.\n\nTomar el mando: Asumirán la gestión de la escena y las decisiones sobre la atención médica de la víctima.\n\nProveer atención avanzada: Su responsabilidad es brindar cuidados médicos avanzados y estabilizar a la persona para su traslado.\n\nCoordinar el rescate: En caso de ser necesario, coordinan las labores de rescate con otros equipos.\n\nOtros Testigos o Espectadores\nEl rol de las personas que no están capacitadas es seguir instrucciones y no interferir.\n\nSeguir instrucciones: Deben obedecer las indicaciones del primer interviniente o del personal de emergencia.\n\nNo obstaculizar: Es crucial que no se interpongan en el trabajo del personal de rescate. No deben acercarse a la víctima sin ser autorizados.\n\nAyudar con tareas sencillas: Pueden ayudar con tareas simples si se les pide, como sostener una linterna, buscar un botiquín o dirigir a la ayuda.\n\nAl entender y respetar estos roles, cada persona contribuye a un rescate más eficiente y seguro.',
      'en':
          'In an emergency situation, everyone present has a role, whether active or passive. Understanding these responsibilities is key to ensuring a coordinated and effective response.\n\nRed Cross protocol establishes clear roles for the first responder, emergency personnel, and witnesses.\n\nThe First Responder (You)\nYour role is crucial, as you are the first person to act and the most important in the initial minutes. Your responsibilities are:\n\nP.A.S.O. (Protect, Warn, Assist): This is your primary duty. Following protocol, you must secure the scene, alert emergency services, and provide basic first aid immediately.\n\nAssess the situation: Your responsibility is to conduct an initial assessment to identify the hazards and the condition of the victim(s).\n\nCommunicate clearly: You must be the \"eyes and ears\" of the emergency services. Your clear and precise communication with the dispatcher is vital to ensuring that help arrives with the correct information.\n\nDo not exceed your limits: You should only perform maneuvers for which you are trained. Do not attempt complex procedures that could endanger the victim\'s life or your own.\n\nEmergency Services (Paramedics, Firefighters, etc.)\nThey are the professionals trained to handle the situation. When they arrive on the scene, their role is to take control.\n\nTake command: They will assume management of the scene and decisions regarding the victim\'s medical care.\n\nProvide advanced care: Their responsibility is to provide advanced medical care and stabilize the person for transport.\n\nCoordinate the rescue: If necessary, they coordinate rescue efforts with other teams.\n\nOther Witnesses or Bystanders\nThe role of untrained individuals is to follow instructions and not interfere.\n\nFollow instructions: They must obey the instructions of the first responder or emergency personnel.\n\nDo not obstruct: It is crucial that they do not interfere with the work of rescue personnel. They should not approach the victim without authorization.\n\nAssist with simple tasks: They can help with simple tasks if asked, such as holding a flashlight, searching for a first-aid kit, or directing help.\n\nBy understanding and respecting these roles, each person contributes to a more efficient and safe rescue.',
    },
    '4mz82j50': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // pagina_protocolo_evacuacion
  {
    'tmfu616m': {
      'es': 'Rutas y salidas de evacuacion',
      'en': 'Evacuation routes and exits',
    },
    'byct2hh8': {
      'es':
          'Conocer las rutas y salidas de evacuación es una habilidad vital para responder de forma segura ante una emergencia como un incendio, un sismo o un derrumbe. La clave es tener un plan claro y ensayado de antemano.\n\nPrincipios Fundamentales\n1. Identifica las Rutas de Evacuación. 🚶\nSiempre que llegues a un nuevo lugar (hogar, trabajo, escuela), tómate un momento para ubicar al menos dos rutas de salida diferentes. Es crucial tener una alternativa si la ruta principal está bloqueada. Busca las señales verdes con el pictograma de una persona corriendo y la flecha que indica la dirección.\n\n2. Ubica los Puntos de Encuentro. 📍\nUn punto de encuentro es un lugar seguro y predeterminado fuera del edificio, lejos de cualquier peligro. Después de evacuar, todos deben dirigirse a este punto para que se pueda confirmar que nadie falta.\n\n3. Reconoce la Señalización. 🟢\nLas señales de evacuación son un lenguaje universal. Conocer su significado te permite moverte de forma rápida y segura en cualquier entorno:\n\nSeñales de salida de emergencia: Muestran el camino a las puertas o pasillos de salida.\n\nFlechas direccionales: Indican la dirección correcta a seguir.\n\nMapas de evacuación: Suelen estar en lugares visibles y muestran tu ubicación actual, las rutas de salida y los puntos de encuentro.\n\nReglas de Oro durante una Evacuación\nMantén la calma y actúa rápido. El pánico puede ser tan peligroso como la emergencia misma.\n\nSigue las rutas señalizadas. Son los caminos más seguros y despejados.\n\nNo uses los elevadores. En caso de incendio o sismo, pueden fallar y quedar atrapado. Usa siempre las escaleras.\n\nNo te devuelvas por objetos personales. La vida de las personas es lo único que importa en ese momento.\n\nAyuda a los demás. Si ves a alguien en apuros o a personas con movilidad reducida, acompáñalos hacia la salida.\n\nUna vez fuera, no vuelvas a entrar. Permanece en el punto de encuentro hasta que las autoridades indiquen que es seguro regresar.',
      'en':
          'Knowing evacuation routes and exits is a vital skill for responding safely to an emergency such as a fire, earthquake, or collapse. The key is to have a clear, pre-rehearsed plan.\n\nCore Principles\n1. Identify Evacuation Routes. 🚶\nWhenever you arrive at a new location (home, work, school), take a moment to locate at least two different exit routes. It\'s crucial to have an alternative if the main route is blocked. Look for the green signs with the pictogram of a person running and the arrow indicating the direction.\n\n2. Locate Meeting Points. 📍\nA meeting point is a safe, predetermined place outside the building, away from any danger. After evacuating, everyone should go to this point so it can be confirmed that no one is missing.\n\n3. Recognize the Signs. 🟢\nEvacuation signs are a universal language. Knowing their meaning allows you to move quickly and safely in any environment:\n\nEmergency exit signs: They show the way to exit doors or hallways.\n\nDirectional arrows: They indicate the correct direction to follow.\n\nEvacuation maps: They are usually posted in visible locations and show your current location, exit routes, and meeting points.\n\nGolden Rules during an Evacuation\nStay calm and act quickly. Panic can be as dangerous as the emergency itself.\n\nFollow marked routes. They are the safest and clearest paths.\n\nDo not use elevators. In case of fire or earthquake, they can fail and you can become trapped. Always use the stairs.\n\nDo not go back for personal belongings. People\'s lives are the only thing that matters at that moment.\n\nHelp others. If you see someone in distress or someone with reduced mobility, escort them to the exit.\n\nOnce outside, do not go back. Stay at the meeting point until authorities indicate it is safe to return.',
    },
    'vacem4t7': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // pagina_protocolo_procedimiento
  {
    'i6mdn3zo': {
      'es': 'procedimiento sobre rutas y salidas de evacuacion',
      'en': 'procedure on evacuation routes and exits',
    },
    '643qklot': {
      'es':
          'Este es el plan de acción que debes seguir en el momento en que se activa una emergencia, ya sea en tu hogar, en el trabajo o en cualquier lugar público.\n\nPaso 1: Mantén la Calma y Evalúa la Situación\n\nAl escuchar una alarma o sentir un peligro (humo, temblor), mantén la serenidad.\n\nIdentifica el tipo de emergencia para saber si el peligro es inmediato.\n\nPaso 2: Activa la Alerta y Da la Alarma\n\nSi eres el primero en detectar el peligro, activa la alarma de incendio si hay una cerca.\n\nGrita la alarma a las personas a tu alrededor: \"¡Incendio!\", \"¡Evacuación!\".\n\nPaso 3: Sigue la Ruta de Evacuación Asignada\n\nDirígete a la ruta de evacuación más cercana que conozcas.\n\nSigue las señales verdes que indican la salida de emergencia.\n\nImportante: Camina, no corras, para evitar caídas y empujones.\n\nPaso 4: No Uses los Elevadores\n\nBajo ninguna circunstancia uses un elevador durante un incendio, un sismo o un corte de energía. Podrías quedar atrapado.\n\nUtiliza siempre las escaleras de emergencia.\n\nPaso 5: Ayuda a Quienes lo Necesiten\n\nSi ves a personas con movilidad reducida, adultos mayores o niños, ofréceles tu ayuda para que se desplacen con seguridad.\n\nSi estás en un grupo, no te separes de él.\n\nPaso 6: Dirígete al Punto de Encuentro Designado\n\nUna vez que estés fuera del edificio, no te detengas. Dirígete directamente al punto de encuentro previamente establecido.\n\nNo te detengas por objetos personales. Tu seguridad es la prioridad.\n\nPaso 7: Confirma tu Presencia y Espera Instrucciones\n\nAl llegar al punto de encuentro, repórtate con la persona encargada (jefe de brigada o coordinador).\n\nNo abandones el punto de encuentro por ningún motivo. Espera las indicaciones de las autoridades (bomberos, policía, etc.). Ellos son los únicos que pueden confirmar si el lugar es seguro para regresar o si debes irte.\n\nEste procedimiento te permitirá actuar de manera ordenada y eficiente, protegiendo tu vida y la de quienes te rodean.',
      'en':
          'This is the action plan you should follow when an emergency occurs, whether at home, at work, or in any public place.\n\nStep 1: Stay Calm and Assess the Situation\n\nWhen you hear an alarm or sense danger (smoke, earthquakes), stay calm.\n\nIdentify the type of emergency to determine if the danger is immediate.\n\nStep 2: Activate the Alert and Raise the Alarm\n\nIf you are the first to detect danger, activate the fire alarm if there is one nearby.\n\nShout the alarm to those around you: \"Fire!\" \"Evacuation!\"\n\nStep 3: Follow the Assigned Evacuation Route\n\nGo to the nearest evacuation route you know.\n\nFollow the green signs indicating the emergency exit.\n\nImportant: Walk, don\'t run, to avoid falls and being pushed.\n\nStep 4: Do Not Use Elevators\n\nUnder no circumstances should you use an elevator during a fire, earthquake, or power outage. You could become trapped.\n\nAlways use the emergency stairs.\n\nStep 5: Help Those in Need\n\nIf you see people with reduced mobility, the elderly, or children, offer to help them get there safely.\n\nIf you are in a group, do not leave the group.\n\nStep 6: Go to the Designated Meeting Point\n\nOnce you are outside the building, do not stop. Go directly to the previously established meeting point.\n\nDo not stop for personal belongings. Your safety is the priority.\n\nStep 7: Confirm Your Presence and Wait for Instructions\n\nUpon arriving at the meeting point, report to the person in charge (brigade leader or coordinator).\n\nDo not leave the meeting point for any reason. Wait for instructions from authorities (firefighters, police, etc.). They are the only ones who can confirm whether the place is safe to return to or whether you should leave.\n\nThis procedure will allow you to act in an orderly and efficient manner, protecting your life and the lives of those around you.',
    },
    'p2vxt5f2': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // pagina_protocolo_extintores
  {
    'h3l9rof0': {
      'es': 'Extintores',
      'en': 'Fire extinguishers',
    },
    'pjyge9aa': {
      'es':
          'Uso Básico de Extintores\nUn extintor es un dispositivo portátil diseñado para apagar o controlar incendios pequeños. Es una herramienta poderosa, pero solo es efectiva si se usa de manera correcta y en el momento adecuado. El objetivo principal en cualquier emergencia de incendio es siempre la evacuación, y el uso de un extintor solo debe considerarse si el fuego es pequeño, manejable y tu vida no corre peligro.\n\nClases de Fuego y Tipos de Extintores\nEs fundamental usar el extintor correcto para cada tipo de fuego. Puedes reconocer la clase de fuego y el tipo de extintor por las etiquetas.\n\nClase A: Fuego en materiales sólidos (madera, papel, tela). Se usa extintor de agua o espuma.\n\nClase B: Fuego en líquidos o gases inflamables (gasolina, aceite, solventes). Se usa extintor de polvo químico o CO2.\n\nClase C: Fuego en equipos eléctricos bajo tensión (electrodomésticos, cables). Se usa extintor de polvo químico o CO2.\n\nNota: La mayoría de los extintores de uso general en hogares y oficinas son de polvo químico y son efectivos para las clases A, B y C.\n\nEl Procedimiento P.A.S.S.\nPara usar un extintor de forma segura y eficaz, solo tienes que recordar las siglas P.A.S.S.:\n\nP (Pull - Tirar): Tira del pasador de seguridad que se encuentra en la parte superior del extintor. Esto rompe el sello y permite que el extintor funcione.\n\nA (Aim - Apuntar): Apunta la boquilla del extintor a la base del fuego, no a las llamas. Atacando la base, cortarás la fuente de combustible.\n\nS (Squeeze - Apretar): Aprieta la manija o palanca para liberar el agente extintor. Mantén el extintor en posición vertical.\n\nS (Sweep - Barrer): Barre la boquilla de un lado a otro en la base del fuego hasta que las llamas se apaguen.\n\nReglas de Seguridad Cruciales\nTen una vía de escape: Asegúrate de que tienes un camino libre hacia la salida a tus espaldas antes de intentar apagar el fuego.\n\nNo uses el extintor en un incendio grande. Si el fuego es más grande que un bote de basura o si el humo te impide respirar, abandona el lugar inmediatamente y evacúa.\n\nNo te quedes sin extintor. Si el extintor se vacía y el fuego no se apaga, sal de inmediato.',
      'en':
          'Basic Use of Fire Extinguishers\nA fire extinguisher is a portable device designed to extinguish or control small fires. It is a powerful tool, but it is only effective if used correctly and at the right time. The primary objective in any fire emergency is always evacuation, and the use of a fire extinguisher should only be considered if the fire is small, manageable, and not life-threatening.\n\nFire Classes and Types of Fire Extinguishers\nIt is essential to use the correct fire extinguisher for each type of fire. You can recognize the fire class and type of extinguisher by the labels.\n\nClass A: Fire involving solid materials (wood, paper, cloth). A water or foam extinguisher is used.\n\nClass B: Fire involving flammable liquids or gases (gasoline, oil, solvents). A dry chemical or CO2 extinguisher is used.\n\nClass C: Fire involving live electrical equipment (appliances, cables). A dry chemical or CO2 extinguisher is used.\n\nNote: Most general-use fire extinguishers in homes and offices are dry chemical and are effective for Classes A, B, and C.\n\nThe P.A.S.S. Procedure\nTo use a fire extinguisher safely and effectively, just remember the P.A.S.S. acronym:\n\nP (Pull): Pull the safety pin on top of the extinguisher. This breaks the seal and allows the extinguisher to operate.\n\nA (Aim): Point the extinguisher nozzle at the base of the fire, not the flames. By attacking the base, you will cut off the fuel source.\n\nS (Squeeze): Squeeze the handle or lever to release the extinguishing agent. Hold the extinguisher upright.\n\nS (Sweep): Sweep the nozzle back and forth across the base of the fire until the flames are extinguished.\n\nCritical Safety Rules\nHave an escape route: Make sure you have a clear path to the exit behind you before attempting to put out the fire.\n\nDo not use a fire extinguisher on a large fire. If the fire is larger than a trash can or if smoke is preventing you from breathing, leave the area immediately and evacuate.\n\nDo not be left without a fire extinguisher. If the extinguisher is empty and the fire does not go out, leave immediately.',
    },
    '3mvi9c2w': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // pagina_emergencias_eval
  {
    '8wb07k1c': {
      'es': 'Evaluacion Primaria',
      'en': 'Primary Assessment',
    },
    'byvcqphv': {
      'es':
          'La evaluación primaria es una revisión rápida, sistemática y de no más de 60 segundos que busca identificar y tratar las condiciones que ponen en riesgo la vida de una persona de manera inmediata. Su objetivo es estabilizar a la víctima antes de buscar otras lesiones.\n\nEl protocolo más usado por los profesionales de la salud se conoce como A-B-C-D-E. Cada letra corresponde a un paso que debes seguir en orden.\n\nPaso a Paso del Protocolo A-B-C-D-E\n1. A (Airway - Vía Aérea):\n\n¿La persona puede respirar?\n\nAcción: Revisa si la vía aérea está abierta y sin obstrucciones. Si la persona está consciente y puede hablar, su vía aérea está despejada. Si está inconsciente, inclina su cabeza suavemente hacia atrás y eleva su mentón para abrirla.\n\n2. B (Breathing - Respiración):\n\n¿La persona está respirando?\n\nAcción: Una vez que la vía aérea está abierta, observa, escucha y siente la respiración. Acerca tu mejilla a la boca y nariz de la víctima para sentir su aliento, mientras observas si su pecho se eleva y desciende. Si no respira, es una emergencia.\n\n3. C (Circulation - Circulación):\n\n¿La persona tiene pulso y no tiene hemorragias graves?\n\nAcción: Revisa el pulso (en la muñeca o el cuello). Busca y controla cualquier sangrado visible que sea abundante (hemorragia). Si hay sangrado masivo, debes detenerlo inmediatamente aplicando presión.\n\n4. D (Disability - Nivel de Consciencia):\n\n¿Cuál es el nivel de respuesta de la persona?\n\nAcción: Evalúa su nivel de consciencia usando el método A.V.P.U.:\n\nA - Alerta: ¿Está despierta y consciente?\n\nV - Verbal: ¿Responde cuando le hablas?\n\nP - Dolor (Pain): ¿Responde a un estímulo doloroso?\n\nU - Inconsciente (Unresponsive): No responde a ningún estímulo.\n\n5. E (Exposure - Exposición):\n\n¿Hay otras lesiones o condiciones que necesiten atención?\n\nAcción: Si es posible, revisa el cuerpo completo de la víctima en busca de otras lesiones (quemaduras, fracturas, etc.). Cubre a la persona para mantener su temperatura corporal y protegerla del entorno.\n\nLa evaluación primaria es un ciclo continuo. Si la condición de la víctima cambia, debes volver a evaluar desde el inicio (A).',
      'en':
          'The primary assessment is a quick, systematic review lasting no more than 60 seconds that seeks to identify and treat immediately life-threatening conditions. Its goal is to stabilize the victim before looking for other injuries.\n\nThe protocol most commonly used by healthcare professionals is known as the A-B-C-D-E protocol. Each letter corresponds to a step that you should follow in order.\n\nStep-by-Step A-B-C-D-E Protocol\n1. A (Airway):\n\nIs the person breathing?\n\nAction: Check if the airway is open and unobstructed. If the person is conscious and able to speak, their airway is clear. If they are unconscious, gently tilt their head back and lift their chin to open it.\n\n2. B (Breathing):\n\nIs the person breathing?\n\nAction: Once the airway is open, look, listen, and feel for breathing. Place your cheek against the victim\'s mouth and nose to feel their breath, while observing the rise and fall of their chest. If they are not breathing, it is an emergency.\n\n3. C (Circulation):\n\nDoes the person have a pulse and are not experiencing severe bleeding?\n\nAction: Check the pulse (at the wrist or neck). Look for and control any visible, heavy bleeding (hemorrhage). If there is heavy bleeding, stop it immediately by applying pressure.\n\n4. D (Disability - Level of Consciousness):\n\nWhat is the person\'s level of responsiveness?\n\nAction: Assess their level of consciousness using the A.V.P.U. method:\n\nA - Alert: Is the person awake and conscious?\n\nV - Verbal: Does the person respond when you speak to them?\n\nP - Pain: Does the person respond to a painful stimulus?\n\nU - Unresponsive: Does the person not respond to any stimulus.\n\n5. E (Exposure):\n\nAre there other injuries or conditions that require attention?\n\nAction: If possible, check the victim\'s entire body for other injuries (burns, fractures, etc.). Cover the person to maintain body temperature and protect them from the environment.\n\nThe primary assessment is a continuous cycle. If the victim\'s condition changes, you should reassess from the beginning (A).',
    },
    'x1ydtokk': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // pagina_emergencias_RCP
  {
    'f14d12aw': {
      'es': 'RCP en adultos',
      'en': 'CPR in adults',
    },
    'z75zt3we': {
      'es':
          'La Reanimación Cardiopulmonar (RCP) es un procedimiento de emergencia vital para salvar la vida de una persona que ha sufrido un paro cardíaco. Su objetivo es mantener el flujo de sangre y oxígeno hacia el cerebro y otros órganos vitales hasta que llegue la ayuda médica profesional. La RCP de alta calidad y sin interrupciones es la clave para la supervivencia.\n\nPaso a Paso de la RCP en Adultos\n1. Evalúa la Escena y la Persona\n\nAsegúrate de que la escena es segura para ti y para la víctima.\n\nVerifica el estado de conciencia: Toca a la persona, háblale en voz alta y pregunta: \"¿Se encuentra bien?\".\n\n2. Activa el Sistema de Emergencia\n\nSi la persona no responde, pide ayuda inmediatamente.\n\nLlama al 911 o al número de emergencia local y, si hay alguien más contigo, pídele que busque un DEA (Desfibrilador Externo Automático).\n\n3. Inicia las Compresiones (Paso C)\n\nAcuéstate a un lado de la víctima, de rodillas.\n\nColoca el talón de una mano en el centro del pecho de la víctima (en el esternón, entre los pezones).\n\nColoca la otra mano encima de la primera, entrelazando los dedos.\n\nMantén los brazos rectos, usa el peso de tu cuerpo y presiona fuerte y rápido.\n\nFrecuencia: 100 a 120 compresiones por minuto (al ritmo de la canción \"Stayin\' Alive\").\n\nProfundidad: Al menos 5 cm (2 pulgadas).\n\n4. Abre la Vía Aérea (Paso A)\n\nDespués de 30 compresiones, inclina suavemente la cabeza de la víctima hacia atrás con una mano y eleva el mentón con los dedos de la otra mano.\n\n5. Da las Respiraciones (Paso B)\n\nCon la vía aérea abierta, tapa la nariz de la víctima.\n\nHaz un sello hermético con tu boca sobre la boca de la víctima.\n\nDa 2 respiraciones de rescate, asegurándote de que el pecho se eleva en cada una.\n\n6. Continúa el Ciclo\n\nContinúa el ciclo de 30 compresiones y 2 respiraciones de rescate hasta que:\n\nLa persona empiece a moverse.\n\nLlegue el personal de emergencia.\n\nTe sientas agotado y no puedas continuar.\n\nImportante: Si no te sientes cómodo dando respiraciones de rescate, puedes realizar solo compresiones torácicas continuas y sin interrupciones hasta que llegue la ayuda.\n\nAviso Importante\nEste manual es una guía, pero no sustituye un curso formal de RCP con un instructor certificado. Te recomendamos encarecidamente buscar capacitación práctica para dominar estas habilidades.',
      'en':
          'Cardiopulmonary resuscitation (CPR) is a vital emergency procedure to save the life of a person who has suffered cardiac arrest. Its goal is to maintain blood and oxygen flow to the brain and other vital organs until professional medical help arrives. High-quality, uninterrupted CPR is the key to survival.\n\nStep-by-Step CPR for Adults\n1. Assess the Scene and the Person\n\nMake sure the scene is safe for you and the victim.\n\nCheck for consciousness: Touch the person, speak loudly, and ask, \"Are you okay?\"\n\n2. Activate the Emergency System\n\nIf the person does not respond, call for help immediately.\n\nCall 911 or your local emergency number, and if someone else is with you, ask them to get an AED (Automated External Defibrillator).\n\n3. Begin Compressions (Step C)\n\nLie on one side of the victim, kneeling.\n\nPlace the heel of one hand on the center of the victim\'s chest (on the sternum, between the nipples).\n\nPlace the other hand on top of the first, interlacing your fingers.\n\nKeep your arms straight, use your body weight, and press hard and fast.\n\nRate: 100 to 120 compressions per minute (to the beat of the song \"Stayin\' Alive\").\n\nDepth: At least 5 cm (2 inches).\n\n4. Open the Airway (Step A)\n\nAfter 30 compressions, gently tilt the victim\'s head back with one hand and lift the chin with the fingers of your other hand.\n\n5. Give Breaths (Step B)\n\nWith the airway open, close the victim\'s nose.\n\nMake a tight seal with your mouth over the victim\'s mouth.\n\nGive 2 rescue breaths, making sure the chest rises with each one.\n\n6. Continue the Cycle\n\nContinue the cycle of 30 compressions and 2 rescue breaths until:\n\nThe person begins to move.\n\nEmergency personnel arrive.\n\nYou feel exhausted and unable to continue.\n\nImportant: If you are not comfortable giving rescue breaths, you may only perform continuous, uninterrupted chest compressions until help arrives.\n\nImportant Notice\nThis manual is a guide, but it does not replace a formal CPR course with a certified instructor. We strongly recommend seeking hands-on training to master these skills.',
    },
    'plp36mto': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // pagina_emergencias_obstruccion
  {
    'ibtjyihq': {
      'es': 'Obstruccion de vias aereas',
      'en': 'Airway obstruction',
    },
    'qwjsmnb6': {
      'es':
          'La obstrucción de la vía aérea, comúnmente conocida como atragantamiento, ocurre cuando un objeto extraño bloquea total o parcialmente el paso del aire a los pulmones. Es una emergencia que requiere una acción rápida y decidida.\n\nCómo Reconocer un Atragantamiento\nSeñal universal: La persona se lleva una o ambas manos al cuello.\n\nNo puede hablar, toser ni respirar.\n\nSu rostro puede tornarse azulado (cianosis).\n\nProcedimiento en un Adulto Consciente\nSi la persona está atragantándose y no puede hablar o toser, sigue estos pasos:\n\nPaso 1: Da Golpes en la Espalda\n\nColócate detrás de la persona.\n\nInclínala un poco hacia adelante.\n\nCon el talón de la mano, da 5 golpes firmes y secos entre sus omóplatos (en la parte superior de la espalda).\n\nPaso 2: Realiza la Maniobra de Heimlich (Compresiones Abdominales)\n\nSi los golpes en la espalda no funcionan, realiza la maniobra de Heimlich.\n\nPárate detrás de la persona.\n\nRodea su cintura con tus brazos.\n\nCierra una mano en un puño y colócala justo por encima de su ombligo.\n\nAgarra tu puño con tu otra mano.\n\nRealiza compresiones rápidas y ascendentes, como si quisieras levantar a la persona.\n\nRepite el procedimiento hasta que el objeto sea expulsado o la persona pierda el conocimiento.\n\nProcedimiento en un Adulto Inconsciente\nSi la persona que se atraganta pierde el conocimiento, sigue estos pasos inmediatamente:\n\nPaso 1: Llama a la Emergencia\n\nPide a alguien que llame al 911 o al número de emergencia y que busque un DEA.\n\nSi estás solo, haz la llamada tú mismo.\n\nPaso 2: Inicia la Reanimación Cardiopulmonar (RCP)\n\nColoca a la persona en el suelo.\n\nComienza las compresiones torácicas como lo harías en la RCP (30 compresiones, 2 ventilaciones).\n\nAntes de dar cada ventilación, revisa dentro de la boca de la persona para ver si puedes ver el objeto. Si lo ves, retíralo cuidadosamente.\n\nAviso Importante\nEste manual es una guía, pero no sustituye un curso formal de primeros auxilios. Te recomendamos encarecidamente buscar capacitación práctica para dominar estas habilidades.\n\n',
      'en':
          'Airway obstruction, commonly known as choking, occurs when a foreign object completely or partially blocks the passage of air to the lungs. It is an emergency that requires swift and decisive action.\n\nHow to Recognize Choking\nUniversal Sign: The person puts one or both hands to their neck.\n\nThey cannot speak, cough, or breathe.\n\nTheir face may turn blue (cyanosis).\n\nProcedure for a Conscious Adult\nIf the person is choking and cannot speak or cough, follow these steps:\n\nStep 1: Back Blows\n\nStand behind the person.\n\nLean them forward slightly.\n\nWith the heel of your hand, deliver 5 firm, sharp blows between their shoulder blades (on the upper back).\n\nStep 2: Perform the Heimlich Maneuver (Abdominal Thrusts)\n\nIf back blows don\'t work, perform the Heimlich maneuver.\n\nStand behind the person.\n\nEnclose your arms around their waist.\n\nMake a fist with one hand and place it just above their navel.\n\nGrasp your fist with your other hand.\n\nPerform rapid, upward thrusts, as if you were trying to lift the person.\n\nRepeat the procedure until the object is expelled or the person loses consciousness.\n\nProcedure for an Unconscious Adult\nIf the choking person loses consciousness, follow these steps immediately:\n\nStep 1: Call 911\n\nHave someone call 911 or the emergency number and get an AED.\n\nIf you are alone, make the call yourself.\n\nStep 2: Begin Cardiopulmonary Resuscitation (CPR)\n\nPlace the person on the floor.\n\nBegin chest compressions as you would for CPR (30 compressions, 2 breaths).\n\nBefore giving each breath, check inside the person\'s mouth to see if you can see the object. If you do, carefully remove it.\n\nImportant Notice\nThis manual is a guide, but it is not a substitute for a formal first aid course. We strongly recommend that you seek practical training to master these skills.',
    },
    '3wlarf25': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // pagina_emergencias_dificultad
  {
    '16sklgu1': {
      'es': 'Dificultad respiratoria',
      'en': 'Breathing difficulty',
    },
    'm1ecfnn4': {
      'es':
          'La dificultad respiratoria es un síntoma que indica que una persona no está recibiendo suficiente oxígeno. A diferencia de un atragantamiento, la vía aérea no está completamente bloqueada, pero la respiración es difícil y trabajosa. Esta es una emergencia médica que requiere atención profesional inmediata.\n\nCómo Reconocer la Dificultad Respiratoria\nPresta atención a las siguientes señales:\n\nRespiración rápida o lenta: La persona respira de manera anormalmente rápida o, por el contrario, muy lentamente.\n\nRespiración ruidosa: Se pueden escuchar silbidos (sibilancias), ronquidos o un gorgoteo al respirar.\n\nUso de músculos accesorios: Se observa que la persona se esfuerza para respirar, usando los músculos del cuello y los hombros.\n\nCambio en el color de la piel: Los labios, la cara o las uñas pueden ponerse azules o pálidos.\n\nSensación de pánico: La persona se muestra ansiosa o asustada.\n\nPosición de la persona: Puede inclinarse hacia adelante en busca de aire.\n\nProcedimiento: Qué Hacer\nPaso 1: Llama al 911 (o al número de emergencia)\n\nEsta es una emergencia. Llama a los servicios de emergencia de inmediato y describe lo que está sucediendo.\n\nPaso 2: Mantén la Calma\n\nHabla con la persona de forma tranquila y tranquilizadora. Tu calma puede reducir su ansiedad y ayudarla a respirar mejor.\n\nPaso 3: Ayuda a la Persona a Sentarse\n\nNo la acuestes. Ayúdala a sentarse en una posición cómoda, preferiblemente inclinada hacia adelante. Esta posición facilita la expansión de los pulmones.\n\nPaso 4: Afloja la Ropa Ajustada\n\nAfloja cualquier prenda que pueda restringir la respiración, como cuellos de camisa, corbatas o cinturones.\n\nPaso 5: No Ofrezcas Comida o Bebida\n\nNo le des nada a la persona para comer o beber. Esto podría empeorar la situación.\n\nPaso 6: Administra Medicación si es Necesario\n\nSi la persona tiene un inhalador (para asma) o alguna otra medicación prescrita para problemas respiratorios, ayúdala a usarla si te lo pide y te sientes cómodo haciéndolo.\n\nAviso Importante\nEste manual es una guía, no un sustituto de la atención médica profesional. Una vez que has llamado a los servicios de emergencia, tu rol es brindar apoyo y consuelo hasta que lleguen los profesionales.',
      'en':
          'Respiratory distress is a symptom that indicates a person is not getting enough oxygen. Unlike choking, the airway is not completely blocked, but breathing is difficult and labored. This is a medical emergency that requires immediate professional attention.\n\nHow to Recognize Respiratory Distress\nPay attention to the following signs:\n\nRapid or slow breathing: The person is breathing abnormally rapidly or, conversely, very slowly.\n\nNoisy breathing: Wheezing, snoring, or gurgling may be heard when breathing.\n\nUse of accessory muscles: The person is observed struggling to breathe, using the neck and shoulder muscles.\n\nChange in skin color: The lips, face, or fingernails may turn blue or pale.\n\nSense of panic: The person appears anxious or scared.\n\nPosition of the person: They may lean forward gasping for air.\n\nProcedure: What to Do\nStep 1: Call 911 (or the emergency number)\n\nThis is an emergency. Call emergency services immediately and describe what is happening.\n\nStep 2: Stay Calm\n\nTalk to the person in a calm and reassuring manner. Your calmness can reduce their anxiety and help them breathe better.\n\nStep 3: Help the Person Sit Up\n\nDon\'t lie them down. Help them sit in a comfortable position, preferably leaning forward. This position helps their lungs expand.\n\nStep 4: Loosen Tight Clothing\n\nLoosen any clothing that may restrict breathing, such as shirt collars, ties, or belts.\n\nStep 5: Don\'t Offer Food or Drinks\n\nDon\'t give the person anything to eat or drink. This could make the situation worse.\n\nStep 6: Administer Medication if Necessary\n\nIf the person has an inhaler (for asthma) or other prescribed medication for breathing problems, assist them in using it if they ask and you feel comfortable doing so.\n\nImportant Notice\nThis manual is a guide, not a substitute for professional medical care. Once you have called emergency services, your role is to provide support and comfort until professionals arrive.',
    },
    'nabbr96o': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // pagina_emergencias_convulsiones
  {
    'otbcilzj': {
      'es': 'Convulsiones',
      'en': 'Seizures',
    },
    'vzkbbho9': {
      'es':
          'Una convulsión es una descarga eléctrica descontrolada en el cerebro que causa movimientos musculares involuntarios, rigidez y, a veces, pérdida de conciencia. Aunque puede parecer aterrador, tu principal objetivo es proteger a la persona de cualquier daño mientras dura el episodio.\n\nCómo Reconocer una Convulsión\nPérdida súbita de la conciencia.\n\nRigidez del cuerpo, seguida de movimientos involuntarios y espasmódicos de los brazos, piernas y cabeza.\n\nEmisión de sonidos o un grito al inicio de la convulsión.\n\nPosible mordedura de la lengua, labios, o espuma en la boca.\n\nProcedimiento: Qué Hacer\nPaso 1: Protege a la Persona\n\nAleja a la persona de cualquier objeto cercano (muebles, bordes afilados) que pueda causarle daño.\n\nColoca algo suave (como una chaqueta doblada) bajo su cabeza.\n\nPaso 2: Colócalo de Lado\n\nUna vez que los movimientos disminuyan, coloca a la persona suavemente sobre su costado en la posición de recuperación. Esto ayuda a que las vías respiratorias se mantengan despejadas y previene la aspiración de fluidos.\n\nPaso 3: Mide el Tiempo\n\nUsa un reloj para cronometrar la duración de la convulsión. Si dura más de 5 minutos, llama a emergencia.\n\nQué NO Hacer ⚠️\nNo restrinjas los movimientos de la persona. Sostenerla o intentar detener sus movimientos puede causar lesiones musculares o fracturas.\n\nNo pongas nada en la boca. Introducir objetos o tus dedos en la boca de una persona durante una convulsión puede causar una lesión grave o la obstrucción de la vía aérea.\n\nPaso 4: Después de la Convulsión\nPermanece al lado de la persona hasta que se recupere completamente.\n\nHabla con calma y tranquilidad.\n\nLa persona puede sentirse confundida, cansada o adormecida. Permítele descansar.\n\nPaso 5: Cuándo Llamar al 911\nDebes llamar inmediatamente a los servicios de emergencia si:\n\nEs la primera vez que la persona tiene una convulsión.\n\nLa convulsión dura más de 5 minutos.\n\nSe presentan varias convulsiones seguidas.\n\nLa persona tiene dificultad para respirar después de la convulsión.\n\nLa convulsión ocurre en el agua.\n\n',
      'en':
          'A seizure is an uncontrolled electrical discharge in the brain that causes involuntary muscle movements, stiffness, and sometimes loss of consciousness. Although it may seem frightening, your main goal is to protect the person from harm while the episode lasts.\n\nHow to Recognize a Seizure\nSudden loss of consciousness.\n\nBody stiffness, followed by involuntary, jerky movements of the arms, legs, and head.\n\nEmitting sounds or a scream at the onset of the seizure.\n\nPossible biting of the tongue, lips, or foaming at the mouth.\n\nProcedure: What to Do\nStep 1: Protect the Person\n\nMove the person away from any nearby objects (furniture, sharp edges) that could cause harm.\n\nPlace something soft (such as a folded jacket) under their head.\n\nStep 2: Place on Their Side\n\nOnce the movements slow down, gently place the person on their side in the recovery position. This helps keep the airway clear and prevents fluid aspiration.\n\nStep 3: Time It\n\nUse a watch to time the duration of the seizure. If it lasts more than 5 minutes, call emergency services.\n\nWhat NOT to Do ⚠️\nDo not restrict the person\'s movements. Holding them or trying to stop them can cause muscle injuries or fractures.\n\nDo not put anything in their mouth. Putting objects or your fingers in a person\'s mouth during a seizure can cause serious injury or airway obstruction.\n\nStep 4: After the Seizure\nStay by the person\'s side until they are fully recovered.\n\nSpeak calmly and reassuringly.\n\nThe person may feel confused, tired, or drowsy. Allow them to rest.\n\nStep 5: When to Call 911\nYou should immediately call emergency services if:\n\nThis is the first time the person has had a seizure.\n\nThe seizure lasts more than 5 minutes.\n\nSeveral seizures occur in a row.\n\nThe person has difficulty breathing after the seizure.\n\nThe seizure occurs in the water.',
    },
    '8xojbbsq': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // pagina_movilizacion_seguridad
  {
    'vubty5bn': {
      'es': 'Seguridad de la escena y EPP',
      'en': 'Scene safety and PPE',
    },
    'd4f3w853': {
      'es':
          'El primer y más importante paso en cualquier emergencia es evaluar la seguridad del entorno. Un primer interviniente no puede ayudar a nadie si él mismo se convierte en una víctima. Tu seguridad es la máxima prioridad.\n\nPaso a Paso para Evaluar la Escena\nAnaliza la situación a distancia: Antes de acercarte, detente y observa el entorno. Hazte estas preguntas:\n\n¿Hay peligros evidentes? (Tráfico, cables eléctricos caídos, fuego, humo, productos químicos, gases tóxicos, etc.).\n\n¿Qué causó la lesión? (Un accidente de auto, una caída desde altura, etc.).\n\n¿Cuántas víctimas hay?\n\n¿Necesito ayuda profesional inmediata?\n\nProtégete a ti mismo: Si la escena no es segura, no entres. Tu rol es llamar a los servicios de emergencia (911) y esperar en un lugar seguro hasta que lleguen los profesionales.\n\nAsegura la zona: Si la escena es segura (o se puede hacer segura), puedes tomar medidas para proteger a la víctima y a otros, como encender las luces de emergencia del auto o alejar a los curiosos.\n\nEquipo de Protección Personal (EPP)\nEl EPP actúa como una barrera entre tú y los fluidos corporales de la víctima (sangre, saliva, etc.) para prevenir la transmisión de enfermedades. Su uso es vital en cualquier situación.\n\nElementos básicos de EPP:\n\nGuantes de látex o nitrilo: Son la barrera más importante. Debes usarlos siempre que vayas a tener contacto directo con la víctima.\n\nMascarilla con protección ocular: En situaciones donde pueda haber salpicaduras de sangre o fluidos, una mascarilla y protección para los ojos son cruciales.\n\nRecuerda: Si no tienes EPP, usa barreras improvisadas como una bolsa de plástico para las manos. ¡Cualquier barrera es mejor que ninguna!\n',
      'en':
          'The first and most important step in any emergency is to assess the safety of the surroundings. A first responder cannot help anyone if they themselves become a victim. Your safety is the top priority.\n\nStep-by-Step Scene Assessment\nAnalyze the situation from a distance: Before approaching, stop and observe the surroundings. Ask yourself these questions:\n\nAre there obvious hazards? (Traffic, downed power lines, fire, smoke, chemicals, toxic gases, etc.)\n\nWhat caused the injury? (A car accident, a fall from a height, etc.)\n\nHow many victims are there?\n\nDo I need immediate professional help?\n\nProtect yourself: If the scene is unsafe, do not enter. Your role is to call emergency services (911) and wait in a safe place until professionals arrive.\n\nSecure the area: If the scene is secure (or can be made secure), you can take steps to protect the victim and others, such as turning on the car\'s hazard lights or keeping onlookers away.\n\nPersonal Protective Equipment (PPE)\nPPE acts as a barrier between you and the victim\'s bodily fluids (blood, saliva, etc.) to prevent the transmission of disease. Its use is vital in any situation.\n\nPPE Basics:\n\nLatex or nitrile gloves: These are the most important barrier. You should wear them whenever you have direct contact with the victim.\n\nMask with eye protection: In situations where blood or fluid splashes may occur, a mask and eye protection are crucial.\n\nRemember: If you don\'t have PPE, use improvised barriers such as a plastic bag for your hands. Any barrier is better than none!',
    },
    'vywfcrzd': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // pagina_movilizacion_decision
  {
    'rthqp7z6': {
      'es': 'Evaluacion y decision de movilizar',
      'en': 'Evaluation and decision to mobilize',
    },
    'd8737y5g': {
      'es':
          'El principio de oro en el rescate de una víctima es: \'No muevas a la víctima a menos que su vida esté en peligro inminente.\'\n\nLa movilización incorrecta puede causar lesiones graves, especialmente en la columna vertebral o el cuello, lo que podría resultar en parálisis.\n\nCuándo NO debes movilizar\nEn la mayoría de los casos, lo más seguro es dejar a la víctima en el lugar donde la encuentres. No la muevas si:\n\nNo hay un peligro inmediato: La escena es segura y la persona está estable.\n\nSospechas de lesión en la columna: Si la víctima cayó de una altura, sufrió un accidente de auto o se queja de dolor de espalda o cuello.\n\nLa víctima está consciente: Pídele que no se mueva y que mantenga la calma.\n\nCuándo SÍ debes movilizar (Excepciones)\nSolo debes considerar mover a una víctima en las siguientes situaciones extremas:\n\nHay un peligro inmediato: Un incendio, un derrumbe, una explosión, cables eléctricos caídos, o un vehículo que está a punto de explotar.\n\nNecesitas acceder a otra víctima: La persona que está más grave y que requiere ayuda urgente está debajo o detrás de otra víctima que se interpone en tu camino.\n\nPara realizar RCP: Si la persona no está en una superficie firme (por ejemplo, en una cama) y necesita RCP.\n\nTécnicas Básicas de Movilización de Emergencia\nSi te enfrentas a una de las excepciones anteriores, debes usar técnicas que minimicen el riesgo de lesiones.\n\nArrastre de emergencia: El método más seguro y rápido. Sujeta la ropa de la víctima por los hombros y arrástrala hacia una zona segura. No levantes a la víctima, simplemente arrástrala.\n\nArrastre de manta: Si tienes una manta, lona o sábana, colócala con cuidado debajo de la víctima y arrástrala usando la manta. Esto distribuye el peso y minimiza el riesgo de lesiones.\n\nCarga de bombero (para personas conscientes y sin lesiones graves): Consiste en cargar a la víctima sobre tu hombro, lo cual permite un traslado rápido y seguro.\n\nImportante: Estas técnicas son solo para situaciones de vida o muerte. No reemplazan la formación profesional.',
      'en':
          'The golden principle in rescuing a victim is: \"Do not move the victim unless their life is in imminent danger.\"\n\nImproper movement can cause serious injuries, especially to the spine or neck, which could result in paralysis.\n\nWhen NOT to Move\nIn most cases, it is safest to leave the victim where you find them. Do not move them if:\n\nThere is no immediate danger: The scene is safe and the person is stable.\n\nSuspected spinal injury: If the victim fell from a height, was in a car accident, or is complaining of back or neck pain.\n\nThe victim is conscious: Ask them not to move and to remain calm.\n\nWhen to Move (Exceptions)\nYou should only consider moving a victim in the following extreme situations:\n\nThere is immediate danger: A fire, a collapse, an explosion, downed power lines, or a vehicle that is about to explode.\n\nYou need to access another victim: The person who is in more serious condition and requires urgent help is underneath or behind another victim who is in your way.\n\nTo perform CPR: If the person is not on a firm surface (for example, in a bed) and needs CPR.\n\nBasic Emergency Movement Techniques\nIf you are faced with one of the above exceptions, you should use techniques that minimize the risk of injury.\n\nEmergency Drag: The safest and fastest method. Grab the victim\'s clothing by the shoulders and drag them to a safe area. Do not lift the victim; simply drag them.\n\nBlanket Drag: If you have a blanket, tarp, or sheet, carefully place it underneath the victim and drag them using the blanket. This distributes the weight and minimizes the risk of injury.\n\nFirefighter Carry (for conscious, non-seriously injured people): This involves lifting the victim over your shoulder, allowing for quick and safe transfer.\n\nImportant: These techniques are for life-or-death situations only. They do not replace professional training.',
    },
    'lxtz71tl': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // pagina_movilizacion_translado
  {
    'sbztwaj3': {
      'es': 'Translado de cama',
      'en': 'Bed transfer',
    },
    'p02lyvx3': {
      'es':
          'Traslado de Cama (Movilización Segura de Pacientes)\nEl traslado de un paciente de una cama a otra es una tarea que requiere técnica para evitar lesiones tanto al paciente como a quien lo asiste. No se trata de fuerza, sino de usar el cuerpo de forma inteligente. Este procedimiento es para pacientes estables y no lesionados que necesitan ser movilizados.\n\nPrincipios Clave para una Movilización Segura\nComunícate: Explica al paciente lo que harás. Esto lo calma y permite que coopere.\n\nEvalúa la situación: Considera el peso del paciente, su estado de conciencia y si puede ayudar en la movilización.\n\nPrepara el entorno: Baja la cama, bloquea las ruedas y retira cualquier objeto que pueda ser un obstáculo.\n\nUsa tus piernas, no tu espalda: Mantén la espalda recta y dobla las rodillas. La fuerza para levantar y mover debe venir de tus piernas.\n\n\nProcedimiento Paso a Paso (Dos Rescatistas)\nLa movilización con dos personas es el método más seguro.\n\nPosición de los rescatistas: Un rescatista se coloca a la altura de los hombros y el otro a la altura de las caderas del paciente.\n\nAlinea al paciente: Asegúrate de que el paciente esté alineado con la cama de destino.\n\nLevanta al paciente: Pídele al paciente que se cruce de brazos sobre el pecho. Los rescatistas deben coordinarse. A la cuenta de tres, levanten el paciente usando una sábana de arrastre o directamente por debajo de la cabeza/hombros y las caderas.\n\nMovimiento coordinado: Muevan al paciente como una sola unidad hacia la cama de destino. La coordinación es clave para evitar movimientos bruscos.\n\nPosición final: Una vez en la nueva cama, acomoda al paciente para que esté cómodo y seguro.\n\nTécnica de un Solo Rescatista\nSolo se debe usar en casos de pacientes muy ligeros o que puedan colaborar. Colócate al costado del paciente, desliza un brazo por debajo de su cabeza y otro por sus rodillas. Con la espalda recta, levántalo con las piernas para girarlo y sentarlo en la cama.',
      'en':
          'Bed Transfer (Safe Patient Mobilization)\nTransferring a patient from one bed to another requires skill to avoid injury to both the patient and the caregiver. It\'s not about strength, but about using your body intelligently. This procedure is for stable, uninjured patients who need to be moved.\n\nKey Principles for Safe Mobilization\nCommunicate: Explain to the patient what you will do. This calms them and allows them to cooperate.\n\nAssess the situation: Consider the patient\'s weight, their level of consciousness, and whether they can assist with the move.\n\nPrepare the environment: Lower the bed, lock the wheels, and remove any objects that could be an obstacle.\n\nUse your legs, not your back: Keep your back straight and bend your knees. Lifting and moving strength should come from your legs.\n\nStep-by-Step Procedure (Two Rescuers)\nTwo-person mobilization is the safest method.\n\nRescuer Position: One rescuer stands at shoulder height and the other at hip height.\n\nAlign the Patient: Ensure the patient is aligned with the destination bed.\n\nLift the Patient: Ask the patient to cross their arms over their chest. The rescuers must coordinate. On the count of three, lift the patient using a drag sheet or directly under the head/shoulders and hips.\n\nCoordinated Movement: Move the patient as a single unit to the destination bed. Coordination is key to avoid sudden movements.\n\nFinal Position: Once in the new bed, position the patient so they are comfortable and secure.\n\nSingle-Rescuer Technique\nShould only be used for very light or cooperative patients. Position yourself at the patient\'s side, slide one arm under their head and the other across their knees. With your back straight, lift him up with your legs to turn him over and sit him on the bed.',
    },
    'u8fio476': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // pagina_movilizacion_levantamiento
  {
    'g7s484w0': {
      'es': 'levantamiento desde el suelo',
      'en': 'lifting from the ground',
    },
    '13t1bzb2': {
      'es':
          'Levantar a una persona del suelo es una de las tareas más exigentes en primeros auxilios y debe hacerse con la técnica correcta para evitar lesiones en la espalda tanto del rescatista como de la víctima. Siempre que sea posible, el levantamiento debe realizarse con la ayuda de al menos una persona más.\n\nPrincipios Clave para un Levantamiento Seguro\nEvalúa la situación: Asegúrate de que no haya lesiones en la columna, el cuello o las piernas antes de intentar un levantamiento. Si sospechas de una lesión grave, no levantes a la persona.\n\nComunícate: Habla con la víctima y con los otros rescatistas. Explica el plan y pónganse de acuerdo antes de iniciar cualquier movimiento.\n\nUsa la fuerza de tus piernas: Mantén la espalda recta y levanta doblando las rodillas.\n\n\nCoordinación: Todos los rescatistas deben moverse al mismo tiempo, como una sola unidad.\n\nProcedimiento Paso a Paso (Dos Rescatistas)\nEste es el método más seguro para levantar a una persona consciente y sin lesiones evidentes de la columna vertebral.\n\nPosiciónate: Un rescatista se arrodilla al lado de la cabeza y los hombros de la víctima. El otro se arrodilla a la altura de las rodillas.\n\nPreparación: Ambos rescatistas pasan un brazo por debajo de la espalda y el otro por debajo de las rodillas (en caso del rescatista de abajo) o los hombros (en el caso del de arriba).\n\nEl levantamiento: A la cuenta de tres, levanten a la víctima de forma coordinada. Mantengan su espalda recta y usen la fuerza de las piernas para ponerse de pie. El objetivo es levantar a la víctima de forma pareja y estable.\n\nMovimiento: Trasladen a la persona hacia una silla, una camilla o una cama, manteniéndola siempre en una posición estable.\n\nLevantamiento de una Sola Persona\nEste procedimiento solo debe usarse en casos de urgencia extrema y con personas muy ligeras o que puedan colaborar.\n\nPaso 1: Ayuda a la víctima a sentarse.\n\nPaso 2: Pasa tus brazos por debajo de sus axilas y sujeta sus antebrazos.\n\nPaso 3: Con la espalda recta, levanta a la persona usando tus piernas hasta que esté de pie.\n\nRecuerda: Este manual es una guía, pero el levantamiento desde el suelo es una técnica que requiere capacitación práctica para ser dominada.',
      'en':
          'Lifting a person from the ground is one of the most demanding tasks in first aid and must be done with proper technique to avoid back injuries for both the rescuer and the victim. Whenever possible, the lift should be performed with the assistance of at least one other person.\n\nKey Principles for a Safe Lift\nAssess the situation: Make sure there are no injuries to the spine, neck, or legs before attempting a lift. If you suspect a serious injury, do not lift the person.\n\nCommunicate: Talk to the victim and the other rescuers. Explain the plan and agree before starting any movement.\n\nUse your leg strength: Keep your back straight and lift by bending your knees.\n\nCoordination: All rescuers must move at the same time, as a single unit.\n\nStep-by-Step Procedure (Two Rescuers)\nThis is the safest method for lifting a conscious person with no obvious spinal injuries.\n\nPositioning: One rescuer kneels beside the victim\'s head and shoulders. The other kneels at knee level.\n\nPreparation: Both rescuers place one arm under the back and the other under the knees (for the rescuer below) or the shoulders (for the rescuer above).\n\nLifting: On the count of three, lift the victim in a coordinated manner. Keep your back straight and use leg strength to stand. The goal is to lift the victim in an even and stable manner.\n\nMoving: Transfer the person to a chair, stretcher, or bed, always keeping them in a stable position.\n\nSingle-Person Lift\nThis procedure should only be used in cases of extreme emergency and with very light or assistive individuals.\n\nStep 1: Help the victim sit.\n\nStep 2: Pass your arms under their armpits and hold their forearms.\n\nStep 3: Keeping your back straight, lift the person using your legs until they are standing.\n\nRemember: This manual is a guide, but lifting from the floor is a technique that requires practical training to master.',
    },
    'se94eqsn': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // pagina_movilizacion_fijacion
  {
    'qvvgmwvz': {
      'es': 'Dispositivos y fijacion',
      'en': 'Devices and fixation',
    },
    'hl1jkyzj': {
      'es':
          'La inmovilización es un procedimiento de primeros auxilios que se utiliza para estabilizar una lesión, como una fractura, esguince o luxación. El objetivo es evitar que la lesión se mueva, lo que reduce el dolor, previene daños adicionales a los tejidos y facilita el transporte seguro del paciente.\n\nPrincipios Básicos de la Inmovilización\nEvalúa la lesión: Antes de inmovilizar, revisa la zona para detectar hinchazón, deformidad o dolor severo.\n\nNo reacomodes: Nunca intentes enderezar o reacomodar un hueso o una articulación. Solo inmoviliza la lesión tal como la encuentras.\n\nFija dos articulaciones: El dispositivo de inmovilización (férula) debe cubrir la articulación por encima y por debajo de la lesión para asegurar que no haya movimiento.\n\nAcolcha: Usa vendas, tela o cualquier material suave para acolchar la férula y proteger los puntos de presión, evitando lesiones en la piel.\n\nTipos de Dispositivos y Cómo Usarlos\n1. Férula Improvsada\nSe puede crear una férula con materiales rígidos que tengas a la mano, como un pedazo de cartón, una revista enrollada, o incluso una rama.\n\nPaso 1: Coloca el material rígido a lo largo de la lesión.\n\nPaso 2: Asegura la férula con vendas o trozos de tela, sin apretar demasiado. Asegúrate de que los vendajes no corten la circulación.\n\n2. Cabestrillo para el brazo\nUn cabestrillo es ideal para inmovilizar lesiones en el hombro, el brazo o el codo.\n\nPaso 1: Usa una venda triangular o un pedazo de tela grande.\n\nPaso 2: Coloca la tela sobre el pecho del paciente y pasa el brazo lesionado a través de ella.\n\nPaso 3: Amarra los extremos de la tela por detrás del cuello, asegurándote de que el brazo esté cómodo y que el nudo no presione la columna.\n\n3. Vendaje en Forma de Ocho\nEste tipo de vendaje es útil para esguinces en el tobillo o la muñeca, y proporciona un soporte firme sin limitar la circulación.\n\nPaso 1: Empieza el vendaje con una vuelta completa sobre el tobillo o muñeca.\n\nPaso 2: Forma un \"8\" al pasar el vendaje por debajo del pie (en el caso del tobillo) y sobre el empeine. Repite el movimiento.\n\nPaso 3: Termina con una vuelta completa y sujeta con una cinta adhesiva o un gancho.\n\nImportante: La inmovilización es una ayuda temporal. Después de inmovilizar la lesión, busca atención médica profesional de inmediato.',
      'en':
          'Immobilization is a first aid procedure used to stabilize an injury, such as a fracture, sprain, or dislocation. The goal is to prevent the injury from moving, which reduces pain, prevents further tissue damage, and facilitates safe patient transport.\n\nBasic Principles of Immobilization\nAssess the injury: Before immobilizing, check the area for swelling, deformity, or severe pain.\n\nDo not reposition: Never attempt to straighten or reposition a bone or joint. Only immobilize the injury as you find it.\n\nFix two joints: The immobilization device (splint) should cover the joint above and below the injury to ensure there is no movement.\n\nPadding: Use bandages, cloth, or any soft material to pad the splint and protect pressure points, preventing skin injury.\n\nTypes of Devices and How to Use Them\n1. Makeshift Splint\nA splint can be created with rigid materials you have on hand, such as a piece of cardboard, a rolled-up magazine, or even a branch.\n\nStep 1: Place the rigid material along the injury.\n\nStep 2: Secure the splint with bandages or pieces of cloth, without tightening it too much. Make sure the bandages do not cut off circulation.\n\n2. Arm Sling\nA sling is ideal for immobilizing injuries to the shoulder, arm, or elbow.\n\nStep 1: Use a triangular bandage or a large piece of cloth.\n\nStep 2: Place the cloth over the patient\'s chest and pass the injured arm through it.\n\nStep 3: Tie the ends of the cloth behind the neck, making sure the arm is comfortable and that the knot does not put pressure on the spine.\n\n3. Figure-Eight Bandage\nThis type of bandage is useful for ankle or wrist sprains and provides firm support without restricting circulation.\n\nStep 1: Begin the bandage with a full wrap around the ankle or wrist.\n\nStep 2: Form a figure 8 by passing the bandage under the foot (in the case of the ankle) and over the instep. Repeat the movement.\n\nStep 3: Finish with a full wrap and secure with tape or a hook and loop.\n\nImportant: Immobilization is a temporary aid. After immobilizing the injury, seek professional medical attention immediately.',
    },
    '3lg64i7k': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // Roles
  {
    'y3hjh04j': {
      'es': 'Rol',
      'en': 'Role',
    },
    '96wvyx77': {
      'es': 'Select...',
      'en': 'Select...',
    },
    '2t5ze216': {
      'es': 'Search...',
      'en': 'Search...',
    },
    'qfi3l3bf': {
      'es': 'Option 1',
      'en': 'Option 1',
    },
    '5up9xu8g': {
      'es': 'Option 2',
      'en': 'Option 2',
    },
    'nvd51ocl': {
      'es': 'Option 3',
      'en': 'Option 3',
    },
    'ehh1u1gd': {
      'es': 'Editar Rol',
      'en': 'Create Shift',
    },
    'd1jh1q0a': {
      'es': 'Agregar Rol',
      'en': 'Create Shift',
    },
    'roitlaep': {
      'es': 'Eliminar Rol',
      'en': 'Create Shift',
    },
    'e76t451t': {
      'es': 'Editar roles',
      'en': 'Create Shift',
    },
    'l3o9lgdy': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // AgregarRol
  {
    'yxl4bm3r': {
      'es': 'ID Rol',
      'en': 'Role ID',
    },
    'b64t33v3': {
      'es': 'TextField',
      'en': 'TextField',
    },
    'edjtkm4j': {
      'es': 'Nombre del rol',
      'en': 'Role name',
    },
    'mbqv1o00': {
      'es': 'TextField',
      'en': 'TextField',
    },
    '0lehbrpx': {
      'es': 'AgregarRol',
      'en': 'AddRole',
    },
    'boran1l8': {
      'es': 'Agregar rol',
      'en': 'Add role',
    },
    '9ow8d27b': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // EditarRolCopy
  {
    'k2c5ld5f': {
      'es': 'NombreRol',
      'en': 'NameRole',
    },
    'rg5kqwhw': {
      'es': 'Select...',
      'en': 'Select...',
    },
    '2vcfzu0l': {
      'es': 'Search...',
      'en': 'Search...',
    },
    '3zjak5t3': {
      'es': 'Option 1',
      'en': 'Option 1',
    },
    'xcwwg602': {
      'es': 'Option 2',
      'en': 'Option 2',
    },
    'pd8lgl9q': {
      'es': 'Option 3',
      'en': 'Option 3',
    },
    '0r5fmdjv': {
      'es': 'Nuevo rol',
      'en': 'New role',
    },
    '9qrfo3cq': {
      'es': 'Nombre del rol',
      'en': 'Role name',
    },
    'hhymacq2': {
      'es': 'EditarRol',
      'en': 'EditRole',
    },
    '7mwh41cz': {
      'es': 'Agregar rol',
      'en': 'Add role',
    },
    'amtqk5gn': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // Miscellaneous
  {
    'vgfbg5jh': {
      'es': '',
      'en': '',
    },
    'lahfbdfz': {
      'es': '',
      'en': '',
    },
    'gfherbu0': {
      'es': '',
      'en': '',
    },
    'qecel6cx': {
      'es': '',
      'en': '',
    },
    'vdbdqdk0': {
      'es': '',
      'en': '',
    },
    'uke7t4rl': {
      'es': '',
      'en': '',
    },
    '0a0kj6h4': {
      'es': '',
      'en': '',
    },
    'm35vnamx': {
      'es': '',
      'en': '',
    },
    'wbofoawg': {
      'es': '',
      'en': '',
    },
    '8iiraoz3': {
      'es': '',
      'en': '',
    },
    'fh1vcnaj': {
      'es': '',
      'en': '',
    },
    'pr2ws0p9': {
      'es': '',
      'en': '',
    },
    'aw1nz8l7': {
      'es': '',
      'en': '',
    },
    'gl3fuc0i': {
      'es': '',
      'en': '',
    },
    'nvd8vmem': {
      'es': '',
      'en': '',
    },
    '3kkn80b9': {
      'es': '',
      'en': '',
    },
    'na3mclit': {
      'es': '',
      'en': '',
    },
    '76rbnlhm': {
      'es': '',
      'en': '',
    },
    '6xl3hupi': {
      'es': '',
      'en': '',
    },
    'cbomn7ee': {
      'es': '',
      'en': '',
    },
    'maooejpm': {
      'es': '',
      'en': '',
    },
    'p0ry9e7g': {
      'es': '',
      'en': '',
    },
    '2j9r8v1s': {
      'es': '',
      'en': '',
    },
    'wbaicyh9': {
      'es': '',
      'en': '',
    },
    '2102pr0j': {
      'es': '',
      'en': '',
    },
  },
].reduce((a, b) => a..addAll(b));
