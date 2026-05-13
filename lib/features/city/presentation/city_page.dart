import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';

class CityPage extends StatelessWidget {
  const CityPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.cityTitle,
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              const SizedBox(height: 8),
              Text(
                l10n.citySubtitle,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 20),
              TextField(
                decoration: InputDecoration(
                  hintText: l10n.citySearchHint,
                  prefixIcon: const Icon(Icons.search_rounded),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListView(
                  children: [
                    _CityListTile(
                      name: 'Shanghai',
                      summary: l10n.cityCardSummary,
                    ),
                    _CityListTile(
                      name: 'Beijing',
                      summary: l10n.cityCardSummary,
                    ),
                    _CityListTile(
                      name: 'Shenzhen',
                      summary: l10n.cityCardSummary,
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

class _CityListTile extends StatelessWidget {
  const _CityListTile({required this.name, required this.summary});

  final String name;
  final String summary;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFDCE8F5)),
      ),
      child: ListTile(
        title: Text(name),
        subtitle: Text(summary),
        trailing: const Icon(Icons.chevron_right_rounded),
      ),
    );
  }
}
