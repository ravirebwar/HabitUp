import 'package:flutter/material.dart';
import '../services/advice_services.dart';

class AdviceScreen extends StatefulWidget {
  final int done;
  final int total;
  const AdviceScreen({super.key, required this.done, required this.total});

  @override
  State<AdviceScreen> createState() => _AdviceScreenState();
}

class _AdviceScreenState extends State<AdviceScreen> {
  final AdviceServices _service = AdviceServices();
  late Future<String> _future;

  @override
  void initState() {
    super.initState();
    _future = _service.fetchAdvice();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Advice of the day'),
      ),
      body: FutureBuilder<String>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final advice = snapshot.data ?? 'No advice today';
          return ListView(
            children: [
              ListTile(
                title: const Text('DONE Today'),
                trailing: Text('${widget.done} / ${widget.total}'),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.lightbulb),
                title: const Text('Advice'),
                subtitle: Text(advice),
              ),
            ],
          );
        },
      ),
    );
  }
}
