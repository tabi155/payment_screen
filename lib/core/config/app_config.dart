enum DataSourceType { mock, remote }

class AppConfig {
  const AppConfig({
    required this.dataSourceType,
    required this.baseUrl,
    required this.orderId,
  });

  final DataSourceType dataSourceType;
  final String baseUrl;
  final String orderId;

  static const AppConfig defaultConfig = AppConfig(
    dataSourceType: DataSourceType.mock,
    baseUrl: 'https://api.example.com',
    orderId: '1001',
  );
}
