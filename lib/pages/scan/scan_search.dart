import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:solid_fam_run/bloc/scan_bloc.dart';
import 'package:solid_fam_run/services/models/models.dart';
import 'package:solid_fam_run/services/repositories/scan_storage_repository.dart';

class ScanSearch extends StatefulWidget {
  const ScanSearch({super.key});

  @override
  State<ScanSearch> createState() => _ScanSearchState();
}

class _ScanSearchState extends State<ScanSearch> {
  final _searchController = TextEditingController();

  Future<void> _search(BuildContext context) async {
    ScanStorageRepository scanstoragerepo = context
        .read<ScanStorageRepository>();
    List<ScanRecord> result = await scanstoragerepo.finRecords(
      keyword: _searchController.text,
    );
    ScanBloc bloc = context.read<ScanBloc>();
    showModalBottomSheet(
      context: context,
      isDismissible: false, // Prevents closing when tapping outside
      enableDrag: false, // Prevents closing by dragging down
      builder: (BuildContext context) {
        return SearchResultSheet(bloc, result: result);
      },
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: TextFormField(
              controller: _searchController,
              decoration: const InputDecoration(hintText: 'Search Name...'),
            ),
          ),

          const SizedBox(width: 8.0),
          ElevatedButton.icon(
            onPressed: () async {
              await _search(context);
            },
            icon: const Icon(Icons.search, size: 18), // Icon
            label: const Text('Search'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(
                horizontal: 12.0,
                vertical: 8.0,
              ),
              minimumSize: Size.zero,
              // elevation: 3.0,
              backgroundColor: Theme.of(context).colorScheme.surfaceContainer,
              foregroundColor: Theme.of(context).colorScheme.secondary,
            ),
          ),
        ],
      ),
    );
  }
}

class SearchResultSheet extends StatelessWidget {
  final List<ScanRecord> result;
  final ScanBloc bloc;
  const SearchResultSheet(this.bloc, {super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.5,
      // Use a Column to stack the close button/title and content
      child: Column(
        mainAxisSize: MainAxisSize.min, // Make the column take minimum space
        children: <Widget>[
          // Header with title and close button
          Padding(
            padding: const EdgeInsets.only(top: 16, left: 16, right: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                const Text(
                  'Search Result',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    Navigator.pop(context); // Close the bottom sheet
                  },
                ),
              ],
            ),
          ),

          // Content of the bottom sheet
          Expanded(child: SearchResultList(bloc, result)),

          const SizedBox(height: 20), // Padding at the bottom
        ],
      ),
    );
  }
}

class SearchResultList extends StatelessWidget {
  final List<ScanRecord> result;
  final ScanBloc bloc;
  const SearchResultList(this.bloc, this.result, {super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            SizedBox(height: 16),
            ...List.generate(
              result.length,
              (index) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: GestureDetector(
                  onTap: () {
                    // context.go('/receiving/receiving-summary/info');
                  },
                  child: ResultTile(bloc, result[index]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ResultTile extends StatelessWidget {
  final ScanRecord record;
  final ScanBloc bloc;
  const ResultTile(this.bloc, this.record, {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    record.name ?? '',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Text(
                    record.registrationID ?? '',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),

                  const SizedBox(height: 2),
                ],
              ),
            ),
            const SizedBox(width: 8),

            record.claimedDate != null
                ? Text(
                    "Exists",
                    style: Theme.of(context).textTheme.labelSmall!.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  )
                : ElevatedButton.icon(
                    onPressed: () {
                      bloc.add(ScanStorageUpdateClaimed(record: record));
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.add, size: 18), // Icon
                    label: const Text('Add'),
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12.0,
                        vertical: 8.0,
                      ),
                      minimumSize: Size.zero,
                      // elevation: 3.0,
                      backgroundColor: Theme.of(
                        context,
                      ).colorScheme.surfaceContainer,
                      foregroundColor: Theme.of(context).colorScheme.secondary,
                    ),
                  ),
          ],
        ),
        const SizedBox(height: 8),
        const Divider(),
      ],
    );
  }
}
