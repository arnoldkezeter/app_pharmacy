import 'package:app_pharmacy/views/accueil.dart';
import 'package:app_pharmacy/views/inscription.dart';
import 'package:flutter/material.dart';

//import 'package:google_fonts/google_fonts.dart';
//import '2ndPage.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController username = TextEditingController();
  TextEditingController password = TextEditingController();

  //get center => null;
  @override
  void initState() {
    username.text = ""; //innitail value of text field
    password.text = "";
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "AppPharmacy",
          style: TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 30,
              fontStyle: FontStyle.normal),
        ),
        backgroundColor: Colors.blueAccent,
      ),
      body: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              height: 30,
            ),
            TextField(
                controller: username,
                decoration: const InputDecoration(
                  labelText: "Username", //babel text
                  hintText: "Login", //hint text
                  prefixIcon: Icon(Icons.people), //prefix iocn
                  hintStyle: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold), //hint text style
                  labelStyle: TextStyle(
                      fontSize: 13, color: Colors.redAccent), //label style
                )),

            Container(height: 20), //space between text field

            TextField(
                controller: password,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.lock),
                  labelText: "Password",
                  hintText: "Enter you password",
                  hintStyle:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.w300),
                  labelStyle:
                      TextStyle(fontSize: 13, color: Colors.deepPurpleAccent),
                )),
            const SizedBox(
              height: 15,
            ),
            Container(
              height: 50,
            ),
            Row(
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Accueil(),
                        ));
                  },
                  child: const Text('Connexion'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.only(
                        top: 5, bottom: 15, right: 50, left: 50),
                    fixedSize: const Size(200, 50),
                  ),
                ),
                Container(
                  width: 50,
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Inscription(),
                        ));
                  },
                  child: const Text("S'incrire"),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.only(
                        top: 5, bottom: 15, right: 50, left: 50),
                    fixedSize: const Size(200, 50),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
