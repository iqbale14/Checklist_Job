import 'package:flutter/material.dart';

void main() {
  runApp(const AplikasiCeklisApp());
}

class AplikasiCeklisApp extends StatelessWidget {
  const AplikasiCeklisApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ceklis Pekerjaan',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HalamanUtama(),
    );
  }
}

// Model data untuk setiap item pekerjaan
class Tugas {
  String judul;
  bool selesai;

  Tugas({required this.judul, this.selesai = false});
}

class HalamanUtama extends StatefulWidget {
  const HalamanUtama({super.key});

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {
  // Daftar pekerjaan awal
  final List<Tugas> _daftarTugas = [
    Tugas(judul: 'Setup Flutter dan VS Code', selesai: true),
    Tugas(judul: 'Membuat aplikasi ceklis pertama'),
  ];

  final TextEditingController _controller = TextEditingController();

  // Fungsi menambah pekerjaan baru
  void _tambahTugas() {
    final teks = _controller.text.trim();
    if (teks.isNotEmpty) {
      setState(() {
        _daftarTugas.add(Tugas(judul: teks));
        _controller.clear();
      });
    }
  }

  // Fungsi mencentang atau membatalkan centang pekerjaan
  void _ubahStatus(int index) {
    setState(() {
      _daftarTugas[index].selesai = !_daftarTugas[index].selesai;
    });
  }

  // Fungsi menghapus pekerjaan
  void _hapusTugas(int index) {
    setState(() {
      _daftarTugas.removeAt(index);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Pekerjaan'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          // Bagian input tugas baru
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Tulis pekerjaan baru...',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _tambahTugas(),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton.icon(
                  onPressed: _tambahTugas,
                  icon: const Icon(Icons.add),
                  label: const Text('Tambah'),
                ),
              ],
            ),
          ),

          // Bagian daftar tugas
          Expanded(
            child: _daftarTugas.isEmpty
                ? const Center(
                    child: Text(
                      'Belum ada pekerjaan.\nTambahkan tugas di kolom atas!',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey, fontSize: 16),
                    ),
                  )
                : ListView.builder(
                    itemCount: _daftarTugas.length,
                    itemBuilder: (context, index) {
                      final tugas = _daftarTugas[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 4,
                        ),
                        child: ListTile(
                          leading: Checkbox(
                            value: tugas.selesai,
                            onChanged: (_) => _ubahStatus(index),
                          ),
                          title: Text(
                            tugas.judul,
                            style: TextStyle(
                              decoration: tugas.selesai
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                              color: tugas.selesai ? Colors.grey : null,
                            ),
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete_outline, color: Colors.red),
                            onPressed: () => _hapusTugas(index),
                          ),
                          onTap: () => _ubahStatus(index),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}