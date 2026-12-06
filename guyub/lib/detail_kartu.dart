import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'main.dart';
import 'nama_saya.dart';
import 'papan_model.dart';

const urutanStatus = ['To Do', 'In Progress', 'Review', 'Done'];

// Layar HP: isi detail dalam satu halaman.
class DetailKartu extends StatelessWidget {
  const DetailKartu({super.key, required this.item});

  final ItemBacklog item;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(item.judul)),
      body: IsiDetail(item: item),
    );
  }
}

// Isi detail, dipakai di DetailKartu (HP) dan di panel kanan (layar lebar).
class IsiDetail extends StatelessWidget {
  const IsiDetail({super.key, required this.item, this.diPanel = false});

  final ItemBacklog item;

  // Di panel tidak ada halaman yang bisa ditutup, jadi Navigator.pop tidak dipanggil.
  final bool diPanel;

  // Kirim ke server lewat model. Bila gagal, tampilkan pesannya dan kembalikan false.
  Future<bool> simpan(BuildContext context, String status) async {
    final pesan = await context.read<PapanModel>().ubahStatus(
      item.kode,
      status,
    );
    if (pesan != null && context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(pesan)));
    }
    return pesan == null;
  }

  // Pegang kartu atas nama pemakai. Nama dibaca dari perangkat.
  Future<void> sayaKerjakan(BuildContext context) async {
    final nama = await bacaNama();
    if (!context.mounted) return;
    if (nama == null || nama.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Isi nama Anda dulu lewat tombol orang di papan'),
        ),
      );
      return;
    }

    final pesan = await context.read<PapanModel>().pegangKartu(item.kode, nama);
    if (!context.mounted) return;
    if (pesan != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(pesan)));
      return;
    }
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('${item.judul} dipegang $nama')));
    if (!diPanel) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    context.watch<PapanModel>();
    final posisi = urutanStatus.indexOf(item.status);
    final berikutnya = posisi >= 0 && posisi < urutanStatus.length - 1
        ? urutanStatus[posisi + 1]
        : null;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          if (diPanel)
            Text(item.judul, style: Theme.of(context).textTheme.titleLarge),
          Text('Kode: ${item.kode}'),
          Text('Poin: ${item.poin}'),
          Text('Penanggung jawab: ${item.penanggungJawab ?? 'belum ada'}'),
          Text('Status: ${item.status}'),
          if (berikutnya != null)
            FilledButton(
              onPressed: () => simpan(context, berikutnya),
              child: Text('Pindah ke $berikutnya'),
            ),
          OutlinedButton(
            onPressed: () async {
              if (!await simpan(context, 'Done') || !context.mounted) return;
              if (diPanel) {
                context.read<PapanModel>().pilih(null);
              } else {
                Navigator.pop(context, true);
              }
            },
            child: const Text('Selesai'),
          ),
          OutlinedButton(
            onPressed: () => sayaKerjakan(context),
            child: const Text('Saya kerjakan'),
          ),
        ],
      ),
    );
  }
}