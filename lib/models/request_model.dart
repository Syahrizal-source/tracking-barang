class RequestModel {
  final String id;
  final String namaBarang;
  final int jumlah;
  final String supplier;
  final String status;
  final DateTime tanggal;

  RequestModel({
    required this.id,
    required this.namaBarang,
    required this.jumlah,
    required this.supplier,
    required this.status,
    required this.tanggal,
  });

  Map<String, dynamic> toMap() {
    return {
      'namaBarang': namaBarang,
      'jumlah': jumlah,
      'supplier': supplier,
      'status': status,
      'tanggal': tanggal.toIso8601String(),
    };
  }

  factory RequestModel.fromMap(String id, Map<String, dynamic> data) {
    return RequestModel(
      id: id,
      namaBarang: data['namaBarang'] ?? '',
      jumlah: data['jumlah'] ?? 0,
      supplier: data['supplier'] ?? '',
      status: data['status'] ?? 'diproses',
      tanggal: DateTime.parse(
        data['tanggal'] ?? DateTime.now().toIso8601String(),
      ),
    );
  }
}
