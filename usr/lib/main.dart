import 'package:flutter/material.dart';

void main() {
  runApp(const HistoryProjectApp());
}

class HistoryProjectApp extends StatelessWidget {
  const HistoryProjectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Class 12 History - Chapter 1',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF8B4513), // Saddle Brown / Terracotta
          brightness: Brightness.light,
        ),
        textTheme: const TextTheme(
          headlineMedium: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF5C4033)),
          titleLarge: TextStyle(fontWeight: FontWeight.bold),
          bodyLarge: TextStyle(fontSize: 16, height: 1.6),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HistoryFileScreen(),
      },
    );
  }
}

class HistoryFileScreen extends StatefulWidget {
  const HistoryFileScreen({super.key});

  @override
  State<HistoryFileScreen> createState() => _HistoryFileScreenState();
}

class _HistoryFileScreenState extends State<HistoryFileScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> _pages = [
    {
      "title": "Title Page",
      "content": "Class 12th History Project\n\nChapter 1:\nBricks, Beads and Bones\nThe Harappan Civilisation\n\nA comprehensive 20-page digital project file."
    },
    {
      "title": "1. Introduction",
      "content": "The Indus Valley Civilisation (IVC), also known as the Harappan Civilisation, is one of the oldest civilisations in the world. It flourished in the basins of the Indus River, one of the major rivers of Asia, and the Ghaggar-Hakra River, which once coursed through northwest India and eastern Pakistan."
    },
    {
      "title": "2. Geographical Extent",
      "content": "The civilisation extended from Jammu in the north to the Narmada estuary in the south, and from the Makran coast of Balochistan in the west to Meerut in the east. Important sites include Harappa, Mohenjodaro, Kalibangan, Lothal, Dholavira, and Rakhigarhi."
    },
    {
      "title": "3. Time Period",
      "content": "The Harappan Civilisation is generally dated between 2600 BCE and 1900 BCE. This phase is known as the Mature Harappan culture. It was preceded by the Early Harappan and followed by the Late Harappan cultures."
    },
    {
      "title": "4. Discovery",
      "content": "The discovery of the Harappan Civilisation in the 1920s pushed back the history of India by at least 2000 years. Alexander Cunningham, the first Director-General of the ASI, initially missed its significance, but later excavations by Daya Ram Sahni (Harappa) and Rakhal Das Banerji (Mohenjodaro) revealed its true age and scale. John Marshall announced the discovery to the world in 1924."
    },
    {
      "title": "5. Town Planning",
      "content": "Harappan cities were renowned for their remarkable town planning. The settlements were typically divided into two sections:\n1. The Citadel: Built on a higher mud-brick platform, smaller in size, housing important public buildings.\n2. The Lower Town: Larger, located at a lower elevation, where the common people lived. Both were often walled."
    },
    {
      "title": "6. The Drainage System",
      "content": "One of the most striking features of Harappan cities was the carefully planned drainage system. Streets and lanes were laid out in a 'grid' pattern, intersecting at right angles. Every house was connected to the street drains, which were covered with loose bricks or stone slabs for easy cleaning."
    },
    {
      "title": "7. Domestic Architecture",
      "content": "Houses in the Lower Town were centered around a courtyard, with rooms on all sides. To maintain privacy, there were no windows on the walls along the ground level, and the main entrance did not provide a direct view of the interior. Many houses had their own wells and bathrooms."
    },
    {
      "title": "8. The Great Bath",
      "content": "Found in the Citadel at Mohenjodaro, the Great Bath is a large rectangular tank in a courtyard surrounded by a corridor. It was made watertight using a layer of natural tar (bitumen). It is believed to have been used for special ritual baths."
    },
    {
      "title": "9. Subsistence Strategies",
      "content": "The Harappans consumed a wide range of plant and animal products. They grew wheat, barley, lentils, chickpeas, and sesame. Millets were found in Gujarat. Rice finds are relatively rare. They relied heavily on agriculture for their subsistence."
    },
    {
      "title": "10. Agricultural Technologies",
      "content": "Representations on seals and terracotta models indicate the use of the bull for ploughing. Terracotta models of the plough have been found at sites in Cholistan and at Banawali. Traces of canals have been found at Shortughai in Afghanistan, and water reservoirs at Dholavira may have been used for irrigation."
    },
    {
      "title": "11. Animal Domestication",
      "content": "Bones of cattle, sheep, goat, buffalo, and pig have been found, indicating these animals were domesticated. Bones of wild species like boar, deer, and gharial are also present, suggesting they hunted or obtained meat from other hunting communities."
    },
    {
      "title": "12. Craft Production",
      "content": "Chanhudaro was a tiny settlement almost exclusively devoted to craft production, including bead-making, shell-cutting, metal-working, seal-making, and weight-making. Materials used included carnelian, jasper, crystal, quartz, steatite, copper, bronze, and gold."
    },
    {
      "title": "13. Trade and Commerce",
      "content": "Harappans established widespread trade networks. Copper was likely brought from Oman and Rajasthan (Khetri region). Gold was procured from South India. Lapis lazuli came from Shortughai in Afghanistan. Carnelian from Gujarat, and steatite from Rajasthan and Gujarat."
    },
    {
      "title": "14. Seals and Sealings",
      "content": "Seals and sealings were used to facilitate long-distance communication. A bag of goods tied with a rope would have clay pressed on the knot and stamped with a seal. An intact sealing meant the goods had not been tampered with. Seals also carried the identity of the sender."
    },
    {
      "title": "15. The Enigmatic Script",
      "content": "The Harappan script remains undeciphered to this day. It has too many signs (between 375 and 400) and is not alphabetical. It was written from right to left. Inscriptions are usually short, the longest containing about 26 signs."
    },
    {
      "title": "16. Weights and Measures",
      "content": "Exchanges were regulated by a precise system of weights, usually made of a stone called chert. The lower denominations were binary (1, 2, 4, 8, 16, 32, etc. up to 12,800), while the higher denominations followed the decimal system. Metal scale-pans have also been found."
    },
    {
      "title": "17. Social Differences",
      "content": "Archaeologists study burials to identify social differences. In Harappan burials, the dead were generally laid in pits. Some graves contained pottery and ornaments, perhaps indicating a belief that these could be used in the afterlife. However, overall, Harappans did not believe in burying precious things with the dead."
    },
    {
      "title": "18. Religious Beliefs",
      "content": "Attempts to reconstruct Harappan religion are based on material culture. Terracotta figurines of women, heavily jewelled (Mother Goddess), have been found. A seated male figure, sometimes depicted with animals, is often called 'proto-Shiva' or Pashupati. Conical stone objects have been classified as lingas."
    },
    {
      "title": "19. The End of the Civilisation",
      "content": "By 1800 BCE, most Mature Harappan sites in regions like Cholistan were abandoned. The collapse was likely caused by a combination of factors: climate change, deforestation, excessive floods, the shifting or drying up of rivers (like the Sarasvati), and perhaps overuse of the landscape."
    },
    {
      "title": "20. Legacy & Conclusion",
      "content": "Though the urban phase declined, rural aspects of the Harappan culture survived and blended with incoming cultures. The Harappan legacy lives on in its remarkable town planning, standardisation of weights and bricks, and agricultural practices, making it a proud chapter in India's ancient history."
    }
  ];

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bricks, Beads and Bones'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemCount: _pages.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    child: Padding(
                      padding: const EdgeInsets.all(32.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _pages[index]['title']!,
                            style: Theme.of(context).textTheme.headlineMedium,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 32),
                          Text(
                            _pages[index]['content']!,
                            style: Theme.of(context).textTheme.bodyLarge,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton.icon(
                  onPressed: _currentPage > 0 ? _previousPage : null,
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Previous'),
                ),
                Text(
                  'Page ${_currentPage + 1} of ${_pages.length}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                ElevatedButton.icon(
                  onPressed: _currentPage < _pages.length - 1 ? _nextPage : null,
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('Next'),
                  iconAlignment: IconAlignment.end,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
