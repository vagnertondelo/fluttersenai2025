import 'package:flutter/material.dart';
import 'package:mobile/screens/form_screen.dart';

import '../screens/exibir_imagem.dart';
import '../screens/my_home_page.dart';

class MenuComponent extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return
      Drawer(
        child: ListView(
          children: [
            DrawerHeader(
                child: Text("meu usuario",
                  style: TextStyle(color: Colors.pink, fontSize: 20),
                )
            ),
            ListTile(
              title: Text("HOME"),
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context)=>
                        MyHomePage(title: "cliquei no menu")));
              },
            ),
            ListTile(
              title: Text("Exibir Imagem"),
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context)=>
                        ExibirImagemScreen()));
              },
            ),
            ListTile(
              title: Text("Form"),
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context)=>
                        FormScreen()));
              },
            ),
           
          ],
        ),
      );
  }
}