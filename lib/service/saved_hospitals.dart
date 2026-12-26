import 'package:flutter/foundation.dart';
import 'package:mytownmysymptom/config.dart';
import 'package:mytownmysymptom/util/phone.dart';
import 'package:mytownmysymptom/view/preview.dart';

/// 기기에 저장된 병원 목록을 병원 찾기 화면의 형식으로 바꾼다. 실패하면 빈 목록.
Future<List<Hospital>> loadSavedHospitals() async {
  try {
    return [
      for (final h in await hospitalHandler.queryAll())
        Hospital(
          id: h.id,
          name: h.name,
          phone: formatPhone(h.phone) ?? '번호 정보 없음',
          type: h.type,
          city: h.city,
          district: h.district,
          address: h.address,
          lat: h.lat,
          lng: h.lng,
        ),
    ];
  } catch (error) {
    debugPrint('병원 목록 조회 실패: $error');
    return [];
  }
}
