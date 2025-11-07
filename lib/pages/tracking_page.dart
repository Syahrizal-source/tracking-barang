import 'package:flutter/material.dart';
import '../models/request_model.dart';
import '../services/firestore_service.dart';

class TrackingPage extends StatefulWidget {
  const TrackingPage({super.key});

  @override
  State<TrackingPage> createState() => _TrackingPageState();
}

class _TrackingPageState extends State<TrackingPage> {
  final _service = FirestoreService();
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _jumlahController = TextEditingController();
  final _supplierController = TextEditingController();
  String _status = 'diproses';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tracking Permintaan Barang")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Form(
              key: _formKey,
              child: Wrap(
                runSpacing: 10,
                spacing: 10,
                children: [
                  SizedBox(
                    width: 200,
                    child: TextFormField(
                      controller: _namaController,
                      decoration: const InputDecoration(
                        labelText: 'Nama Barang',
                      ),
                      validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
                    ),
                  ),
                  SizedBox(
                    width: 120,
                    child: TextFormField(
                      controller: _jumlahController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Jumlah'),
                      validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
                    ),
                  ),
                  SizedBox(
                    width: 200,
                    child: TextFormField(
                      controller: _supplierController,
                      decoration: const InputDecoration(labelText: 'Supplier'),
                      validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
                    ),
                  ),
                  DropdownButton<String>(
                    value: _status,
                    items: const [
                      DropdownMenuItem(
                        value: 'diproses',
                        child: Text('Diproses'),
                      ),
                      DropdownMenuItem(
                        value: 'dikirim',
                        child: Text('Dikirim'),
                      ),
                      DropdownMenuItem(
                        value: 'diterima',
                        child: Text('Diterima'),
                      ),
                    ],
                    onChanged: (val) => setState(() => _status = val!),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        final request = RequestModel(
                          id: '',
                          namaBarang: _namaController.text,
                          jumlah: int.parse(_jumlahController.text),
                          supplier: _supplierController.text,
                          status: _status,
                          tanggal: DateTime.now(),
                        );
                        _service.addRequest(request);
                        _formKey.currentState!.reset();
                      }
                    },
                    child: const Text('Tambah Permintaan'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: StreamBuilder<List<RequestModel>>(
                stream: _service.getRequests(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData)
                    return const Center(child: CircularProgressIndicator());
                  final data = snapshot.data!;
                  return DataTable(
                    columns: const [
                      DataColumn(label: Text('Nama Barang')),
                      DataColumn(label: Text('Jumlah')),
                      DataColumn(label: Text('Supplier')),
                      DataColumn(label: Text('Status')),
                      DataColumn(label: Text('Tanggal')),
                    ],
                    rows: data.map((req) {
                      return DataRow(
                        cells: [
                          DataCell(Text(req.namaBarang)),
                          DataCell(Text(req.jumlah.toString())),
                          DataCell(Text(req.supplier)),
                          DataCell(Text(req.status)),
                          DataCell(
                            Text(req.tanggal.toString().substring(0, 10)),
                          ),
                        ],
                      );
                    }).toList(),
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
