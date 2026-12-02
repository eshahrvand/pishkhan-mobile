import 'package:equatable/equatable.dart';

class SessionAccount extends Equatable {
  const SessionAccount({
    required this.name,
    required this.mobile,
    required this.version,
  });
  final String name, mobile, version;
  @override
  bool get stringify => false;
  @override
  List<Object?> get props => [name, mobile, version];
}
