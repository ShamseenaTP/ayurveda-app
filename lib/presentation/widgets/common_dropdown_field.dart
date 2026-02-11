import 'package:ayurvedha/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

class CommonDropdownField<T> extends StatelessWidget {
  final String label;
  final String? hintText;
  final T? value;
  final List<T> items;
  final ValueChanged<T?>? onChanged;
  final DropdownButtonBuilder? selectedItemBuilder;
  final Widget Function(T)? itemBuilder;
  final FormFieldValidator<T>? validator;
  final bool isDense;

  const CommonDropdownField({
    super.key,
    required this.label,
    this.hintText,
    this.value,
    required this.items,
    this.onChanged,
    this.selectedItemBuilder,
    this.itemBuilder,
    this.validator,
    this.isDense = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label.isNotEmpty) ...[
          Text(
            label,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
        ],
        DropdownButtonFormField<T>(
          value: value,
          hint: hintText != null
              ? Text(
                  hintText!,
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.iconColor.withOpacity(0.7),
                  ),
                )
              : null,
          items: items.map((T item) {
            return DropdownMenuItem<T>(
              value: item,
              child: itemBuilder != null
                  ? itemBuilder!(item)
                  : Text(item.toString(), style: const TextStyle(fontSize: 15)),
            );
          }).toList(),
          selectedItemBuilder: selectedItemBuilder,
          onChanged: onChanged,
          validator: validator,
          isExpanded: true,
          isDense: isDense,
          icon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: AppColors.iconColor,
            size: 24,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.iconColor.withOpacity(0.08),
            contentPadding: const EdgeInsets.symmetric(
              vertical: 12,
              horizontal: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: AppColors.iconColor.withOpacity(0.2),
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: AppColors.iconColor.withOpacity(0.5),
                width: 1.5,
              ),
            ),
            errorStyle: const TextStyle(
              color: Colors.redAccent,
              fontSize: 12,
              height: 1.2,
            ),
            errorMaxLines: 2,
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Colors.redAccent, width: 1.3),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Colors.redAccent, width: 1.6),
            ),
          ),
        ),
      ],
    );
  }
}
