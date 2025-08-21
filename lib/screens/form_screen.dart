import 'package:flutter/material.dart';
import '../components/menu_component.dart';

class FormScreen extends StatefulWidget{
  @override
  State<FormScreen>
  createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen>{

   final _formKey = GlobalKey<FormState>();
    //Controllers para campos de entrada
    final TextEditingController _nomeController = TextEditingController();
    final TextEditingController _emailController = TextEditingController();
    final TextEditingController _idadeController = TextEditingController();

    //recebe valores
      String? _outnome ='';
      String? _outemail='';

      void _enviar(){
        if(_formKey.currentState!.validate()){
          setState(() {
            _outnome = _nomeController.text;
            _outemail = _emailController.text;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('DEu bom'))
          );
        }
      }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Form"),
      ),
      drawer:
      MenuComponent(),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children:  [
            //FOrmulario
            Form(
                key: _formKey ,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _nomeController,
                      decoration: InputDecoration(
                          labelText: 'Nome',
                          border: OutlineInputBorder()
                      ),
                      validator: (value){
                        if(value == null || value.isEmpty){
                          return 'Nome esta errado';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 20,),
                    TextFormField(
                      controller: _emailController,
                      decoration: InputDecoration(
                        labelText: 'email',
                        border: OutlineInputBorder(),
                        hintText: 'ex: usuario@dominio.com'
                      ),
                      keyboardType: TextInputType.emailAddress,
                      validator: (value){
                        if(value == null || value.trim().isEmpty){
                          return 'Informe email';
                        }
                        return null;
                      },
                      // onFieldSubmitted: (_) => _enviar(),
                    ),
                    SizedBox(height: 10,),
                    ElevatedButton(
                        onPressed: (){
                          _enviar();
                        },
                        child: Text("Enviar")
                    )
                  ],
                )
            ),
            SizedBox(height: 20,),
            Text('$_outnome'),
            Text('$_outemail'),


          ],
        ),
      ),
    );
  }
}