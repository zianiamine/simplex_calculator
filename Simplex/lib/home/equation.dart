// ignore_for_file: unnecessary_new

import "package:flutter/material.dart";
import 'dart:io';

import 'Tables.dart';
// ignore: empty_constructor_bodies, empty_constructor_bodies

class Equ extends StatefulWidget {
  int co, ro;
  String mo;

  Equ({required this.co, required this.ro, required this.mo});

  State<StatefulWidget> createState() => _EquState();
}

class _EquState extends State<Equ> {
  Widget build(BuildContext context) {
    int col = 3, row = 2, n = 0, n2 = 0;
    double optimum = 0.0;
    String mod = "max";
    setState(() {
      col = widget.co;
      row = widget.ro;
      mod = widget.mo;
      print("$mod $col $row");
    });

    String text = "<=";
    GlobalKey<FormState> formstate = new GlobalKey<FormState>();
    List matrix = List.generate(row, (index) => List.filled(col, 0));
    List<TextEditingController> valar =
        List.generate(col * row, (i) => TextEditingController());
    List<TextEditingController> economique =
        List.generate(col, (i) => TextEditingController());
    List<TextEditingController> membre =
        List.generate(row, (i) => TextEditingController());

    void tablo() {
      matrix = List.generate(
          row + 1, (index) => List.filled(col + row + 2, 0.0, growable: false));

      int x = 0;
      for (int i = 0; i < row; i++)
        for (int j = 0; j < col; j++) {
          matrix[i][j] = double.parse(valar[x++].text);
        }
      for (int i = 0; i < row; i++) {
        matrix[i][i + col] = 1.0;
      }

      for (int i = 0; i < economique.length; i++) {
        if (mod == "min")
          matrix[row][i] = -1 * double.parse(economique[i].text);
        else
          matrix[row][i] = double.parse(economique[i].text);
      }

      for (int i = 0; i < membre.length; i++) {
        matrix[i][col + row] = double.parse(membre[i].text);
      }
    }

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Simplex_Calculator"),
      ),
      body: ListView(
        children: [
          Container(
              margin: EdgeInsets.only(left: 50, top: 50),
              child: Column(
                children: [
                  Text(
                    "Equation economique:",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Container(
                      child: Column(children: [
                    Row(
                      children: [
                        Text("Z="),
                        for (int j = 0; j < col; j++)
                          Row(
                            children: [
                              SizedBox(
                                  width: 30,
                                  child: TextFormField(
                                    style: TextStyle(color: Colors.blueAccent),
                                    controller: economique[j],
                                    keyboardType: TextInputType.number,
                                  )),
                              Text("X${(j + 1)}"),
                              SizedBox(
                                width: 10,
                              ),
                            ],
                          ),
                      ],
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Text(
                      "Programme linear:",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    for (int i = 0; i < row; i++)
                      Row(
                        children: [
                          for (int j = 0; j < col; j++)
                            Row(
                              children: [
                                SizedBox(
                                    width: 30,
                                    child: TextFormField(
                                      style:
                                          TextStyle(color: Colors.blueAccent),
                                      keyboardType: TextInputType.number,
                                      controller: valar[n++],
                                    )),
                                Text("X${(j + 1)}"),
                                SizedBox(
                                  width: 10,
                                ),
                              ],
                            ),
                          Row(
                            children: [
                              SizedBox(
                                width: 20,
                              ),
                              DropdownButton(
                                items: ["<=", "=", ">="]
                                    .map((e) => DropdownMenuItem(
                                          child: Text("$e"),
                                          value: e,
                                        ))
                                    .toList(),
                                onChanged: (String? val) {
                                  setState(() {
                                    text = val!;
                                  });
                                },
                                value: text,
                              ),
                              SizedBox(
                                width: 20,
                              ),
                              SizedBox(
                                  width: 30,
                                  child: TextFormField(
                                    style: TextStyle(color: Colors.blueAccent),
                                    controller: membre[n2++],
                                    keyboardType: TextInputType.number,
                                  )),
                            ],
                          )
                        ],
                      ),
                    SizedBox(
                      height: 30,
                    ),
                    ElevatedButton(
                        onPressed: () {
                          tablo();
                          //executer();
                          print(optimum);
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => Tabl(
                                        mat: matrix,
                                        ro: row,
                                        co: col,
                                        mo: mod,
                                      )));
                        },
                        child: Text("Solution ")),
                    SizedBox(
                      height: 30,
                    ),
                  ]))
                ],
              )),
        ],
      ),
    );
  }
}
