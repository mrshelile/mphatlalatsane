// Unnamed Dart widget constructors must use their class names.
// ignore_for_file: unnecessary_type_name_in_constructor

import 'package:flutter/material.dart';
import 'package:mphatlalatsane/l10n/l10n.dart';

class OnlineGameScreen extends StatelessWidget {
  const OnlineGameScreen({required this.gameId, super.key});

  final String gameId;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.onlineLobbyTitle)),
    body: Center(child: Text(gameId)),
  );
}
