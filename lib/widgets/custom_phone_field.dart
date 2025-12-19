import 'package:flutter/material.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/services.dart';

class CustomPhoneField extends StatefulWidget {
  final Function(String) onChanged;
  final String initialValue;
  final bool enabled;

  const CustomPhoneField({
    Key? key,
    required this.onChanged,
    this.initialValue = '',
    this.enabled = true,
  }) : super(key: key);

  @override
  _CustomPhoneFieldState createState() => _CustomPhoneFieldState();
}

class _CustomPhoneFieldState extends State<CustomPhoneField> {
  String selectedCountryCode = "+44"; // Default UK
  String flagEmoji = "🇬🇧"; // Default UK flag
  final TextEditingController phoneController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _setInitialValue(widget.initialValue);
  }

  @override
  void didUpdateWidget(covariant CustomPhoneField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialValue != oldWidget.initialValue) {
      _setInitialValue(widget.initialValue);
    }
  }

  void _setInitialValue(String value) {
    if (value.isNotEmpty && value.startsWith('+')) {
      final regex = RegExp(r'^\+(\d{1,4})(.*)$');
      final match = regex.firstMatch(value);
      if (match != null) {
        final code = "+${match.group(1)}";
        final number = match.group(2)!.trim();

        setState(() {
          selectedCountryCode = code;
          phoneController.text = number;
          flagEmoji = _getFlagByPhoneCode(match.group(1)!);
        });
      }
    }
  }

  String _getFlagByPhoneCode(String phoneCode) {
    switch (phoneCode) {
      case '+92':
        return '🇵🇰'; // Pakistan
      case '+91':
        return '🇮🇳'; // India
      case '+44':
        return '🇬🇧'; // UK
      case '+1':
        return '🇺🇸'; // USA
      case '+971':
        return '🇦🇪'; // UAE
      default:
        return '🌍'; // Fallback
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              showCountryPicker(
                context: context,
                showPhoneCode: true,
                onSelect: (Country country) {
                  setState(() {
                    selectedCountryCode = "+${country.phoneCode}";
                    flagEmoji = country.flagEmoji;
                  });
                  widget.onChanged("$selectedCountryCode${phoneController.text}");
                },
              );
            },
            child: Row(
              children: [
                Text(flagEmoji, style: TextStyle(fontSize: 24)),
                SizedBox(width: 8),
                Icon(Icons.arrow_drop_down),
              ],
            ),
          ),
          SizedBox(width: 12),
          Text(selectedCountryCode, style: TextStyle(fontSize: 16)),
          SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              inputFormatters: [
                LengthLimitingTextInputFormatter(11),
                FilteringTextInputFormatter.digitsOnly,
              ],
              enabled: widget.enabled,
              decoration: InputDecoration(
                border: InputBorder.none,
              ),
              onChanged: (value) {
                widget.onChanged("$selectedCountryCode$value");
              },
            ),

          ),
        ],
      ),
    );
  }
}
