import 'dart:io';

import 'package:asif_codes_custom/Responsive/responsive_context_extensions.dart';
import 'package:asif_codes_custom/shared/widgets/custom_textfield.dart';
import 'package:asif_codes_custom/core/constants/app_strings.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';

Widget buildInfoField({
  required BuildContext context,
  required String label,
  required TextEditingController controller,
  required IconData icon,
  required bool isEditing,
}) {
  final theme = Theme.of(context);
  final colorScheme = theme.colorScheme;
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: TextStyle(
          fontSize: context.sp(14),
          fontWeight: FontWeight.w600,
          color: colorScheme.onSurface.withOpacity(0.7),
        ),
      ),
      SizedBox(height: context.h(8)),
      CustomTextFormField(
        enabled: isEditing,
        prefixIcon: Icon(icon, color: colorScheme.onSurface.withOpacity(0.7)),
        controller: controller,
      ),
    ],
  );
}

/// Phone field with country code/flag (like signup). When not editing, shows code + number read-only.
Widget buildPhoneFieldWithCountryCode({
  required BuildContext context,
  required String label,
  required TextEditingController controller,
  required bool isEditing,
  required String countryCode,
  required ValueChanged<String> onCountryCodeChanged,
}) {
  final theme = Theme.of(context);
  final colorScheme = theme.colorScheme;
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: TextStyle(
          fontSize: context.sp(14),
          fontWeight: FontWeight.w600,
          color: colorScheme.onSurface.withOpacity(0.7),
        ),
      ),
      SizedBox(height: context.h(8)),
      isEditing
          ? CustomTextFormField(
              enabled: true,
              prefixIcon: CountryCodePicker(
                onChanged: (CountryCode code) {
                  onCountryCodeChanged(code.dialCode ?? '+966');
                },
                initialSelection: countryCode == '+966'
                    ? 'SA'
                    : (countryCode == '+1' ? 'US' : 'SA'),
                favorite: const ['+966', 'SA', '+1', 'US'],
                showCountryOnly: false,
                showOnlyCountryWhenClosed: false,
                alignLeft: false,
                showFlag: true,
                showFlagDialog: true,
                padding: EdgeInsets.zero,
                textStyle: TextStyle(
                  fontSize: context.sp(14),
                  color: colorScheme.onSurface,
                ),
              ),
              controller: controller,
              hintText: AppStrings.phoneNumber,
              textInputType: TextInputType.phone,
            )
          : Container(
              padding: context.paddingSym(horizontal: 12, vertical: 14),
              decoration: BoxDecoration(
                color: colorScheme.surface.withOpacity(0.5),
                borderRadius: context.borderRadius(12),
                border: Border.all(
                  color: colorScheme.outline.withOpacity(0.15),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                      border: Border(
                        right: BorderSide(
                          color: colorScheme.outline.withOpacity(0.15),
                        ),
                      ),
                    ),
                    child: Text(
                      countryCode,
                      style: TextStyle(
                        fontSize: context.sp(14),
                        fontWeight: FontWeight.w600,
                        color: colorScheme.onSurface.withOpacity(0.7),
                      ),
                    ),
                  ),
                  SizedBox(width: context.w(8)),
                  Expanded(
                    child: Text(
                      controller.text.isEmpty ? '—' : controller.text,
                      style: TextStyle(
                        fontSize: context.sp(14),
                        color: colorScheme.onSurface.withOpacity(0.7),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    ],
  );
}

Widget buildInfoTextArea({
  required BuildContext context,
  required String label,
  required TextEditingController controller,
  required IconData icon,
  required bool isEditing,
}) {
  final theme = Theme.of(context);
  final colorScheme = theme.colorScheme;
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: TextStyle(
          fontSize: context.sp(14),
          fontWeight: FontWeight.w600,
          color: colorScheme.onSurface.withOpacity(0.7),
        ),
      ),
      SizedBox(height: context.h(8)),
      CustomTextFormField(
        enabled: isEditing,
        prefixIcon: Icon(icon, color: colorScheme.onSurface.withOpacity(0.7)),
        controller: controller,
        maxLines: 4,
      ),
    ],
  );
}

Widget _buildImageUploader({
  required BuildContext context,
  required String label,
  required File? image,
  required String? imageUrl,
  required VoidCallback? onTap,
}) {
  final theme = Theme.of(context);
  final colorScheme = theme.colorScheme;
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: TextStyle(
          fontSize: context.sp(14),
          fontWeight: FontWeight.w600,
          color: colorScheme.onSurface.withOpacity(0.7),
        ),
      ),
      SizedBox(height: context.h(8)),
      GestureDetector(
        onTap: onTap,
        child: Container(
          height: context.h(120),
          decoration: BoxDecoration(
            color: colorScheme.surface.withOpacity(0.5),
            borderRadius: context.borderRadius(12),
            border: Border.all(color: colorScheme.outline.withOpacity(0.15)),
          ),
          child: image != null
              ? ClipRRect(
                  borderRadius: context.borderRadius(12),
                  child: Image.file(image, fit: BoxFit.cover),
                )
              : imageUrl != null
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return _buildPlaceholder(context, label);
                    },
                  ),
                )
              : _buildPlaceholder(context, label),
        ),
      ),
    ],
  );
}

Widget _buildPlaceholder(BuildContext context, String label) {
  final theme = Theme.of(context);
  final colorScheme = theme.colorScheme;
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(
        label.contains('Logo')
            ? Icons.add_photo_alternate
            : Icons.add_to_photos,
        color: colorScheme.onSurface.withOpacity(0.7),
        size: context.sp(32),
      ),
      SizedBox(height: context.h(8)),
      Text(
        label.contains('Logo')
            ? AppStrings.uploadLogo
            : AppStrings.uploadBanner,
        style: TextStyle(
          fontSize: context.sp(12),
          color: colorScheme.onSurface.withOpacity(0.7),
        ),
      ),
    ],
  );
}

Widget _buildPlaceholderBanner(BuildContext context) {
  final theme = Theme.of(context);
  final colorScheme = theme.colorScheme;
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(
        Icons.add_photo_alternate_rounded,
        size: context.sp(32),
        color: colorScheme.onSurface.withOpacity(0.7),
      ),
      SizedBox(height: context.h(8)),
      Text(
        AppStrings.uploadBannerImage,
        style: TextStyle(
          color: colorScheme.onSurface.withOpacity(0.7),
          fontWeight: FontWeight.w500,
        ),
      ),
    ],
  );
}
