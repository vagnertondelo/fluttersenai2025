import 'package:flutter/material.dart';

import '../components/menu_component.dart';
import 'my_home_page.dart';

class ExibirImagemScreen extends StatefulWidget{
  @override
  State<ExibirImagemScreen>
    createState() => _ExibirImagemScreenState();
}

class _ExibirImagemScreenState extends State<ExibirImagemScreen>{
    @override
    //teste
    ///teste
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Text("Tela da imagem"),
        ),
        drawer:
        MenuComponent(),
        body: SingleChildScrollView(
            padding: EdgeInsets.all(16.0),
            child: Column(
              children:  [
                  Image.asset('assets/images/cadeira.jpeg',
                  // width: 200,
                  // fit: BoxFit.contain,
                  ),
                SizedBox( height: 10,),
                Image.network('https://picsum.photos/250?image=9')

              ],
            ),
        ),
      );
    }

}