DateTime daquiA(int dias) => DateTime.now().add(Duration(days: dias));

String formatarData(DateTime data) => '${data.day}/${data.month}/${data.year}';
