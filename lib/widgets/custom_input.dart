import 'package:flutter/material.dart';
import '../utils/constants.dart';

class CustomInput extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String? hint;
  final String? Function(String?)? validator;
  final bool obscureText;
  final bool enabled;
  final TextInputType keyboardType;
  final IconData? prefixIcon;
  final VoidCallback? onTap;
  final int maxLines;

  const CustomInput({
    super.key,
    required this.controller,
    required this.label,
    this.hint,
    this.validator,
    this.obscureText = false,
    this.enabled = true,
    this.keyboardType = TextInputType.text,
    this.prefixIcon,
    this.onTap,
    this.maxLines = 1,
  });

  @override
  State<CustomInput> createState() => _CustomInputState();
}

class _CustomInputState extends State<CustomInput> {
  bool _isObscured = true;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _isObscured = widget.obscureText;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
        Text(
          widget.label,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            color: AppConfig.secondaryColor,
            fontWeight: FontWeight.w600,
          ),
        ),
        
        const SizedBox(height: AppConfig.paddingSmall),
        
        // Input Field
        Focus(
          onFocusChange: (hasFocus) {
            setState(() {
              _isFocused = hasFocus;
            });
          },
          child: TextFormField(
            controller: widget.controller,
            validator: widget.validator,
            obscureText: widget.obscureText && _isObscured,
            enabled: widget.enabled,
            keyboardType: widget.keyboardType,
            onTap: widget.onTap,
            maxLines: widget.maxLines,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppConfig.secondaryColor,
            ),
            decoration: InputDecoration(
              hintText: widget.hint,
              hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppConfig.secondaryColor.withOpacity(0.5),
              ),
              
              // Prefix Icon
              prefixIcon: widget.prefixIcon != null
                  ? Icon(
                      widget.prefixIcon,
                      color: _isFocused 
                          ? AppConfig.primaryColor 
                          : AppConfig.secondaryColor.withOpacity(0.5),
                    )
                  : null,
              
              // Suffix Icon (for password visibility toggle)
              suffixIcon: widget.obscureText
                  ? IconButton(
                      icon: Icon(
                        _isObscured ? Icons.visibility_off : Icons.visibility,
                        color: AppConfig.secondaryColor.withOpacity(0.7),
                      ),
                      onPressed: () {
                        setState(() {
                          _isObscured = !_isObscured;
                        });
                      },
                    )
                  : null,
              
              // Border styling
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppConfig.borderRadiusMedium),
                borderSide: BorderSide(
                  color: AppConfig.secondaryColor.withOpacity(0.2),
                ),
              ),
              
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppConfig.borderRadiusMedium),
                borderSide: BorderSide(
                  color: AppConfig.secondaryColor.withOpacity(0.2),
                ),
              ),
              
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppConfig.borderRadiusMedium),
                borderSide: const BorderSide(
                  color: AppConfig.primaryColor,
                  width: 2,
                ),
              ),
              
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppConfig.borderRadiusMedium),
                borderSide: const BorderSide(
                  color: AppConfig.errorColor,
                ),
              ),
              
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppConfig.borderRadiusMedium),
                borderSide: const BorderSide(
                  color: AppConfig.errorColor,
                  width: 2,
                ),
              ),
              
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppConfig.borderRadiusMedium),
                borderSide: BorderSide(
                  color: AppConfig.secondaryColor.withOpacity(0.1),
                ),
              ),
              
              // Fill color
              filled: true,
              fillColor: widget.enabled 
                  ? Colors.white 
                  : AppConfig.backgroundColor,
              
              // Content padding
              contentPadding: const EdgeInsets.symmetric(
                horizontal: AppConfig.paddingMedium,
                vertical: AppConfig.paddingMedium,
              ),
            ),
          ),
        ),
      ],
    );
  }
}