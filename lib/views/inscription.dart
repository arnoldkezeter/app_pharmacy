import 'package:app_pharmacy/views/inscriptionsecond.dart';
import 'package:flutter/material.dart';

class Inscription extends StatefulWidget {
  const Inscription({Key? key}) : super(key: key);

  @override
  State<Inscription> createState() => _InscriptionState();
}

class _InscriptionState extends State<Inscription> {
  TextEditingController nom = TextEditingController();
  TextEditingController ville = TextEditingController();
  TextEditingController arr = TextEditingController();
  TextEditingController quartier = TextEditingController();
  TextEditingController tel = TextEditingController();
  TextEditingController horaire = TextEditingController();
  TextEditingController localisationMap = TextEditingController();

  //get center => null;
  @override
  void initState() {
    nom.text = ""; //innitail value of text field
    ville.text = "";
    arr.text = "";
    quartier.text = "";
    tel.text = "";
    horaire.text = "";
    localisationMap.text = "";
    super.initState();
  }

  List<String> listVille = [
    'Yaounde',
    'Douala',
  ];

  List<String> listArrondissement = [
    'Nlongkak',
    'Tsinga',
    'Efoulan',
    'Kondengui',
    'Essos',
    'Biyem-Assi',
    'Etoudi',
    'Nkolbisson',
  ];

  String? villeValue;
  String? arrValue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "AppPharmacy",
          style: TextStyle(
              fontWeight: FontWeight.w900,
              // textStyle: const Theme.of(context).textTheme.headline4,
              fontSize: 30,
              fontStyle: FontStyle.normal),
        ),
        // backgroundColor: Colors.deepOrangeAccent,
        backgroundColor: Colors.blueAccent,
      ),
      body: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 5,
            ),
            TextField(
                controller: nom,
                decoration: const InputDecoration(
                  labelText: "Nom", //babel text
                  hintText: "Entrer votre nom", //hint text
                  prefixIcon: Icon(Icons.people), //prefix iocn
                  hintStyle: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold), //hint text style
                  labelStyle: TextStyle(
                      fontSize: 13, color: Colors.redAccent), //label style
                )),

            Container(height: 10), //space between text field
            const Text("Ville:  ", style: TextStyle(fontSize: 13)),
            SizedBox(
              width: MediaQuery.of(context).size.width,
              child: DropdownButton<String>(
                value: villeValue,
                //elevation: 5,
                style: const TextStyle(color: Colors.black),

                items: listVille.map<DropdownMenuItem<String>>((String? value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value.toString()!),
                  );
                }).toList(),
                hint: Text(
                  listVille[0].toString(),
                  style: const TextStyle(
                      color: Colors.black,
                      fontSize: 13,
                      fontWeight: FontWeight.w600),
                ),
                onChanged: (String? value) {
                  setState(() {
                    villeValue = value!;
                  });
                },
              ),
            ),

            Container(height: 10), //space between text field
            const Text("Arrondissement:  ", style: TextStyle(fontSize: 13)),
            Container(
              width: MediaQuery.of(context).size.width,
              child: DropdownButton<String>(
                value: arrValue,
                //elevation: 5,
                style: const TextStyle(color: Colors.black),

                items: listArrondissement
                    .map<DropdownMenuItem<String>>((String? value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value.toString()!),
                  );
                }).toList(),
                hint: Text(
                  listArrondissement[0].toString(),
                  style: const TextStyle(
                      color: Colors.black,
                      fontSize: 13,
                      fontWeight: FontWeight.w600),
                ),
                onChanged: (String? value) {
                  setState(() {
                    arrValue = value!;
                  });
                },
              ),
            ),
            Container(height: 10), //space between text field
            TextField(
                controller: quartier,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.home),
                  labelText: "Quartier",
                  hintText: "Renseigner votre quartier",
                  hintStyle:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.w300),
                  labelStyle:
                      TextStyle(fontSize: 13, color: Colors.deepPurpleAccent),
                )),

            Container(height: 10), //space between text field

            TextField(
                controller: tel,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.phone),
                  labelText: "Téléphone",
                  hintText: "Renseigner votre téléphone",
                  hintStyle:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.w300),
                  labelStyle:
                      TextStyle(fontSize: 13, color: Colors.deepPurpleAccent),
                )),

            Container(height: 10), //space between text field

            TextField(
                controller: horaire,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.access_time),
                  labelText: "Horaire",
                  hintText: "Renseigner votre horaire d'ouverture",
                  hintStyle:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.w300),
                  labelStyle:
                      TextStyle(fontSize: 13, color: Colors.deepPurpleAccent),
                )),
            Container(height: 10), //space between text field

            TextField(
                controller: localisationMap,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.map),
                  labelText: "Localisation",
                  hintText: "Renseigner votre localisation Google map",
                  hintStyle:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.w300),
                  labelStyle:
                      TextStyle(fontSize: 13, color: Colors.deepPurpleAccent),
                )),

            Container(
              height: 10,
            ),
            Container(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const InscriptionSecond(),
                          ));
                    },
                    child: const Text('Continuer'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.only(
                          top: 10, bottom: 10, right: 50, left: 50),
                      fixedSize: const Size(200, 40),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
