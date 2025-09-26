import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:codeissence_25/failure/failure.dart';
import 'package:codeissence_25/failure/verification_result.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:fpdart/fpdart.dart';
import 'package:http/http.dart' as http;

class UserService {
  final String FASTAPI_BACKEND_ENDPOINT =
      dotenv.env['FASTAPI_BACKEND_ENDPOINT'] ?? 'http://localhost:8000';

  Future<Either<AppFailure, VerificationResult>> verifyUser(
    String state,
    String licenseNo,
    String sdw,
    DateTime doi,
    DateTime validity,
  ) async {
    final token = await FirebaseAuth.instance.currentUser!.getIdToken();
    print(token);
    print("HIEEEEEEEEEEEEE");
    var url = Uri.https(FASTAPI_BACKEND_ENDPOINT, '/verify-dl');
    var response = await http.post(
      url,
      body: {
        'state': state,
        'licenseNo': licenseNo,
        'sdw': sdw,
        'doi': doi,
        'validity': validity,
      },
      headers: {HttpHeaders.authorizationHeader: 'Bearer $token'},
    );
    print(response);
    return Left(AppFailure("testing"));
  }
}
