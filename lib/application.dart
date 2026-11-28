import 'package:flutter/material.dart';
import 'package:flutter_application_1/model_application.dart';

void main() {
  runApp(const DataCRUD());
}

// halaman utama
class DataCRUD extends StatelessWidget {
  const DataCRUD({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Inventaris Barang (Elektronik)',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.cyanAccent),
        useMaterial3: true,
      ),
      home: DataElektronik(),
    );
  }
}

// halaman data siswa
class DataElektronik extends StatefulWidget {
  const DataElektronik({super.key});

  @override
  State<DataElektronik> createState() => _DataElektronikState();
}

class _DataElektronikState extends State<DataElektronik> {
  final _formKey = GlobalKey<FormState>();

  // menyimpan data siswa sementara
  final List<Application> daftarSiswa = [];

  //controller
  final TextEditingController ctrlNamabarang = TextEditingController();
  final TextEditingController ctrlKodebarang = TextEditingController();
  final TextEditingController ctrlKategori = TextEditingController();
  final TextEditingController ctrlJumlah = TextEditingController();
  final TextEditingController ctrlKondisi = TextEditingController();
  @override
  void dispose() {
    // 3. dispose controller
    ctrlNamabarang.dispose();
    ctrlKodebarang.dispose();
    ctrlKategori.dispose();
    ctrlJumlah.dispose();
    ctrlKategori.dispose();
    super.dispose();
  }

  // membersihkan form
  void resetForm() {
    ctrlNamabarang.clear();
    ctrlKodebarang.clear();
    ctrlKategori.clear();
    ctrlJumlah.clear();
    ctrlKondisi.clear();
  }

  // create and update
  void tampilForm(int? index) {
    resetForm();

    // jika index ada, berarti update
    if (index != null) {
      final siswa = daftarSiswa[index];
      ctrlNamabarang.text = siswa.namabarang;
      ctrlKodebarang.text = siswa.kodebarang.toString();
      ctrlKategori.text = siswa.kategori;
      ctrlJumlah.text = siswa.jumlah.toString();
      ctrlKondisi.text = siswa.kondisi;
    }

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(
            index == null ? 'Tambah Data Barang' : 'Edit Data Barang',
          ),
          content: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: ctrlNamabarang,
                    decoration: InputDecoration(
                      labelText: 'Nama Barang',
                      prefixIcon: Icon(Icons.inventory_2),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Nama Barang did not empty';
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: ctrlKodebarang,
                    decoration: InputDecoration(
                      labelText: 'Kode Barang',
                      prefixIcon: Icon(Icons.qr_code),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Kode Barang did not empty';
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: ctrlKategori,
                    decoration: InputDecoration(
                      labelText: 'Kategori',
                      prefixIcon: Icon(Icons.category),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Kategori did not empty';
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: ctrlJumlah,
                    decoration: InputDecoration(
                      labelText: 'Jumlah',
                      prefixIcon: Icon(Icons.numbers),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Jumlah did not empty';
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: ctrlKondisi,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: 'Kondisi',
                      prefixIcon: Icon(Icons.check_circle_outline),
                      border: OutlineInputBorder(),
                      alignLabelWithHint: true,
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Kondisi did not empty';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                // Validasi Form
                if (!_formKey.currentState!.validate()) {
                  return;
                }

                setState(() {
                  final siswaBaru = Application(
                    namabarang: ctrlNamabarang.text.trim(),
                    kodebarang: ctrlKodebarang.text.trim(),
                    kategori: ctrlKategori.text.trim(),
                    jumlah: ctrlJumlah.text.trim(),
                    kondisi: ctrlKondisi.text.trim(),
                  );

                  if (index == null) {
                    // tambah data (create)
                    daftarSiswa.add(siswaBaru);
                  } else {
                    // ubah data (update)
                    daftarSiswa[index] = siswaBaru;
                  }
                });

                Navigator.pop(dialogContext);
              },
              child: Text('Save'),
            ),
          ],
        );
      },
    );
  }

  //delete data
  void hapusData(int index) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text('Hapus Data'),
          content: Text('Apakah Anda yakin ingin menghapus data ini?'),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: Text('Batal'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                setState(() {
                  daftarSiswa.removeAt(index);
                });
                Navigator.pop(dialogContext);
              },
              child: Text('Hapus'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Data Barang')),
      body: daftarSiswa.isEmpty
          ? Center(child: Text('Tidak ada data barang'))
          : ListView.builder(
              padding: EdgeInsets.all(8),
              itemCount: daftarSiswa.length,
              itemBuilder: ((context, index) {
                final siswa = daftarSiswa[index];
                return Card(
                  margin: EdgeInsets.only(bottom: 12),
                  elevation: 3,
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(child: Icon(Icons.inventory_2)),
                            SizedBox(width: 12),
                            Expanded(child: Text(siswa.namabarang)),
                            IconButton(
                              tooltip: 'Edit',
                              onPressed: () {
                                tampilForm(index);
                              },
                              icon: Icon(Icons.edit, color: Colors.orange),
                            ),
                            IconButton(
                              tooltip: 'Hapus',
                              onPressed: () {
                                hapusData(index);
                              },
                              icon: Icon(Icons.delete, color: Colors.red),
                            ),
                          ],
                        ),
                        Divider(),
                        _itemDetail('Kode Barang', siswa.kodebarang.toString()),
                        _itemDetail('Kategori', siswa.kategori),
                        _itemDetail('Jumlah', siswa.jumlah.toString()),
                        _itemDetail('Kondisi', siswa.kondisi),
                      ],
                    ),
                  ),
                );
              }),
            ),

      //Tombol tambah data
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => tampilForm(null),
        label: Text('Tambah Data'),
        icon: Icon(Icons.add),
      ),
    );
  }
}

//Widget untuk menampilkan data siswa
Widget _itemDetail(String label, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4.0),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: 100, child: Text('$label:')),
        Expanded(child: Text(value)),
      ],
    ),
  );
}
