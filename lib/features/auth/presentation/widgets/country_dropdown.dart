import 'package:flutter/material.dart';
import 'package:country_picker/country_picker.dart';

class CountryCodePickerFormField extends StatefulWidget {
  final String? initialCode;
  final ValueChanged<String?> onChanged;

  const CountryCodePickerFormField({
    Key? key,
    this.initialCode,
    required this.onChanged,
  }) : super(key: key);

  @override
  State<CountryCodePickerFormField> createState() => _CountryCodePickerFormFieldState();
}

class _CountryCodePickerFormFieldState extends State<CountryCodePickerFormField> {
  Country? _selected;

  @override
  void initState() {
    super.initState();
    if (widget.initialCode != null) {
      _selected = Country.parse(widget.initialCode!);
    } else {
      _selected = Country.parse('US');
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        showCountryPicker(
          context: context,
          showPhoneCode: false,
          showSearch: true,
          onSelect: (Country country) {
            setState(() {
              _selected = country;
            });
            widget.onChanged(country.countryCode); // returns country code like 'US'
          },
        );
      },
      child: InputDecorator(
        decoration: InputDecoration(
          border: OutlineInputBorder(),
        ),
        child: Row(
          children: [
            if (_selected != null) ...[
              Text(_selected!.flagEmoji),
              const SizedBox(width: 8),
              Text(_selected!.countryCode),
            ],
          ],
        ),
      ),
    );
  }
}
