import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/request_model.dart';

class FirestoreService {
  final CollectionReference _requests = FirebaseFirestore.instance.collection(
    'requests',
  );

  Future<void> addRequest(RequestModel request) async {
    await _requests.add(request.toMap());
  }

  Stream<List<RequestModel>> getRequests() {
    return _requests.snapshots().map(
      (snapshot) => snapshot.docs
          .map(
            (doc) => RequestModel.fromMap(
              doc.id,
              doc.data() as Map<String, dynamic>,
            ),
          )
          .toList(),
    );
  }
}
