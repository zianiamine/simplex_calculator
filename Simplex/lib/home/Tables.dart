// ignore_for_file: unnecessary_new

import "package:flutter/material.dart";
import 'dart:io';

class Tabl extends StatefulWidget {
  List mat;
  int ro, co;
  String mo;
  Tabl(
      {required this.mat,
      required this.ro,
      required this.co,
      required this.mo});

  State<StatefulWidget> createState() => _TablState();
}

class _TablState extends State<Tabl> {
  Widget build(BuildContext context) {
    int col = 0, row = 0;
    String mod = "max";
    double optimum = 0.0;
    List matrix = List.generate(
        row + 1, (index) => List.filled(col + row + 2, 0.0, growable: false));
    List initia = List.generate(
        row + 1, (index) => List.filled(col + row + 2, 0.0, growable: false));
    setState(() {
      matrix = widget.mat;
      col = widget.co;
      row = widget.ro;
      mod = widget.mo;
    });

    bool verif(List T) {
      bool nis = false;
      for (int i = 0; i < T.length; i++) {
        if (T[i] > 0) nis = true;
      }
      return nis;
    }

    int col_piv(List T) {
      double ma = T[0];
      int n = 0;
      for (int i = 0; i < T.length; i++) {
        if (ma < T[i] && T[i] > 0) {
          ma = T[i];
          n = i;
        }
      }
      return n;
    }

    void calcul_ratio(List T, int col_piv) {
      for (int i = 0; i < T.length; i++) {
        T[i][T[0].length - 1] = T[i][T[0].length - 2] / T[i][col_piv];
      }
    }

    int lig_piv(List T) {
      double min = 10000000.0;
      int lig = 0;
      for (int i = 0; i < T.length - 1; i++) {
        if (min > T[i][T[0].length - 1] && T[i][T[0].length - 1] > 0) {
          min = T[i][T[0].length - 1];
          lig = i;
        }
      }
      return lig;
    }

    void niso(List T, int col_piv, int lig_piv) {
      double b = 0;
      double piv = T[lig_piv][col_piv];
      for (int i = 0; i < T[0].length; i++) {
        T[lig_piv][i] /= piv;
      }
      for (int i = 0; i < T.length; i++) {
        b = T[i][col_piv];

        if (i != lig_piv) {
          for (int j = 0; j < T[0].length; j++) {
            T[i][j] -= (T[lig_piv][j] / T[lig_piv][col_piv]) * b;
          }
        }
      }
    }

    Widget affich() {
      return Table(
        border: TableBorder.all(color: Colors.blueAccent, width: 1.5),
        children: [
          TableRow(children: [
            for (int i = 1; i <= col; i++)
              Text("x$i",
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: Colors.blueAccent)),
            for (int i = 1; i <= row; i++)
              Text("e$i",
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: Colors.blueAccent)),
            Text("2em",
                style: TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.blueAccent)),
            Text("Ratio",
                style: TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.blueAccent)),
          ]),
          for (int i = 0; i < row + 1; i++)
            TableRow(children: [
              for (int j = 0; j < col + row + 2; j++) Text("${matrix[i][j]}"),
            ]),
        ],
      );
    }

    Widget optimo() {
      List<Widget> list = [affich()];
      list.add(SizedBox(
        height: 30,
      ));
      while (verif(matrix[row])) {
        calcul_ratio(matrix, col_piv(matrix[row]));
        niso(matrix, col_piv(matrix[row]), lig_piv(matrix));
        list.add(affich());
        list.add(SizedBox(
          height: 30,
        ));
      }
      setState(() {
        optimum = matrix[row][row + col];
        if (mod == "max") optimum = optimum.abs();
      });
      return Column(children: list);
    }

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Simplex_Calculator"),
      ),
      body: ListView(children: [
        Container(
          margin: EdgeInsets.only(top: 40, left: 10, right: 10),
          child: Column(children: [optimo(), Text("Optimum est $optimum")]),
        ),
      ]),
    );
  }
}
