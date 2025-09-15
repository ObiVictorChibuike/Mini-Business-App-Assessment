import 'package:flutter/material.dart';
import 'package:mini_business_app_assessment/features/businesses/domain/entities/business.dart';
import 'package:mini_business_app_assessment/features/businesses/presentation/pages/business_detail_page.dart';
import 'package:mini_business_app_assessment/features/businesses/presentation/providers/businesses_provider.dart';
import 'package:mini_business_app_assessment/widgets/business_card.dart';
import 'package:provider/provider.dart';

class BusinessListPage extends StatefulWidget {
  const BusinessListPage({super.key});

  @override
  State<BusinessListPage> createState() => _BusinessListPageState();
}

class _BusinessListPageState extends State<BusinessListPage> {
  String _query = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<BusinessesProvider>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<BusinessesProvider>(
      builder: (context, prov, _) {
        Widget body;
        switch (prov.state) {
          case LoadState.loading:
            body = const Center(child: CircularProgressIndicator());
            break;
          case LoadState.empty:
            body = Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('No businesses found.'),
                  const SizedBox(height: 12),
                  ElevatedButton(onPressed: () => prov.load(forceRefresh: true), child: const Text('Retry')),
                ],
              ),
            );
            break;
          case LoadState.error:
            body = Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Error: ${prov.error ?? 'Unknown error'}'),
                  const SizedBox(height: 12),
                  ElevatedButton(onPressed: () => prov.load(forceRefresh: true), child: const Text('Retry')),
                ],
              ),
            );
            break;
          case LoadState.success:
          case LoadState.idle:
          default:
            final list = prov.businesses.where((b) {
              if (_query.trim().isEmpty) return true;
              final q = _query.toLowerCase();
              return b.name.toLowerCase().contains(q) || b.location.toLowerCase().contains(q);
            }).toList();

            body = ListView.builder(
              itemCount: list.length,
              itemBuilder: (context, idx) {
                final b = list[idx];
                return BusinessCard<Business>(
                  item: b,
                  title: (it) => it.name,
                  subtitle: (it) => it.location,
                  trailing: (it) => it.contact,
                  onTap: (it) {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => BusinessDetailPage(business: it)));
                  },
                );
              },
            );
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text('Businesses'),
            actions: [
              IconButton(
                icon: const Icon(Icons.refresh),
                onPressed: () => prov.load(forceRefresh: true),
              )
            ],
          ),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search by name or location'),
                  onChanged: (v) => setState(() => _query = v),
                ),
              ),
              Expanded(child: body),
            ],
          ),
        );
      },
    );
  }
}