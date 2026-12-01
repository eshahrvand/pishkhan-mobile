import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/invoice_dto.dart';

part 'invoice_remote_data_source.g.dart';

@RestApi()
abstract class InvoiceRemoteDataSource {
  factory InvoiceRemoteDataSource(Dio dio, {String? baseUrl}) =
      _InvoiceRemoteDataSource;

  @POST('/v2/request/invoice')
  Future<InvoiceResponseDto> submitInvoice(
    @Body() InvoiceRequestDto request,
    @Header('token') String token,
  );
}
