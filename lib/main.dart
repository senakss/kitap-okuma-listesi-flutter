import 'package:flutter/material.dart';

void main() => runApp(const OkumaApp());

class OkumaApp extends StatelessWidget {
  const OkumaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.brown, useMaterial3: true),
      home: const KitapListesiSayfasi(),
    );
  }
}

class Kitap {
  final String ad;
  final String yazar;
  bool okundu;

  Kitap({required this.ad, required this.yazar, this.okundu = false});
}

class KitapListesiSayfasi extends StatefulWidget {
  const KitapListesiSayfasi({super.key});

  @override
  State<KitapListesiSayfasi> createState() => _KitapListesiSayfasiState();
}

class _KitapListesiSayfasiState extends State<KitapListesiSayfasi> {
  final List<Kitap> _kitaplar = [];
  final _adCtrl = TextEditingController();
  final _yazarCtrl = TextEditingController();

  void _kitapEkle() {
    final ad = _adCtrl.text.trim();
    final yazar = _yazarCtrl.text.trim();
    if (ad.isEmpty || yazar.isEmpty) return;

    setState(() {
      _kitaplar.add(Kitap(ad: ad, yazar: yazar));
    });
    _adCtrl.clear();
    _yazarCtrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kitap Okuma Listem')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: _adCtrl, decoration: const InputDecoration(labelText: 'Kitap Adı')),
            TextField(controller: _yazarCtrl, decoration: const InputDecoration(labelText: 'Yazar')),
            const SizedBox(height: 10),
            ElevatedButton(onPressed: _kitapEkle, child: const Text('Listeye Ekle')),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: _kitaplar.length,
                itemBuilder: (ctx, i) {
                  final kitap = _kitaplar[i];
                  return CheckboxListTile(
                    title: Text(kitap.ad),
                    subtitle: Text(kitap.yazar),
                    value: kitap.okundu,
                    onChanged: (val) => setState(() => kitap.okundu = val ?? false),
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
