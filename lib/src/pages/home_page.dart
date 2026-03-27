import 'package:app_store_flutter/src/Widgets/AvatarCircle_Widget.dart';
import 'package:app_store_flutter/src/Widgets/RichBigCard_Widget.dart';
import 'package:app_store_flutter/src/models/richCard_model.dart';
import 'package:app_store_flutter/src/pages/search_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      tabBar: CupertinoTabBar(
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt),
            label: 'Hoy',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.gamepad),
            label: 'Juegos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.apps),
            label: 'Apps',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.gamecontroller_fill),
            label: 'Arcade',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.search),
            label: 'Buscar',
          ),
        ],
      ),
      tabBuilder: (context, index) {
        if (index == 1) {
          return SearchPage();
        } else {
          return CupertinoPageScaffold(
            child: SafeArea(
              child: Scrollbar(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      _crearHeader(),
                      Column(
                        children: _listadoCards(),
                      )
                    ],
                  ),
                ),
              ),
            ),
          );
        }
      },
    );
  }

  String _getFechaFormateada() {
    final now = DateTime.now();
    const dias = [
      'LUNES', 'MARTES', 'MIÉRCOLES', 'JUEVES',
      'VIERNES', 'SÁBADO', 'DOMINGO'
    ];
    const meses = [
      'ENERO', 'FEBRERO', 'MARZO', 'ABRIL', 'MAYO', 'JUNIO',
      'JULIO', 'AGOSTO', 'SEPTIEMBRE', 'OCTUBRE', 'NOVIEMBRE', 'DICIEMBRE'
    ];
    return '${dias[now.weekday - 1]}, ${now.day} DE ${meses[now.month - 1]}';
  }

  Widget _crearHeader() {
    final TextStyle date_style = new TextStyle(
        color: Color.fromRGBO(138, 138, 141, 1.0), fontSize: 16.0);
    final TextStyle today_style = new TextStyle(
        color: Colors.black, fontSize: 35.0, fontWeight: FontWeight.bold);

    return Container(
      height: 65.0,
      margin: EdgeInsets.only(top: 20.0, left: 20.0, right: 20.0, bottom: 0.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _getFechaFormateada(),
                style: date_style,
              ),
              Spacer(),
              Text(
                'Hoy',
                style: today_style,
              )
            ],
          ),
          Spacer(),
          AvatarCircleWidget(),
        ],
      ),
    );
  }

  List<Widget> _listadoCards() {
    final List<RichCard> articulos = <RichCard>[];
    final List<Widget> listCards = <Widget>[];

    // Generate List Articles cards
    articulos.add(RichCard(
        id_hero: 'card1',
        cardType: 0,
        titular: 'Conoce al desarrollador',
        titulo: 'Ayudar a escuchar',
        imagenPrevia: 'https://picsum.photos/seed/hearing/640/537',
        subtitulo:
            'Chatable asiste a las personas con dificultades auditivas.'));
    articulos.add(RichCard(
        id_hero: 'card2',
        cardType: 2,
        titular: 'Juego del día',
        titulo: 'Resuelve extravagantes puzles',
        videoPrevio: 'https://picsum.photos/seed/puzzle/1920/1080',
        subtitulo:
            'Haz combinaciones y disfruta de la conmovedora historia de Arrog.'));
    articulos.add(RichCard(
        id_hero: 'card3',
        cardType: 0,
        titular: 'Destacado',
        titulo: '¿Quieres aprender a tocar el piano?',
        imagenPrevia: 'https://picsum.photos/seed/piano/1920/1080',
        subtitulo: ''));

    for (var card in articulos) {
      listCards.add(RichBigCardWidget(
        data: card,
      ));
    }

    return listCards;
  }
}
