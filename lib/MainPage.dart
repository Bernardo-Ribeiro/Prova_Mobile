import 'package:flutter/material.dart';

class MainPage extends StatefulWidget {
  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final _tituloController = TextEditingController();
  final _subtituloController = TextEditingController();

  List<Map<String, String>> listaItens = [];

  void agregarItem() {
    if (_tituloController.text.isNotEmpty) {
      setState(() {
        listaItens.add({
          "t": _tituloController.text,
          "s": _subtituloController.text,
        });

        _tituloController.clear();
        _subtituloController.clear();
      });
    }
  }

  void apagarItem(int index) {
    setState(() {
      listaItens.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text("Prova"),
          foregroundColor: Colors.white,
          backgroundColor: Colors.deepPurple),
      body: Container(
        child: Row(
          children: [
            Expanded(
                flex: 1,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextField(
                          controller: _tituloController,
                          decoration: InputDecoration(
                              labelText: "Insira a tarefa",
                              border: OutlineInputBorder()),
                        ),
                        SizedBox(height: 10),
                        TextField(
                          controller: _subtituloController,
                          decoration: InputDecoration(
                              labelText: "Insira a descrição da tarefa",
                              border: OutlineInputBorder()),
                        ),
                        SizedBox(height: 20),
                        SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: agregarItem,
                              child: Text("Adicionar"),
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.deepPurple[400],
                                  foregroundColor: Colors.white,
                                  padding: EdgeInsets.symmetric(vertical: 15)),
                            ))
                      ]),
                )),
            VerticalDivider(),
            Expanded(
              flex: 1,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: ListView.separated(
                  itemCount: listaItens.length,
                  separatorBuilder: (c, i) => Divider(color: Colors.grey[300]),
                  itemBuilder: (context, index) {
                    return ListTile(
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      title: Text(listaItens[index]['t']!,
                          style: TextStyle(
                              fontSize: 22, fontWeight: FontWeight.w500)),
                      subtitle: Text(
                        listaItens[index]['s']!,
                        style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                      ),
                      trailing: IconButton(
                        icon:
                            Icon(Icons.delete_outline, color: Colors.red[400]),
                        onPressed: () {
                          apagarItem(index);
                        },
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
