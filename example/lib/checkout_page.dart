import 'package:another_stepper_plus/another_stepper_plus.dart';
import 'package:material_ui/material_ui.dart';

const _stepTitles = ['Cart', 'Address', 'Payment', 'Review'];

const _payments = {
  'Credit card': Icons.credit_card,
  'Bank transfer': Icons.account_balance,
  'Cash on delivery': Icons.payments,
};

class _CartItem {
  _CartItem(this.name, this.price, this.quantity);

  final String name;
  final int price;
  int quantity;
}

/// A checkout flow driven by a horizontal [AnotherStepper].
class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _address = TextEditingController();
  final _cart = [
    _CartItem('Canvas backpack', 45, 1),
    _CartItem('Steel water bottle', 18, 2),
  ];

  int _step = 0;
  bool _placed = false;
  String _payment = _payments.keys.first;

  int get _total =>
      _cart.fold(0, (sum, item) => sum + item.price * item.quantity);

  @override
  void dispose() {
    _name.dispose();
    _address.dispose();
    super.dispose();
  }

  void _continue() {
    // Stay on the address step until the form is filled in.
    if (_step == 1 && !_formKey.currentState!.validate()) return;
    setState(() {
      if (_step < _stepTitles.length - 1) {
        _step++;
      } else {
        _placed = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          AnotherStepper(
            stepperDirection: Axis.horizontal,
            activeIndex: _step,
            activeBarColor: colors.primary,
            inActiveBarColor: colors.outlineVariant,
            iconHeight: 32,
            iconWidth: 32,
            stepperList: [
              for (final (index, title) in _stepTitles.indexed)
                StepperData(
                  title: StepperText(
                    title,
                    textStyle: TextStyle(
                      fontSize: 13,
                      fontWeight: index == _step ? FontWeight.bold : null,
                      color: index <= _step ? colors.primary : colors.outline,
                    ),
                  ),
                  iconWidget: _stepIcon(index, colors),
                ),
            ],
          ),
          const SizedBox(height: 24),
          if (_placed) _confirmation(colors) else _content(),
        ],
      ),
      bottomNavigationBar: _placed ? null : _bottomBar(),
    );
  }

  Widget _stepIcon(int index, ColorScheme colors) {
    final done = index < _step || _placed;
    final reached = index <= _step;
    return DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: reached ? colors.primary : colors.surfaceContainerHighest,
      ),
      child: Center(
        child: done
            ? Icon(Icons.check, size: 18, color: colors.onPrimary)
            : Text(
                '${index + 1}',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: reached ? colors.onPrimary : colors.outline,
                ),
              ),
      ),
    );
  }

  Widget _content() => switch (_step) {
    0 => _cartStep(),
    1 => _addressStep(),
    2 => _paymentStep(),
    _ => _reviewStep(),
  };

  Widget _cartStep() => Column(
    children: [
      for (final item in _cart)
        Card.outlined(
          child: ListTile(
            title: Text(item.name),
            subtitle: Text('\$${item.price}'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  tooltip: 'Remove one ${item.name}',
                  onPressed: item.quantity > 1
                      ? () => setState(() => item.quantity--)
                      : null,
                  icon: const Icon(Icons.remove),
                ),
                Text('${item.quantity}'),
                IconButton(
                  tooltip: 'Add one ${item.name}',
                  onPressed: () => setState(() => item.quantity++),
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
          ),
        ),
    ],
  );

  Widget _addressStep() {
    String? required(String? value) =>
        value == null || value.trim().isEmpty ? 'Required' : null;
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            controller: _name,
            validator: required,
            decoration: const InputDecoration(
              labelText: 'Full name',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _address,
            validator: required,
            maxLines: 2,
            decoration: const InputDecoration(
              labelText: 'Address',
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _paymentStep() => RadioGroup<String>(
    groupValue: _payment,
    onChanged: (value) => setState(() => _payment = value!),
    child: Column(
      children: [
        for (final MapEntry(key: name, value: icon) in _payments.entries)
          Card.outlined(
            clipBehavior: Clip.antiAlias,
            child: RadioListTile<String>(
              value: name,
              title: Text(name),
              secondary: Icon(icon),
            ),
          ),
      ],
    ),
  );

  Widget _reviewStep() => Card.outlined(
    child: Column(
      children: [
        for (final item in _cart)
          ListTile(
            title: Text('${item.quantity} × ${item.name}'),
            trailing: Text('\$${item.price * item.quantity}'),
          ),
        const Divider(height: 1),
        ListTile(
          leading: const Icon(Icons.location_on_outlined),
          title: Text(_name.text),
          subtitle: Text(_address.text),
        ),
        ListTile(leading: Icon(_payments[_payment]), title: Text(_payment)),
      ],
    ),
  );

  Widget _confirmation(ColorScheme colors) => Column(
    children: [
      Icon(Icons.check_circle, size: 72, color: colors.primary),
      const SizedBox(height: 16),
      const Text(
        'Order placed',
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 8),
      Text('Total \$$_total, paid by ${_payment.toLowerCase()}'),
    ],
  );

  Widget _bottomBar() => SafeArea(
    minimum: const EdgeInsets.all(16),
    child: Row(
      children: [
        Text(
          'Total \$$_total',
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const Spacer(),
        if (_step > 0)
          TextButton(
            onPressed: () => setState(() => _step--),
            child: const Text('Back'),
          ),
        const SizedBox(width: 8),
        FilledButton(
          onPressed: _continue,
          child: Text(
            _step == _stepTitles.length - 1 ? 'Place order' : 'Continue',
          ),
        ),
      ],
    ),
  );
}
