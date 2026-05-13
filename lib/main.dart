import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: MaApp(),
  ));
}

class MaApp  extends StatefulWidget {
  @override
  _MaAppState createState() => _MaAppState();
}

class _MaAppState  extends State<MaApp> {
  TextEditingController moisController = TextEditingController();
  String selectedType = "Basic";
  String totalCost = '0 DH';
  Map <String , int> prices = {
    "Basic": 100,
    "Standard": 200,
    "Premium": 300,
  };
void calculer() {
  int mois = int.parse(moisController.text);
  int price = prices[selectedType]! * mois ;

  setState(() {
    totalCost = totalCost.toString() + 'DH';
  });
}
@override
Widget build(BuildContext context) {
  return
    Scaffold(
      appBar: AppBar(
        title: Text("Abonnement Club"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(padding: EdgeInsets.all(20),
         child: Column(
          children: [
            TextField(
              controller: moisController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Nombre de mois",
              ),
            ),

            SizedBox(height: 20),
            DropdownButton<String>(
              value: selectedType,
              items: prices.keys.map((String key){
                return DropdownMenuItem<String>(
                  value: key,
                  child: Text(key),
                );
              }).toList(),
              onChanged: (String? newValue){
                setState((){
                  selectedType = newValue!;
                });
              },
            ),

            SizedBox(height: 20),
            ElevatedButton(onPressed: calculer,
                child: Text("Calculer")),
            SizedBox(height: 20),
            Text('Cout totale  $totalCost  DH'),
          ],
        ),
      ),
    );
  }
}


