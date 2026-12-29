import 'package:another_stepper_plus/another_stepper_plus.dart';
import 'package:material_ui/material_ui.dart';

class _Status {
  const _Status(this.title, this.detail, this.time, this.icon);

  final String title;
  final String detail;
  final String time;
  final IconData icon;
}

const _statuses = [
  _Status(
    'Order received',
    'The shop confirmed your order',
    'Mon 12 May, 09:14',
    Icons.receipt_long,
  ),
  _Status(
    'Packed',
    '2 items packed and labelled',
    'Mon 12 May, 13:40',
    Icons.inventory_2,
  ),
  _Status(
    'Picked up by courier',
    'Arrived at the central sorting hub',
    'Mon 12 May, 18:05',
    Icons.warehouse,
  ),
  _Status(
    'Out for delivery',
    'Alex is 4 stops away',
    'Tue 13 May, 10:22',
    Icons.local_shipping,
  ),
  _Status(
    'Delivered',
    'Handed to the recipient',
    'Tue 13 May, 11:05',
    Icons.home,
  ),
];

/// A parcel tracking screen built on a vertical [AnotherStepper].
///
/// The button stands in for status updates that would come from a server.
class DeliveryPage extends StatefulWidget {
  const DeliveryPage({super.key});

  @override
  State<DeliveryPage> createState() => _DeliveryPageState();
}

class _DeliveryPageState extends State<DeliveryPage> {
  int _current = 0;

  bool get _delivered => _current == _statuses.length - 1;

  void _update() {
    setState(() => _current = _delivered ? 0 : _current + 1);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final status = _statuses[_current];
    return Scaffold(
      appBar: AppBar(title: const Text('Track parcel')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card.filled(
            color: colors.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Parcel TH-4821-7730'),
                  const SizedBox(height: 4),
                  Text(
                    _delivered ? 'Delivered at 11:05' : 'Arriving Tue 13 May',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(status.detail),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Card.outlined(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: AnotherStepper(
                stepperDirection: Axis.vertical,
                activeIndex: _current,
                activeBarColor: colors.primary,
                inActiveBarColor: colors.outlineVariant,
                verticalGap: 16,
                iconHeight: 40,
                iconWidth: 40,
                stepperList: [
                  for (final (index, item) in _statuses.indexed)
                    _step(index, item, colors),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          const Card.outlined(
            child: ListTile(
              leading: Icon(Icons.location_on_outlined),
              title: Text('Delivery address'),
              subtitle: Text('128 Riverside Road, Apartment 5B'),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(16),
        child: FilledButton(
          onPressed: _update,
          child: Text(_delivered ? 'Start again' : 'Simulate next update'),
        ),
      ),
    );
  }

  StepperData _step(int index, _Status item, ColorScheme colors) {
    final reached = index <= _current;
    return StepperData(
      title: StepperText(
        item.title,
        textStyle: TextStyle(
          fontSize: 16,
          fontWeight: index == _current ? FontWeight.bold : FontWeight.w500,
          color: reached ? colors.onSurface : colors.outline,
        ),
      ),
      subtitle: StepperText(
        reached ? item.time : 'Pending',
        textStyle: TextStyle(
          fontSize: 13,
          color: reached ? colors.onSurfaceVariant : colors.outline,
        ),
      ),
      iconWidget: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: reached ? colors.primary : colors.surfaceContainerHighest,
        ),
        child: Icon(
          index < _current ? Icons.check : item.icon,
          size: 20,
          color: reached ? colors.onPrimary : colors.outline,
        ),
      ),
    );
  }
}
