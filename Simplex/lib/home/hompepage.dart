// ignore_for_file: unnecessary_new

import 'package:appproject/home/equation.dart';
import "package:flutter/material.dart";

class HomePage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String mod = "max";

  @override
  Widget build(BuildContext context) {
    GlobalKey<FormState> formstate = new GlobalKey<FormState>();
    int col = 3;
    int row = 2;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Simplex_Calculator"),
      ),
      body: Container(
        child: Form(
            key: formstate,
            child: Column(children: [
              Container(
                margin: EdgeInsets.only(top: 170, left: 20, right: 20),
                decoration: new BoxDecoration(
                  color: Colors.blueAccent,
                ),
                child: Column(children: [
                  SizedBox(
                    height: 20,
                  ),
                  Text(
                    "Mode:",
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                  Container(
                    padding: EdgeInsets.only(left: 110),
                    child: Row(
                      children: [
                        Text("Max", style: TextStyle(color: Colors.white)),
                        Radio(
                            fillColor: MaterialStateColor.resolveWith(
                                (states) => Colors.white),
                            value: "max",
                            groupValue: mod,
                            onChanged: (value) {
                              setState(() {
                                mod = value.toString();
                              });
                            }),
                        Text("Min", style: TextStyle(color: Colors.white)),
                        Radio(
                            fillColor: MaterialStateColor.resolveWith(
                                (states) => Colors.white), //<-- SEE HERE
                            value: "min",
                            groupValue: mod,
                            onChanged: (value) {
                              setState(() {
                                mod = value.toString();
                              });
                            }),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  Text("Nombre de variables:",
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold)),
                  TextFormField(
                    style: TextStyle(color: Colors.white),
                    onSaved: (newValue) {
                      setState(() {
                        col = int.parse(newValue!);
                      });
                    },
                    keyboardType: TextInputType.number,
                    cursorColor: Colors.white,
                    decoration: InputDecoration(
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.white54),
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.white),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Text("Nombre de Contraintes:",
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold)),
                  TextFormField(
                    style: TextStyle(color: Colors.white),
                    onSaved: (newValue) {
                      row = int.parse(newValue!);
                    },
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.white54),
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.white),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                ]),
              ),
              SizedBox(
                height: 20,
              ),
              Container(
                margin: EdgeInsets.only(left: 10),
                child: Column(children: [
                  ElevatedButton(
                      onPressed: () {
                        setState(() {
                          var formdata = formstate.currentState;
                          formdata!.save();
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      Equ(co: col, ro: row, mo: mod)));
                        });
                      },
                      child: Text("Generer")),
                ]),
              ),
            ])),
      ),
    );
  }
}
