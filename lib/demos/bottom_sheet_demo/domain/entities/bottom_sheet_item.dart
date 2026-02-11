import 'package:equatable/equatable.dart';

/// Value object for a single item shown in the bottom sheet list.
class BottomSheetItem extends Equatable {
  final String title;
  final String subtitle;

  const BottomSheetItem({required this.title, required this.subtitle});

  @override
  List<Object?> get props => [title, subtitle];
}
