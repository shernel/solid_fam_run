import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:solid_fam_run/bloc/scan_bloc.dart';
import 'package:solid_fam_run/pages/_layout/simple_alert.dart';
import 'package:solid_fam_run/services/models/models.dart';
import 'package:solid_fam_run/services/repositories/scan_storage_repository.dart';

class ScanDtable extends StatefulWidget {
  const ScanDtable({super.key});

  @override
  State<ScanDtable> createState() => _ScanDtableState();
}

class _ScanDtableState extends State<ScanDtable> {
  late ScanBloc bloc;
  List<ScanRecord> records = [];

  @override
  void initState() {
    super.initState();

    bloc = context.read<ScanBloc>();
    bloc.add(ScanInitialize());
  }

  @override
  void dispose() {
    bloc.add(ScanDispose());
    super.dispose();
  }

  Future<ScanRecord?> _findRecord(BuildContext context, String barcode) async {
    List<String> parts = (barcode).split('|');
    if (parts.length == 6) {
      ScanStorageRepository scanstoragerepo = context
          .read<ScanStorageRepository>();
      return scanstoragerepo.findByRegistrationId(parts[1]);
    }

    return null;
  }

  Future<void> _setToClaimed(context, String barcode) async {
    ScanRecord? result = await _findRecord(context, barcode);

    if (result == null) {
      simpleAlert(context, content: "Not Found");
      return;
    }

    if(result.claimedDate != null) {
      // simpleAlert(context, content : "Already Claimed");
      _showSuccessModal(context, result);
      return;
    }

    bloc.add(ScanStorageUpdateClaimed(record: result));
  }

  void _showSuccessModal(BuildContext context, ScanRecord record) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Register Information'),
          content: SizedBox(
            width: MediaQuery.of(context).size.width * 0.8,
            child: ScanSuccessModal(record),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ScanBloc, ScanBlocState>(
      listener: (context, state) {
        if (state is ScanInitState) {
          bloc.add(ScanStorageFetch());
        }
        if (state is ScanRecordsState) {
          records.clear();
          setState(() {
            records.addAll(state.records);
          });
        }
        if (state is ScanResultState) {
          _setToClaimed(context, state.value);
        }
        if (state is ScanRecordsSuccessState) {
          _showSuccessModal(context, state.record);
        }
      },
      child: ScanDatatables(records: records),
    );
  }
}

class ScanDatatables extends StatelessWidget {
  final List<ScanRecord> records;
  final DateFormat formatter = DateFormat("yyyy-MM-dd HH:mm:ss");

  ScanDatatables({super.key, required this.records});

  List<DataRow> convertScansToDataRows(
    BuildContext context,
    List<ScanRecord> records,
  ) {
    return records.asMap().entries.map((entry) {
      ScanRecord record = entry.value;
      return DataRow(
        cells: [
          DataCell(
            Row(
              children: [
                Text(
                  record.claimedDate != null
                      ? formatter.format(record.claimedDate!)
                      : '',
                  style: Theme.of(context).textTheme.labelSmall,
                ),
              ],
            ),
          ),
          DataCell(
            Text(
              record.registrationID ?? '',
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ),
          DataCell(
            Text(
              record.bibbNo ?? '',
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ),
          DataCell(
            Text(
              record.name ?? '',
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ),
          DataCell(
            Text(
              record.shirtSize ?? '',
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ),
          DataCell(
            Text(
              record.category ?? '',
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ),
          DataCell(
            Text(
              record.ministry ?? '',
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ),
          DataCell(
            Text(
              record.amount ?? '',
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ),
          DataCell(
            Text(
              record.paymentStatus ?? '',
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ),
        ],
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minWidth: MediaQuery.of(context).size.width,
          ),
          child: DataTable(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withAlpha(20),
                  spreadRadius: 2,
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            columnSpacing: 15.0,
            horizontalMargin: 5.0,
            dataRowMinHeight: 15.0,
            dataRowMaxHeight: 25.0,
            headingRowHeight: 25.0,

            columns: const <DataColumn>[
              DataColumn(label: Text('Date')),
              DataColumn(label: Text('RegistrationID')),
              DataColumn(label: Text('BibbNo')),
              DataColumn(label: Text('Name')),
              DataColumn(label: Text('ShirtSize')),
              DataColumn(label: Text('Category')),
              DataColumn(label: Text('Ministry')),
              DataColumn(label: Text('Amount')),
              DataColumn(label: Text('Payment Status')),
            ],

            rows: convertScansToDataRows(context, records),
          ),
        ),
      ),
    );
  }
}

class ScanSuccessModal extends StatelessWidget {
  final ScanRecord record;
  const ScanSuccessModal(this.record, {super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[

          // Text Field
          const Text('Registration ID:'),
          const SizedBox(height: 8),
          TextField(
            enabled: false,
            decoration: InputDecoration(
              labelText: record.registrationID,
              labelStyle: TextStyle(
                color: Colors.black, // Change label color to blue
              ),
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.text,
          ),
          const SizedBox(height: 24),

          // Text Field
          const Text('Bibb No:'),
          const SizedBox(height: 8),
          TextField(
            enabled: false,
            decoration: InputDecoration(
              labelText: record.bibbNo,
              labelStyle: TextStyle(
                color: Colors.black, // Change label color to blue
              ),
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.text,
          ),
          const SizedBox(height: 24),

          // Text Field
          const Text('Name:'),
          const SizedBox(height: 8),
          TextField(
            enabled: false,
            decoration: InputDecoration(
              labelText: record.name,
              labelStyle: TextStyle(
                color: Colors.black, // Change label color to blue
              ),
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.text,
          ),
          const SizedBox(height: 24),

          // Text Field
          const Text('Shirt Size:'),
          const SizedBox(height: 8),
          TextField(
            enabled: false,
            decoration: InputDecoration(
              labelText: record.shirtSize,
              labelStyle: TextStyle(
                color: Colors.black, // Change label color to blue
              ),
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.text,
          ),
          const SizedBox(height: 24),

          // Text Field
          const Text('Category:'),
          const SizedBox(height: 8),
          TextField(
            enabled: false,
            decoration: InputDecoration(
              labelText: record.category,
              labelStyle: TextStyle(
                color: Colors.black, // Change label color to blue
              ),
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.text,
          ),
          const SizedBox(height: 24),

          // Text Field
          const Text('Ministry:'),
          const SizedBox(height: 8),
          TextField(
            enabled: false,
            decoration: InputDecoration(
              labelText: record.ministry,
              labelStyle: TextStyle(
                color: Colors.black, // Change label color to blue
              ),
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.text,
          ),
          const SizedBox(height: 24),

          // Text Field
          const Text('Payment Status:'),
          const SizedBox(height: 8),
          TextField(
            enabled: false,
            decoration: InputDecoration(
              labelText: record.paymentStatus,
              labelStyle: TextStyle(
                color: Colors.black, // Change label color to blue
              ),
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.text,
          ),
          const SizedBox(height: 24),

          // Text Field
          const Text('Amount:'),
          const SizedBox(height: 8),
          TextField(
            enabled: false,
            decoration: InputDecoration(
              labelText: record.amount,
              labelStyle: TextStyle(
                color: Colors.black, // Change label color to blue
              ),
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.text,
          ),
          const SizedBox(height: 24),

          // Text Field
          const Text('Claimed Status:'),
          const SizedBox(height: 8),
          TextField(
            enabled: false,
            decoration: InputDecoration(
              labelText: record.claimedStatus,
              labelStyle: TextStyle(
                color: Colors.black, // Change label color to blue
              ),
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.text,
          ),
          const SizedBox(height: 24),

          // Text Field
          // const Text('Claimed Date:'),
          // const SizedBox(height: 8),
          // TextField(
          //   enabled: false,
          //   decoration: InputDecoration(
          //     labelText: "",
          //     labelStyle: TextStyle(
          //       color: Colors.black, // Change label color to blue
          //     ),
          //     border: OutlineInputBorder(),
          //   ),
          //   keyboardType: TextInputType.text,
          // ),
          // const SizedBox(height: 24),
          
        ],
      ),
    );
  }
}
