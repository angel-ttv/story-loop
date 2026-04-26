// lib/data/codice_database.dart

class CodexDatabase {
  // Base de datos simulada del Lore de Sense Vora
  static final Map<String, Map<String, String>> terms = {
    'aurelio': {
      'name': 'Aurelio',
      'desc':
          'Protagonista de "La Ciudad de Niebla". Un bibliotecario que busca libros prohibidos.',
      'type': 'Personaje',
      'image': 'https://i.pravatar.cc/150?img=68',
    },
    'vora': {
      'name': 'Vora',
      'desc':
          'La ciudad donde siempre es de noche. Sus muros están hechos de tinta solidificada.',
      'type': 'Lugar',
      'image': 'https://picsum.photos/seed/vora/200',
    },
    'cripta': {
      'name': 'La Cripta',
      'desc': 'Canal de voz donde se narran historias de terror a medianoche.',
      'type': 'Ubicación',
      'image': 'https://picsum.photos/seed/crypt/200',
    },
    'eris': {
      'name': 'Eris',
      'desc':
          'La musa perdida. Se dice que quien la encuentra, escribe la obra perfecta y muere.',
      'type': 'Deidad',
      'image': 'https://i.pravatar.cc/150?img=9',
    },
  };

  // Función de escaneo
  static List<Map<String, String>> scanText(String content) {
    List<Map<String, String>> found = [];
    String lowerContent = content.toLowerCase();

    terms.forEach((key, value) {
      if (lowerContent.contains(key)) {
        found.add(value);
      }
    });

    return found;
  }
}
