import 'package:flutter/material.dart';

void main() {
  runApp(const KosFinderApp());
}

class KosFinderApp extends StatelessWidget {
  const KosFinderApp({super.key});

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF287A5B);

    return MaterialApp(
      title: 'KosFinder Mini',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: green,
          surface: const Color(0xFFF7F8F5),
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F8F5),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const KosListPage(),
    );
  }
}

class Kos {
  const Kos({required this.name, required this.location, required this.price});

  final String name;
  final String location;
  final int price;
}

class KosListPage extends StatefulWidget {
  const KosListPage({super.key});

  @override
  State<KosListPage> createState() => _KosListPageState();
}

class _KosListPageState extends State<KosListPage> {
  static const _kosList = [
    Kos(
      name: 'Kos Melati',
      location: 'Jl. Cempaka, dekat Kampus A',
      price: 850000,
    ),
    Kos(
      name: 'Paviliun Asri',
      location: 'Jl. Kenanga, pusat kota',
      price: 1200000,
    ),
    Kos(
      name: 'Kos Harmoni',
      location: 'Jl. Dahlia, area kampus',
      price: 950000,
    ),
    Kos(
      name: 'Griya Mahasiswa',
      location: 'Jl. Mawar, dekat halte',
      price: 750000,
    ),
    Kos(
      name: 'Kos Mentari',
      location: 'Jl. Anggrek, lingkungan tenang',
      price: 1100000,
    ),
    Kos(
      name: 'Rumah Singgah',
      location: 'Jl. Flamboyan, dekat minimarket',
      price: 900000,
    ),
  ];

  final _searchController = TextEditingController();
  final Set<String> _favorites = {};
  String _searchQuery = '';

  List<Kos> get _filteredKos {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) return _kosList;
    return _kosList
        .where((kos) => kos.name.toLowerCase().contains(query))
        .toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _formatPrice(int price) {
    final digits = price.toString();
    final formatted = digits.replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => '.',
    );
    return 'Rp $formatted';
  }

  @override
  Widget build(BuildContext context) {
    final kosList = _filteredKos;

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 24, 22, 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE2F1E9),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.home_work_rounded,
                          color: Color(0xFF287A5B),
                          size: 25,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'KosFinder Mini',
                        style: TextStyle(
                          color: Color(0xFF20352B),
                          fontSize: 21,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  const Text(
                    'Temukan kos nyamanmu',
                    style: TextStyle(
                      color: Color(0xFF20352B),
                      fontSize: 25,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Pilihan dekat kampus, pas di kantong.',
                    style: TextStyle(color: Color(0xFF748078), fontSize: 14),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: _searchController,
                    onChanged: (value) => setState(() => _searchQuery = value),
                    textInputAction: TextInputAction.search,
                    decoration: InputDecoration(
                      hintText: 'Cari nama kos...',
                      hintStyle: const TextStyle(color: Color(0xFF929C95)),
                      prefixIcon: const Icon(
                        Icons.search_rounded,
                        color: Color(0xFF68766D),
                      ),
                      suffixIcon: _searchQuery.isEmpty
                          ? null
                          : IconButton(
                              tooltip: 'Hapus pencarian',
                              icon: const Icon(Icons.close_rounded),
                              onPressed: () {
                                _searchController.clear();
                                setState(() => _searchQuery = '');
                              },
                            ),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(vertical: 15),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: const BorderSide(color: Color(0xFFE8ECE8)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: const BorderSide(color: Color(0xFFE8ECE8)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: const BorderSide(
                          color: Color(0xFF287A5B),
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Rekomendasi kos',
                        style: TextStyle(
                          color: Color(0xFF26372E),
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        '${kosList.length} pilihan',
                        style: const TextStyle(
                          color: Color(0xFF7C8780),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: kosList.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(28),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.search_off_rounded,
                              size: 52,
                              color: Colors.green.shade200,
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              'Kos tidak ditemukan',
                              style: TextStyle(
                                color: Color(0xFF26372E),
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 5),
                            const Text(
                              'Coba kata kunci nama kos yang lain.',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Color(0xFF7C8780)),
                            ),
                          ],
                        ),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(22, 0, 22, 24),
                      itemCount: kosList.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final kos = kosList[index];
                        final isFavorite = _favorites.contains(kos.name);

                        return Card(
                          margin: EdgeInsets.zero,
                          elevation: 0,
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                            side: const BorderSide(color: Color(0xFFE9EDE9)),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(15),
                            child: Row(
                              children: [
                                Container(
                                  width: 58,
                                  height: 58,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFEAF3ED),
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: const Icon(
                                    Icons.bedroom_parent_rounded,
                                    color: Color(0xFF438363),
                                    size: 29,
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        kos.name,
                                        style: const TextStyle(
                                          color: Color(0xFF26372E),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.location_on_outlined,
                                            size: 16,
                                            color: Color(0xFF89938C),
                                          ),
                                          const SizedBox(width: 3),
                                          Expanded(
                                            child: Text(
                                              kos.location,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                color: Color(0xFF7C8780),
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      RichText(
                                        text: TextSpan(
                                          style: const TextStyle(
                                            color: Color(0xFF287A5B),
                                            fontSize: 15,
                                            fontWeight: FontWeight.w800,
                                          ),
                                          children: [
                                            TextSpan(
                                              text: _formatPrice(kos.price),
                                            ),
                                            const TextSpan(
                                              text: ' / bulan',
                                              style: TextStyle(
                                                color: Color(0xFF89938C),
                                                fontSize: 12,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  tooltip: isFavorite
                                      ? 'Hapus dari favorit'
                                      : 'Tambah ke favorit',
                                  onPressed: () {
                                    setState(() {
                                      if (isFavorite) {
                                        _favorites.remove(kos.name);
                                      } else {
                                        _favorites.add(kos.name);
                                      }
                                    });
                                  },
                                  icon: Icon(
                                    isFavorite
                                        ? Icons.favorite_rounded
                                        : Icons.favorite_border_rounded,
                                    color: isFavorite
                                        ? const Color(0xFFE56D70)
                                        : const Color(0xFFA1AAA4),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
