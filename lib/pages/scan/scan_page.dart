import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:solid_fam_run/bloc/scan_bloc.dart';
import 'package:solid_fam_run/pages/_layout/app_bar.dart';
import 'package:solid_fam_run/pages/scan/scan_dtable.dart';
import 'package:solid_fam_run/pages/scan/scan_search.dart';
import 'package:solid_fam_run/services/repositories/scan_repository.dart';
import 'package:solid_fam_run/services/repositories/scan_storage_repository.dart';

class ScanPage extends StatelessWidget {
  const ScanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ScanBloc(
        scanRepository: ScanRepository(),
        scanStorageRepository: context.read<ScanStorageRepository>(),
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: layoutAppBar(title: "Scan"),
        body: SafeArea(
          child: GestureDetector(
            onTap: () {
              // Call this to unfocus any active text field when tapping outside
              FocusScope.of(context).unfocus();
            },
            child: SizedBox(
              // width: double.infinity,
              height: MediaQuery.of(context).size.height,
              child: Column(
                children: [
                  ScanSearch(),
                  Divider(
                    color: Theme.of(
                      context,
                    ).textTheme.bodyLarge!.color!.withAlpha(80),
                    thickness: 1,
                  ),
                  Expanded(child: ScanDtable()),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
