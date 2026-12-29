import 'package:flutter/material.dart';
import '../state/mealiva_state.dart';

class RequestsScreen extends StatefulWidget {
  const RequestsScreen({super.key, required this.state});

  final MealivaState state;

  @override
  State<RequestsScreen> createState() => _RequestsScreenState();
}

class _RequestsScreenState extends State<RequestsScreen> {
  bool _showIncoming = false;

  Color _statusBg(String status) {
    if (status == 'Pending') return const Color(0xFFFEF3C7);
    if (status == 'Declined' || status == 'Cancelled') {
      return const Color(0xFFFEE2E2);
    }
    return const Color(0xFFDCFCE7);
  }

  @override
  Widget build(BuildContext context) {
    final items = widget.state.requests
        .where((r) => r.isIncoming == _showIncoming)
        .toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Expanded(
              child: ChoiceChip(
                label: const Center(child: Text('My Requests')),
                selected: !_showIncoming,
                onSelected: (_) => setState(() => _showIncoming = false),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: ChoiceChip(
                label: const Center(child: Text('Incoming')),
                selected: _showIncoming,
                onSelected: (_) => setState(() => _showIncoming = true),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ...items.map(
          (req) => Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          req.mealTitle,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      Chip(
                        label: Text(
                          req.status,
                          style: const TextStyle(fontSize: 11),
                        ),
                        backgroundColor: _statusBg(req.status),
                        visualDensity: VisualDensity.compact,
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${req.partyLabel} • Pickup: ${req.pickupWindow}',
                    style: const TextStyle(
                      color: Color(0xFF6B7280),
                      fontSize: 13,
                    ),
                  ),
                  if (!req.isIncoming && req.status == 'Pending') ...[
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () {
                          widget.state.updateRequestStatus(req.id, 'Cancelled');
                          setState(() {});
                        },
                        child: const Text('Cancel Request'),
                      ),
                    ),
                  ],
                  if (!req.isIncoming && req.status == 'Accepted') ...[
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          widget.state.updateRequestStatus(req.id, 'Completed');
                          setState(() {});
                        },
                        child: const Text('Mark Picked Up'),
                      ),
                    ),
                  ],
                  if (req.isIncoming && req.status == 'Pending') ...[
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              widget.state.updateRequestStatus(req.id, 'Accepted');
                              setState(() {});
                            },
                            child: const Text('Accept'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFDC2626),
                            ),
                            onPressed: () {
                              widget.state.updateRequestStatus(req.id, 'Declined');
                              setState(() {});
                            },
                            child: const Text('Decline'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
