import 'package:flutter/material.dart';

void main() => runApp(const CollocationsApp());

class CollocationsApp extends StatelessWidget {
  const CollocationsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Collocations — Uzbek",
      themeMode: ThemeMode.system,
      theme: ThemeData.light().copyWith(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      darkTheme: ThemeData.dark().copyWith(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo, brightness: Brightness.dark),
      ),
      home: const CollocationsPage(),
    );
  }
}

class CollocationsPage extends StatefulWidget {
  const CollocationsPage({super.key});

  @override
  State<CollocationsPage> createState() => _CollocationsPageState();
}

class _CollocationsPageState extends State<CollocationsPage>
    with SingleTickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();

  final List<List<String>> _items = [
    ["go to work by bike", "ishga velosiped bilan borish"],
    ["go to work by train", "ishga poyezd bilan borish"],
    ["go to work by car", "ishga mashina bilan borish"],
    ["go to work by tube", "ishga metro bilan borish"],
    ["traffic jam", "tirbandlik"],
    ["traffic congestion", "yo'l tiqilishi"],
    ["get stuck in traffic", "tirbandlikda qolib ketmoq"],
    ["air pollution", "havo ifloslanishi"],
    ["noise pollution", "shovqin ifloslanishi"],
    ["vehicle pollution", "transport ifloslanishi"],
    ["factory pollution", "zavod ifloslanishi"],
    ["suffer from stress", "stressdan aziyat chekmoq"],
    ["stress-related illness", "stress bilan bog'liq kasallik"],
    ["make rubbish", "chiqindi ishlab chiqarmoq"],
    ["recycle rubbish", "chiqindini qayta ishlash"],
    ["reduce the amount of rubbish", "chiqindi miqdorini kamaytirmoq"],
    ["household rubbish", "maishiy chiqindilar"],
    ["lively area", "jonli hudud"],
    ["posh area", "hashamatli hudud"],
    ["dodgy area", "xavfli hudud"],
    ["residential area", "turar joy hududi"],
  ];

  final Set<int> _expanded = {};
  String _filter = "";

  List<int> get _filteredIndexes {
    final q = _filter.trim().toLowerCase();
    if (q.isEmpty) return List<int>.generate(_items.length, (i) => i);
    return List.generate(_items.length, (i) => i)
        .where((i) => _items[i][0].toLowerCase().contains(q) || _items[i][1].toLowerCase().contains(q))
        .toList();
  }

  void _toggleExpanded(int idx) {
    setState(() {
      if (_expanded.contains(idx)) {
        _expanded.remove(idx);
      } else {
        _expanded.add(idx);
      }
    });
  }

  void _showAll() {
    setState(() {
      _expanded.addAll(_filteredIndexes);
    });
  }

  void _hideAll() {
    setState(() {
      _expanded.removeAll(_filteredIndexes);
    });
  }

  Widget _buildCard(int idx) {
    final eng = _items[idx][0];
    final uz = _items[idx][1];
    final isOpen = _expanded.contains(idx);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          gradient: LinearGradient(
            colors: isOpen
                ? [Colors.blueAccent.withOpacity(0.8), Colors.purpleAccent.withOpacity(0.7)]
                : [Colors.grey.withOpacity(0.1), Colors.grey.withOpacity(0.05)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
      BoxShadow(
      color: isOpen ? Colors.blueAccent.withOpacity(0.3) : Colors.black12,
      blurRadius: 10,
      offset: const Offset(0, 4),
      ),
          ],
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => _toggleExpanded(idx),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                eng,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: isOpen ? Colors.white : null,
                ),
              ),
              const SizedBox(height: 8),
              AnimatedCrossFade(
                firstChild: const SizedBox.shrink(),
                secondChild: Text(
                  uz,
                  style: TextStyle(
                    fontSize: 15,
                    color: isOpen ? Colors.white.withOpacity(0.9) : Colors.grey[600],
                  ),
                ),
                crossFadeState: isOpen ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                duration: const Duration(milliseconds: 200),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredIndexes;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        elevation: 4,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: isDark
                  ? [Colors.indigo[900]!, Colors.blueGrey[700]!]
                  : [Colors.blueAccent, Colors.purpleAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: const Text("Collocations and Uzbek translations"),
      ),
      body: Column(
          children: [
      Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Row(
        children: [
      Expanded(
      child: TextField(
      controller: _searchController,
        decoration: InputDecoration(
          hintText: "Search English or Uzbek...",
          filled: true,
          fillColor: isDark ? Colors.grey[850] : Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade400),
          ),
          isDense: true,
          suffixIcon: _filter.isNotEmpty
              ? IconButton(
            icon: const Icon(Icons.clear),
            onPressed: () {
              _searchController.clear();
              setState(() => _filter = "");
            },
          )
              : const Icon(Icons.search),
        ),
        onChanged: (v) => setState(() => _filter = v),
      ),
    ),
    const SizedBox(width: 8),
    ElevatedButton(
    style: ElevatedButton.styleFrom(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ),
    onPressed: _showAll,
    child: const Text("Ko‘rsat"),
    ),
    const SizedBox(width: 6),
    OutlinedButton(
    style: OutlinedButton.styleFrom(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ),
      onPressed: _hideAll,
      child: const Text("Yashir"),
    ),
        ],
      ),
      ),
            Expanded(
              child: filtered.isEmpty
                  ? const Center(child: Text("Hech narsa topilmadi"))
                  : ListView.builder(
                itemCount: filtered.length,
                itemBuilder: (context, i) => _buildCard(filtered[i]),
              ),
            ),
            const SizedBox(height: 8),
          ],
      ),
    );
  }
}