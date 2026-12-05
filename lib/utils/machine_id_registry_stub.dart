/// Web stub for [readWindowsMachineGuid]: there is no registry on web, so
/// there is never a MachineGuid to read. Returns null, which makes
/// [machineIdHash] return null. Both callers already handle that with a
/// random value persisted in shared preferences (the installation id in
/// `company_registry_service.dart`, the activation code in
/// `activation_code.dart`), so a web install still gets a stable
/// per-browser identity without any storage code here.
Future<String?> readWindowsMachineGuid() async => null;
