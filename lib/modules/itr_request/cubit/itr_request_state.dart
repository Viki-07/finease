import 'package:equatable/equatable.dart';

class ItrRequestState extends Equatable {
  final String userType; // 'salaried' | 'freelancer' | 'business'
  final bool loading;
  final Map<String, List<String>> sections; // section -> items

  const ItrRequestState({
    required this.userType,
    required this.loading,
    required this.sections,
  });

  factory ItrRequestState.initial() => const ItrRequestState(
        userType: 'salaried',
        loading: false,
        sections: {},
      );

  ItrRequestState copyWith({
    String? userType,
    bool? loading,
    Map<String, List<String>>? sections,
  }) {
    return ItrRequestState(
      userType: userType ?? this.userType,
      loading: loading ?? this.loading,
      sections: sections ?? this.sections,
    );
  }

  @override
  List<Object?> get props => [userType, loading, sections];
}
