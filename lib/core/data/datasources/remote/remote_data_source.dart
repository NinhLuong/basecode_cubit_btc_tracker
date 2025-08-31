import 'package:meta/meta.dart';
import 'package:sample_btc_tracker/core/data/datasources/remote/api/http_client/http_client.dart';

abstract class RemoteDataSource {
  const RemoteDataSource(this.httpClient);

  @protected
  final HttpClient httpClient;
}
