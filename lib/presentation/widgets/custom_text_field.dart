import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_text_style.dart';

enum TextFieldType {
  text,
  email,
  password,
  phone,
  number,
  decimal,
  multiline,
  url,
  name,
  search,
}

class CustomTextField extends StatefulWidget {
  final String? label;
  final String? hintText;
  final TextEditingController? controller;
  final TextFieldType type;
  final IconData? prefixIcon;
  final Widget? suffix;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onTap;
  final bool enabled;
  final bool readOnly;
  final bool autofocus;
  final int? maxLength;
  final int? maxLines;
  final int? minLines;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;
  final List<TextInputFormatter>? inputFormatters;
  final String? errorText;
  final String? helperText;
  final EdgeInsetsGeometry? contentPadding;
  final Color? fillColor;
  final Color? borderColor;
  final double? borderRadius;

  const CustomTextField({
    super.key,
    this.label,
    this.hintText,
    this.controller,
    this.type = TextFieldType.text,
    this.prefixIcon,
    this.suffix,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.enabled = true,
    this.readOnly = false,
    this.autofocus = false,
    this.maxLength,
    this.maxLines,
    this.minLines,
    this.focusNode,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.none,
    this.inputFormatters,
    this.errorText,
    this.helperText,
    this.contentPadding,
    this.fillColor,
    this.borderColor,
    this.borderRadius,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _obscured = true;
  late FocusNode _focusNode;
  bool _ownsNode = false;
  bool _isFocused = false;
  String? _validationError;

  _TypeConfig get _config => _TypeConfig.of(widget.type);

  @override
  void initState() {
    super.initState();
    _ownsNode = widget.focusNode == null;
    _focusNode = widget.focusNode ?? FocusNode();
    _focusNode.addListener(_handleFocus);
    widget.controller?.addListener(_handleTextChange);
  }

  @override
  void didUpdateWidget(covariant CustomTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller?.removeListener(_handleTextChange);
      widget.controller?.addListener(_handleTextChange);
    }
    if (oldWidget.focusNode != widget.focusNode) {
      _focusNode.removeListener(_handleFocus);
      if (_ownsNode) _focusNode.dispose();
      _ownsNode = widget.focusNode == null;
      _focusNode = widget.focusNode ?? FocusNode();
      _focusNode.addListener(_handleFocus);
    }
  }

  @override
  void dispose() {
    _focusNode.removeListener(_handleFocus);
    widget.controller?.removeListener(_handleTextChange);
    if (_ownsNode) _focusNode.dispose();
    super.dispose();
  }

  void _handleFocus() => setState(() => _isFocused = _focusNode.hasFocus);
  void _handleTextChange() => setState(() {});

  // ─── Resolved properties ───

  bool get _isPassword => widget.type == TextFieldType.password;
  bool get _isMultiline => widget.type == TextFieldType.multiline;
  bool get _isSearch => widget.type == TextFieldType.search;

  String get _hint => widget.hintText ?? _config.hint;

  IconData? get _prefixIcon =>
      widget.prefixIcon ?? (_isMultiline ? null : _config.icon);

  TextInputType get _keyboardType => _config.keyboard;

  TextInputAction get _inputAction =>
      widget.textInputAction ?? _config.action;

  TextCapitalization get _capitalization =>
      widget.textCapitalization != TextCapitalization.none
          ? widget.textCapitalization
          : _config.capitalization;

  List<TextInputFormatter> get _formatters =>
      widget.inputFormatters ?? _config.formatters;

  int get _resolvedMaxLines =>
      _isPassword ? 1 : (widget.maxLines ?? (_isMultiline ? 4 : 1));

  int? get _resolvedMinLines {
    if (widget.minLines != null) return widget.minLines;
    if (_isMultiline && _resolvedMaxLines >= 3) return 3;
    return null;
  }

  Color get _borderColor {
    if (!widget.enabled) return AppColors.grey200;
    if (_activeError != null) return AppColors.error;
    if (_isFocused) return AppColors.primary;
    return widget.borderColor ?? AppColors.grey200;
  }

  String? get _activeError => widget.errorText ?? _validationError;

  bool get _showClearButton =>
      _isSearch &&
      widget.controller != null &&
      widget.controller!.text.isNotEmpty;

  // ─── Build ───

  @override
  Widget build(BuildContext context) {
    final radius = widget.borderRadius?.r ?? 12.r;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label != null) ...[
          Text(
            widget.label!,
            style: AppTextStyle.labelLarge.copyWith(
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
              color: widget.enabled
                  ? AppColors.textPrimary
                  : AppColors.grey400,
            ),
          ),
          SizedBox(height: 8.h),
        ],
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: widget.enabled
                ? (widget.fillColor ?? AppColors.grey50)
                : AppColors.grey100,
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(
              color: _borderColor,
              width: _isFocused ? 1.5 : 1,
            ),
          ),
          child: TextFormField(
            controller: widget.controller,
            focusNode: _focusNode,
            obscureText: _isPassword && _obscured,
            keyboardType: _keyboardType,
            textInputAction: _inputAction,
            textCapitalization: _capitalization,
            inputFormatters: _formatters,
            maxLength: widget.maxLength,
            maxLines: _resolvedMaxLines,
            minLines: _resolvedMinLines,
            enabled: widget.enabled,
            readOnly: widget.readOnly,
            autofocus: widget.autofocus,
            onChanged: widget.onChanged,
            onFieldSubmitted: widget.onSubmitted,
            onTap: widget.onTap,
            validator: widget.validator != null
                ? (value) {
                    final error = widget.validator!(value);
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      if (mounted && _validationError != error) {
                        setState(() => _validationError = error);
                      }
                    });
                    return error;
                  }
                : null,
            style: AppTextStyle.bodyMedium.copyWith(
              color: widget.enabled
                  ? AppColors.textPrimary
                  : AppColors.grey400,
              fontSize: 14.sp,
            ),
            decoration: InputDecoration(
              hintText: _hint,
              hintStyle: AppTextStyle.bodyMedium.copyWith(
                color: AppColors.grey400,
                fontSize: 14.sp,
              ),
              counterText: '',
              prefixIcon: _buildPrefixIcon(),
              prefixIconConstraints:
                  _prefixIcon != null ? BoxConstraints(minWidth: 44.w) : null,
              suffixIcon: _buildSuffixIcon(),
              suffixIconConstraints: BoxConstraints(minWidth: 44.w),
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              errorBorder: InputBorder.none,
              focusedErrorBorder: InputBorder.none,
              disabledBorder: InputBorder.none,
              contentPadding: widget.contentPadding ??
                  EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
              errorStyle: const TextStyle(height: 0, fontSize: 0),
            ),
          ),
        ),
        if (_activeError != null) ...[
          SizedBox(height: 6.h),
          Row(
            children: [
              Icon(Icons.error_outline_rounded,
                  size: 14.sp, color: AppColors.error),
              SizedBox(width: 4.w),
              Expanded(
                child: Text(
                  _activeError!,
                  style: AppTextStyle.caption.copyWith(
                    color: AppColors.error,
                    fontSize: 11.sp,
                  ),
                ),
              ),
            ],
          ),
        ] else if (widget.helperText != null) ...[
          SizedBox(height: 6.h),
          Text(
            widget.helperText!,
            style: AppTextStyle.caption.copyWith(
              color: AppColors.grey400,
              fontSize: 11.sp,
            ),
          ),
        ],
      ],
    );
  }

  Widget? _buildPrefixIcon() {
    if (_prefixIcon == null) return null;
    return Padding(
      padding: EdgeInsets.only(left: 14.w, right: 10.w),
      child: Icon(
        _prefixIcon,
        color: _isFocused ? AppColors.primary : AppColors.grey400,
        size: 20.sp,
      ),
    );
  }

  Widget? _buildSuffixIcon() {
    if (widget.suffix != null) {
      return Padding(
        padding: EdgeInsets.only(right: 14.w),
        child: widget.suffix,
      );
    }

    if (_isPassword) {
      return GestureDetector(
        onTap: () => setState(() => _obscured = !_obscured),
        child: Padding(
          padding: EdgeInsets.only(right: 14.w),
          child: Icon(
            _obscured
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
            color: AppColors.grey400,
            size: 20.sp,
          ),
        ),
      );
    }

    if (_showClearButton) {
      return GestureDetector(
        onTap: () {
          widget.controller!.clear();
          widget.onChanged?.call('');
        },
        child: Padding(
          padding: EdgeInsets.only(right: 14.w),
          child: Icon(
            Icons.close_rounded,
            color: AppColors.grey400,
            size: 18.sp,
          ),
        ),
      );
    }

    return null;
  }
}

// ─── Per-type configuration ───

class _TypeConfig {
  final TextInputType keyboard;
  final TextInputAction action;
  final TextCapitalization capitalization;
  final IconData? icon;
  final String hint;
  final List<TextInputFormatter> formatters;

  const _TypeConfig({
    required this.keyboard,
    this.action = TextInputAction.next,
    this.capitalization = TextCapitalization.none,
    this.icon,
    this.hint = 'Enter text',
    this.formatters = const [],
  });

  static _TypeConfig of(TextFieldType type) {
    switch (type) {
      case TextFieldType.email:
        return _TypeConfig(
          keyboard: TextInputType.emailAddress,
          icon: Icons.email_outlined,
          hint: 'Enter email address',
        );
      case TextFieldType.password:
        return _TypeConfig(
          keyboard: TextInputType.visiblePassword,
          icon: Icons.lock_outlined,
          hint: '\u2022\u2022\u2022\u2022\u2022\u2022\u2022\u2022',
        );
      case TextFieldType.phone:
        return _TypeConfig(
          keyboard: TextInputType.phone,
          icon: Icons.phone_outlined,
          hint: 'Enter phone number',
          formatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(15),
          ],
        );
      case TextFieldType.number:
        return _TypeConfig(
          keyboard: TextInputType.number,
          icon: Icons.tag_rounded,
          hint: 'Enter number',
          formatters: [FilteringTextInputFormatter.digitsOnly],
        );
      case TextFieldType.decimal:
        return _TypeConfig(
          keyboard: const TextInputType.numberWithOptions(decimal: true),
          icon: Icons.tag_rounded,
          hint: '0.00',
          formatters: [
            FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
          ],
        );
      case TextFieldType.multiline:
        return _TypeConfig(
          keyboard: TextInputType.multiline,
          action: TextInputAction.newline,
          capitalization: TextCapitalization.sentences,
          hint: 'Type here...',
        );
      case TextFieldType.url:
        return _TypeConfig(
          keyboard: TextInputType.url,
          icon: Icons.link_rounded,
          hint: 'https://example.com',
        );
      case TextFieldType.name:
        return _TypeConfig(
          keyboard: TextInputType.name,
          capitalization: TextCapitalization.words,
          icon: Icons.person_outline_rounded,
          hint: 'Enter full name',
        );
      case TextFieldType.search:
        return _TypeConfig(
          keyboard: TextInputType.text,
          action: TextInputAction.search,
          icon: Icons.search_rounded,
          hint: 'Search...',
        );
      case TextFieldType.text:
        return _TypeConfig(
          keyboard: TextInputType.text,
          capitalization: TextCapitalization.sentences,
        );
    }
  }
}
