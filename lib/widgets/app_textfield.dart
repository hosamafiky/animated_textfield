import 'package:animated_textfield/painters/animated_border_painter.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppTextfield extends StatefulWidget {
  const AppTextfield({
    super.key,
    this.controller,
    this.label,
    this.focusedBorderColor,
    this.borderColor,
    this.borderWidth = 3.0,
    this.hintText,
    this.errorText,
    this.prefixIconSvg,
    this.hintStyle,
    this.style,
    this.labelStyle,
    this.fillColor,
    this.textAlign,
    this.hintTextDirection,
    this.textDirection,
    this.readOnly = false,
    this.isOptional = false,
    this.isMandatory = false,
    this.isBordered = true,
    this.debounceOnChanged = false,
    this.obscureText = false,
    this.showPasswordEye = false,
    this.focusNode,
    this.textInputAction = TextInputAction.next,
    this.obscuringCharacter = '•',
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
    this.inputFormatters = const [],
    this.suffixIcon,
    this.prefixIcon,
    this.suffix,
    this.prefix,
    this.outSuffixWidget,
    this.enableinteractiveSelection = true,
    this.keyboardType,
    this.contentPadding,
    this.validator,
    this.onChanged,
    this.onSaved,
    this.onFieldSubmitted,
    this.onTap,
  });

  final TextEditingController? controller;
  final String? label;
  final Color? focusedBorderColor, borderColor;
  final double borderWidth;
  final String? hintText, errorText, prefixIconSvg;
  final String obscuringCharacter;
  final TextStyle? hintStyle, style, labelStyle;
  final Color? fillColor;
  final TextAlign? textAlign;
  final TextDirection? hintTextDirection, textDirection;
  final bool readOnly, isOptional, isMandatory, isBordered, debounceOnChanged, obscureText, showPasswordEye;
  final FocusNode? focusNode;
  final AutovalidateMode autovalidateMode;
  final Widget? suffixIcon, prefixIcon, suffix, prefix, outSuffixWidget;
  final bool enableinteractiveSelection;
  final TextInputType? keyboardType;
  final TextInputAction textInputAction;
  final List<TextInputFormatter> inputFormatters;
  final EdgeInsetsGeometry? contentPadding;
  final String? Function(String?)? validator;
  final void Function(String?)? onChanged, onSaved, onFieldSubmitted;
  final void Function()? onTap;

  @override
  State<AppTextfield> createState() => _AppTextfieldState();
}

class _AppTextfieldState extends State<AppTextfield> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
  late final Animation<double> _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut)
    ..addListener(() {
      setState(() {});
    });

  late final FocusNode _focusNode = .new()
    ..addListener(() {
      if (_focusNode.hasFocus) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: AnimatedBorderPainter(
        progress: _animation.value,
        borderColor: widget.borderColor,
        borderWidth: widget.borderWidth,
        focusedBorderColor: widget.focusedBorderColor,
      ), // You can replace null with your AnimatedBorderPainter if needed
      child: TextFormField(
        controller: widget.controller,
        obscureText: widget.obscureText,
        obscuringCharacter: widget.obscuringCharacter,
        style: widget.style,
        readOnly: widget.readOnly,
        textAlign: widget.textAlign ?? TextAlign.start,
        textDirection: widget.textDirection,
        focusNode: widget.focusNode ?? _focusNode,
        keyboardType: widget.keyboardType,
        textInputAction: widget.textInputAction,
        autovalidateMode: widget.autovalidateMode,
        inputFormatters: widget.inputFormatters,
        validator: widget.validator,
        onChanged: widget.onChanged,
        onSaved: widget.onSaved,
        onFieldSubmitted: widget.onFieldSubmitted,
        onTap: widget.onTap,
        enableInteractiveSelection: widget.enableinteractiveSelection,
        onTapOutside: (_) => _focusNode.unfocus(),
        decoration: InputDecoration(
          contentPadding: widget.contentPadding ?? const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
          border: InputBorder.none,
          hintText: widget.hintText,
          hintStyle: widget.hintStyle,
          prefixIcon: widget.prefixIcon,
          suffixIcon: widget.suffixIcon,
          suffix: widget.suffix,
          prefix: widget.prefix,
          filled: widget.fillColor != null,
          fillColor: widget.fillColor,
          label: widget.label != null ? Text(widget.label!) : null,
        ),
      ),
    );
  }
}
