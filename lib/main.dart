import 'main/flavor.dart';
import 'main/main_common.dart';

void main() {
  const flavorName = String.fromEnvironment('FLAVOR', defaultValue: 'dev');
  mainCommon(Flavor.fromString(flavorName));
}
