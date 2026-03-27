import 'package:flutter/material.dart';

class RichCard {
  final int cardType;
  final String id_hero;
  final String titular;
  final String? titulo;
  final String? subtitulo;
  final String? nombreApp;
  final String? descripcionApp;
  final String? iconoApp;
  final String? imagenPrevia;
  final String? videoPrevio;

  // Definitions
  final TextStyle titular_style =
      const TextStyle(color: Color.fromRGBO(160, 160, 160, 1.0), fontSize: 16.0);
  final TextStyle titulo_style_light = const TextStyle(
      color: Colors.white, fontSize: 30.0, fontWeight: FontWeight.bold);
  final TextStyle titulo_style_dark = const TextStyle(
      color: Colors.black, fontSize: 25.0, fontWeight: FontWeight.bold);
  final TextStyle subtitulo_style_light = const TextStyle(
      color: Colors.white, fontSize: 14.0, fontWeight: FontWeight.normal);
  final TextStyle subtitulo_style_grey = const TextStyle(
      color: Color.fromRGBO(160, 160, 160, 1.0),
      fontSize: 14.0,
      fontWeight: FontWeight.normal);

  RichCard({
    required this.id_hero,
    required this.cardType,
    required this.titular,
    this.titulo,
    this.subtitulo,
    this.nombreApp,
    this.descripcionApp,
    this.iconoApp,
    this.imagenPrevia,
    this.videoPrevio,
  });
}
