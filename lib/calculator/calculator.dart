import 'package:calculator/calculator/calculator_btn.dart';
import 'package:flutter/material.dart';

class Calculator extends StatefulWidget {
  static String routeName = "calcualtor";

  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  Color white = Color(0xffFFFFFF);
  Color black = Color(0xff17181A);
  Color gray = Color(0xff303136);
  Color lightGray = Color(0xff616161);
  Color darkBlue = Color(0xff005DB2);
  Color lightBlue = Color(0xFF29A8FF);
  String appear = "";
  dynamic oper = "+";
  num leftNum = 0;
  num rightNum = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff17181A),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              Expanded(
                flex: 2,
                child: Center(
                  child: SizedBox(
                    width: double.infinity,
                    child: Text(
                      appear,
                      textAlign: TextAlign.end,
                      style: TextStyle(
                        color: white,
                        fontSize: 35,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 3,
                child: Column(
                  children: [
                    Expanded(
                      // Row 1: AC, ⌫, /, *
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          CalculatorBtn(
                            btnColor: lightGray,
                            txtColor: white,
                            fontSize: 25,
                            txt: "C",
                            onPress: () {
                              setState(() {
                                appear = "";
                                oper = "";
                              });
                            },
                          ),
                          CalculatorBtn(
                            btnColor: lightGray,
                            txtColor: white,
                            fontSize: 25,
                            txt: "⌫",
                            onPress: () {
                              setState(() {
                                final s = appear;
                                if (s.isNotEmpty) {
                                  appear = s.substring(0, s.length - 1);
                                } else {
                                  appear = '';
                                }
                              });
                            },
                          ),
                          CalculatorBtn(
                            btnColor: darkBlue,
                            txtColor: white,
                            fontSize: 40,
                            txt: "/",
                            onPress: () {
                              setState(() {
                                oper = "/";
                                leftNum = num.parse(appear);
                                appear = "";
                              });
                            },
                          ),
                          CalculatorBtn(
                            btnColor: darkBlue,
                            txtColor: white,
                            fontSize: 40,
                            txt: "*",
                            onPress: () {
                              setState(() {
                                oper = "*";
                                leftNum = num.parse(appear);
                                appear = "";
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      // Row 1: 7, 8, 9, -
                      flex: 1,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          CalculatorBtn(
                            btnColor: gray,
                            txtColor: lightBlue,
                            fontSize: 40,
                            txt: "7",
                            onPress: () {
                              setState(() {
                                appear += 7.toString();
                              });
                            },
                          ),
                          CalculatorBtn(
                            btnColor: gray,
                            txtColor: lightBlue,
                            fontSize: 40,
                            txt: "8",
                            onPress: () {
                              setState(() {
                                appear += 8.toString();
                              });
                            },
                          ),
                          CalculatorBtn(
                            btnColor: gray,
                            txtColor: lightBlue,
                            fontSize: 40,
                            txt: "9",
                            onPress: () {
                              setState(() {
                                appear += 9.toString();
                              });
                            },
                          ),
                          CalculatorBtn(
                            btnColor: darkBlue,
                            txtColor: white,
                            fontSize: 40,
                            txt: "-",
                            onPress: () {
                              setState(() {
                                oper = "-";
                                leftNum = num.parse(appear);
                                appear = "";
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      // Row 3: 4, 5, 6, 1, 2, 3 , +
                      flex: 2,
                      // bigest Row has 3 column
                      child: Row(
                        // crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            flex: 3,
                            // column 1: has 2 Row and one column (+)
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Expanded(
                                  child: Row(
                                    // Row 1: 4, 5, 6
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      CalculatorBtn(
                                        btnColor: gray,
                                        txtColor: lightBlue,
                                        fontSize: 40,
                                        txt: "4",
                                        onPress: () {
                                          setState(() {});
                                          appear += 4.toString();
                                        },
                                      ),
                                      CalculatorBtn(
                                        btnColor: gray,
                                        txtColor: lightBlue,
                                        fontSize: 40,
                                        txt: "5",
                                        onPress: () {
                                          setState(() {});
                                          appear += 5.toString();
                                        },
                                      ),
                                      CalculatorBtn(
                                        btnColor: gray,
                                        txtColor: lightBlue,
                                        fontSize: 40,
                                        txt: "6",
                                        onPress: () {
                                          setState(() {});
                                          appear += 6.toString();
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                                Expanded(
                                  // Row 2: 1, 2, 3
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      CalculatorBtn(
                                        btnColor: gray,
                                        txtColor: lightBlue,
                                        fontSize: 40,
                                        txt: "1",
                                        onPress: () {
                                          setState(() {});
                                          appear += 1.toString();
                                        },
                                      ),
                                      CalculatorBtn(
                                        btnColor: gray,
                                        txtColor: lightBlue,
                                        fontSize: 40,
                                        txt: "2",
                                        onPress: () {
                                          setState(() {});
                                          appear += 2.toString();
                                        },
                                      ),
                                      CalculatorBtn(
                                        btnColor: gray,
                                        txtColor: lightBlue,
                                        fontSize: 40,
                                        txt: "3",
                                        onPress: () {
                                          setState(() {});
                                          appear += 3.toString();
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // column 1: +
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                CalculatorBtn(
                                  btnColor: darkBlue,
                                  txtColor: white,
                                  fontSize: 40,
                                  txt: "+",
                                  onPress: () {
                                    setState(() {
                                      oper = "+";
                                      leftNum = num.parse(appear);
                                      appear = "";
                                    });
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            flex: 2,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                CalculatorBtn(
                                  btnColor: gray,
                                  txtColor: lightBlue,
                                  fontSize: 40,
                                  txt: "0",
                                  onPress: () {
                                    setState(() {
                                      // If appear is empty, just add "0"
                                      if (appear.isEmpty) {
                                        appear = "0";
                                      } else {
                                        // If first char is "0" and appear length is 1, don't add another 0
                                        if (!(appear.length == 1 &&
                                            appear[0] == '0')) {
                                          appear += "0";
                                        }
                                      }
                                    });
                                  },
                                ),
                              ],
                            ),
                          ),
                          CalculatorBtn(
                            btnColor: gray,
                            txtColor: lightBlue,
                            fontSize: 40,
                            txt: ".",
                            onPress: () {
                              setState(() {});
                              appear += ".".toString();
                            },
                          ),
                          CalculatorBtn(
                            btnColor: lightBlue,
                            txtColor: white,
                            fontSize: 40,
                            txt: "=",
                            onPress: () {
                              setState(() {
                                if (appear.isEmpty) return;

                                rightNum = num.parse(appear);

                                // Compute result
                                switch (oper) {
                                  case "-":
                                    leftNum = leftNum - rightNum;
                                    break;
                                  case "+":
                                    leftNum = leftNum + rightNum;
                                    break;
                                  case "/":
                                    leftNum = leftNum / rightNum;
                                    break;
                                  case "*":
                                    leftNum = leftNum * rightNum;
                                    break;
                                  default:
                                    leftNum = rightNum;
                                }

                                // Show result WITHOUT '=' so it can be edited
                                appear = leftNum.toString();

                                // Reset operation so user can continue
                                oper = "";
                                rightNum = 0;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
