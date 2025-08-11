import 'package:flutter_riverpod/flutter_riverpod.dart';

// Un provider simple qui gère un entier
final counterProvider = StateProvider<int>((ref) => 0);