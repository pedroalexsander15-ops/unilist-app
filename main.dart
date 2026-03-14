import 'package:flutter/material.dart';

void main() {
  runApp(UniListApp());
}

class UniListApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UniList',
      home: ListaPage(),
    );
  }
}

class ListaPage extends StatefulWidget {
  @override
  _ListaPageState createState() => _ListaPageState();
}

class _ListaPageState extends State<ListaPage> {
  List<String> itens = [];
  TextEditingController controller = TextEditingController();

  void adicionarItem() {
    setState(() {
      itens.add(controller.text);
      controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('UniList'),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(10),
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                labelText: 'Novo item',
              ),
            ),
          ),
          ElevatedButton(
            onPressed: adicionarItem,
            child: Text('Adicionar'),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: itens.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(itens[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
