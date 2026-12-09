import 'package:flutter/material.dart';

import '../models/refill.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';

class AddRefillScreen extends StatefulWidget {
  final String unit;
  final Refill? initialRefill;

  const AddRefillScreen({super.key, required this.unit, this.initialRefill});

  @override
  State<AddRefillScreen> createState() => _AddRefillScreenState();
}

class _AddRefillScreenState extends State<AddRefillScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _litersController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _stationController = TextEditingController();
  DateTime _date = DateTime.now();

  @override
  void initState() {
    super.initState();
    final refill = widget.initialRefill;
    if (refill != null) {
      _date = refill.date;
      _litersController.text = refill.liters.toString();
      _priceController.text = refill.price.toString();
      _stationController.text = refill.station;
    }
  }

  @override
  void dispose() {
    _litersController.dispose();
    _priceController.dispose();
    _stationController.dispose();
    super.dispose();
  }

  String? _validateLiters(String? value) {
    final text = (value ?? '').trim().replaceAll(',', '.');
    if (text.isEmpty) return 'Please fill in the amount';
    final liters = double.tryParse(text);
    if (liters == null || liters <= 0) {
      return 'Amount must be a number bigger than 0';
    }
    return null;
  }

  String? _validatePrice(String? value) {
    final text = (value ?? '').trim();
    if (text.isEmpty) return 'Please fill in the price';
    final price = int.tryParse(text);
    if (price == null || price <= 0) {
      return 'Price must be a whole number bigger than 0';
    }
    return null;
  }

  String? _validateStation(String? value) {
    if ((value ?? '').trim().length > 50) {
      return 'Station name must be 50 characters or less';
    }
    return null;
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() => _date = picked);
    }
  }

  void _save() {
    // Runs every validator; shows the error under each wrong field.
    if (!_formKey.currentState!.validate()) return;

    final liters = double.parse(
      _litersController.text.trim().replaceAll(',', '.'),
    );
    final price = int.parse(_priceController.text.trim());
    final station = _stationController.text.trim();

    Navigator.pop(
      context,
      Refill(
        date: _date,
        liters: liters,
        price: price,
        station: station.isEmpty ? 'Unknown station' : station,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 72,
        title: Text(
          widget.initialRefill == null ? 'Add Refill' : 'Edit Refill',
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const _Label('Date'),
              Material(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(16),
                child: ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  leading: const Icon(Icons.calendar_today_outlined),
                  title: Text(longDate(_date)),
                  trailing: const Icon(Icons.edit_calendar),
                  onTap: _pickDate,
                ),
              ),
              const SizedBox(height: 20),
              _Label('Amount (${widget.unit})'),
              TextFormField(
                controller: _litersController,
                validator: _validateLiters,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  hintText: 'e.g. 3.5',
                  prefixIcon: Icon(Icons.local_gas_station_outlined),
                ),
              ),
              const SizedBox(height: 20),
              const _Label('Price (Rp)'),
              TextFormField(
                controller: _priceController,
                validator: _validatePrice,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  hintText: 'e.g. 35000',
                  prefixIcon: Icon(Icons.payments_outlined),
                ),
              ),
              const SizedBox(height: 20),
              const _Label('Gas station (optional)'),
              TextFormField(
                controller: _stationController,
                validator: _validateStation,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  hintText: 'e.g. Pertamina Jl. Sudirman',
                  prefixIcon: Icon(Icons.place_outlined),
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                height: 60,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.plum,
                    foregroundColor: AppColors.onDark,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    textStyle: AppTheme.buttonText(22),
                  ),
                  onPressed: _save,
                  child: Text(
                    widget.initialRefill == null
                        ? 'Save refill'
                        : 'Update refill',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Label extends StatelessWidget {
  final String text;

  const _Label(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 4),
      child: Text(
        text,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
      ),
    );
  }
}
