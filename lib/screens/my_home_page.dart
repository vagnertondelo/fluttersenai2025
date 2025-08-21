import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mobile/components/elevate_button_component.dart';
import 'package:mobile/screens/exibir_imagem.dart';

import '../components/menu_component.dart';
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _controller1= TextEditingController();
  final TextEditingController _controller2= TextEditingController();

  int _counter = 0;
  double _resultado = 0;
  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }
  void _decrementCounter() {
    setState(() {
      _counter--;
    });
  }
void _somar(){
    setState(() {
      double num1 = double.tryParse(_controller1.text) ?? 0.0;
      double num2 = double.tryParse(_controller2.text) ?? 0.0;
      _resultado = (num1 + num2);
    });
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      drawer:
      MenuComponent(),
      body:
      SingleChildScrollView(
        child:
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
               ElevatedButtonComponent(
                   label: 'Aumentar',
                   onPressed: _incrementCounter),

                ElevatedButtonComponent(
                    label: 'Diminuir',
                    onPressed: _decrementCounter),
              ],
            ),
            SizedBox(height: 10,),

            //input de entrada de valor
            TextField(
              controller: _controller1,
              //modelo do telado que vai abrir ao clicar no input
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "controller 1"),
            ),
            TextField(
              controller: _controller2,
              //modelo do telado que vai abrir ao clicar no input
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "controller 2"),
            ),
            ElevatedButton(
                onPressed: (){
                  _somar();
                },
                child: Text("+")
            ),
            Text(
              '$_resultado',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),

    );
  }
}
