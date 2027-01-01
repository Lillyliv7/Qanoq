import 'package:flutter/material.dart';
import 'variables.dart';

class tablePage extends StatefulWidget {
  const tablePage({super.key});

  @override
  State<tablePage> createState() => _tablePageState();
}

Widget createTable(String title) {
  List<TableRow> rows = [];

  for (int i = 0; i < endings["tables"].length; i++) {
    if (endings["tables"][i]["title"] == title) {
      for (int j = 0; j < endings["tables"][i]["geometry"][1]; j++) {
        rows.add(
          TableRow(
            children: [
              for (int k = 0; k < endings["tables"][i]["geometry"][0]; k++)
                if (!endings["tables"][i]["table"][k][j].startsWith("endings"))
                  Text(" " + uiStrings[endings["tables"][i]["table"][k][j]] + " ")
                else
                  for (int l = 0; l < endings["endings"].length; l++)
                    if (endings["endings"][l]["tag"] ==
                        endings["tables"][i]["table"][k][j])
                      Text(" " + endings["endings"][l]["mofo"] + " "),
            ],
          ),
        );
      }
    }
  }
  return Table(
    border: TableBorder.all(),
    defaultColumnWidth: const IntrinsicColumnWidth(),
    children: rows,
  );
}

class _tablePageState extends State<tablePage>
    with AutomaticKeepAliveClientMixin<tablePage> {
  String? selectedTableTitle;

  @override
  Widget build(BuildContext context) {
    final List<dynamic> tables = endings["tables"];
    final selectedTitle =
        tables.any((table) => table["title"] == selectedTableTitle)
        ? selectedTableTitle!
        : tables.any((table) => table["title"] == "tables.verb.title")
        ? "tables.verb.title"
        : tables.first["title"] as String;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        DropdownButton<String>(
          icon: const Icon(Icons.arrow_downward),
          elevation: 16,
          style: TextStyle(color: uiColor),
          underline: Container(height: 2, color: uiColor),
          value: selectedTitle,
          items: [
            for (final table in tables)
              DropdownMenuItem<String>(
                value: table["title"] as String,
                child: Text(uiStrings[table["title"]]),
              ),
          ],
          onChanged: (value) {
            if (value != null) {
              setState(() {
                selectedTableTitle = value;
              });
            }
          },
        ),
        createTable(selectedTitle),
      ],
    );
  }

  @override
  bool get wantKeepAlive => true;
}
