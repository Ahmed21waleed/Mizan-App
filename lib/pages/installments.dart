import 'package:flutter/material.dart';
import 'package:mizan_app/core/database/sqflite_helper.dart';
import 'package:mizan_app/l10n/app_localizations.dart';
import 'package:mizan_app/models/constants.dart';
import 'package:mizan_app/models/table_model.dart';
import 'package:mizan_app/widgets/add_table_dialog.dart';
import 'package:mizan_app/widgets/custom_upper_row.dart';

class Installments extends StatefulWidget {
  const Installments({super.key});

  @override
  State<Installments> createState() => _InstallmentsState();
}

class _InstallmentsState extends State<Installments> {
  @override
  Widget build(BuildContext context) {
    ScreenSize.intial(context);
    var appLocal = AppLocalizations.of(context)!;
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Constants.kPrimaryColor3,
        foregroundColor: Colors.white,
        onPressed: () async {
          await showDialog(
            context: context,
            builder: (context) {
              return AddTableDialog(
                onAddPressed: (amount, date, note) async {
                  await SqfliteHelper.insertTable(
                    TableModel(date: date, amount: amount, note: note),
                  );
                },
              );
            },
          );
          setState(() {});
        },
        child: Icon(Icons.add),
      ),
      backgroundColor: Constants.kPrimaryColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Column(
              children: [
                SizedBox(
                  width: ScreenSize.width / 1.5,
                  child: Align(
                    alignment: AlignmentGeometry.centerStart,
                    child: Text(
                      appLocal.appTitle,
                      style: TextStyle(
                        fontSize: 45,
                        fontFamily: Constants.reemKufi,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                CustomUpperRow(
                  textSize: ScreenSize.width * 0.040,
                  fixedheight: ScreenSize.height,
                  fixedWidth: ScreenSize.width,
                  text:
                      'فى هذه الغرفة يتم عرض او اضافة او حذف الاقساط الملتزم بها حاليا',
                ),
                SizedBox(height: ScreenSize.height / 30),
                FutureBuilder(
                  future: SqfliteHelper.loadTable(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData ||
                        snapshot.data == null ||
                        snapshot.data!.isEmpty) {
                      return SingleChildScrollView(
                        child: Column(
                          children: [
                            Text(
                              appLocal.noInstallments,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontFamily: Constants.readexPro,
                                color: Constants.kPrimaryColor3,
                                fontSize: ScreenSize.height / 40,
                              ),
                            ),
                            SizedBox(height: ScreenSize.height * 0.03),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10.0,
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(30),
                                child: Image.asset(
                                  'assets/images/no quest.gif',
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }
                    if (snapshot.hasData || snapshot.data != null) {
                      List<TableModel> installmentsList = snapshot.data!;
                      return SingleChildScrollView(
                        scrollDirection: Axis.vertical,
                        child: Table(
                          border: TableBorder.all(
                            width: 1.5,
                            color: Colors.black,
                          ),
                          columnWidths: {
                            0: FlexColumnWidth(),
                            1: FlexColumnWidth(),
                            2: FlexColumnWidth(),
                          },
                          children: [
                            TableRow(
                              children: [
                                Padding(
                                  padding: EdgeInsets.all(12),
                                  child: Center(
                                    child: Text(
                                      appLocal.addMonthlyInstallment,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.all(12),
                                  child: Center(
                                    child: Text(
                                      appLocal.dueDate,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.all(12),
                                  child: Center(
                                    child: Text(
                                      appLocal.notes,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            for (var item in installmentsList)
                              TableRow(
                                children: [
                                  Padding(
                                    padding: EdgeInsets.all(12),
                                    child: Center(
                                      child: Text(
                                        item.amount.toInt().toString(),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.all(12),
                                    child: Center(
                                      child: Text(
                                        item.date,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.all(12),
                                    child: Center(
                                      child: Text(
                                        item.note ?? '',
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      );
                    }
                    return Text('');
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
