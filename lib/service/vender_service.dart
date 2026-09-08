// import 'package:get/get.dart';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:swagatham/service_config.dart';

class VenderService {
  Future<VenderService> init() async {
    return this;
  }

  login(dto) async {
    Response res = await http!.post('campus.api.api.campus_login', data: dto);

    return fromJson(res.data);
  }



   markAttendance(dto) async {
    Response res = await http!.post(
      'insert_event_attendance',
      data: dto,
    );

      return res.data;
  }
   
}
