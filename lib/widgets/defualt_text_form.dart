import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:event_app/app_them.dart';
import 'package:event_app/providers/setiings_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class DefualtTextForm extends StatefulWidget {
  String hintText;
  TextEditingController? controller;
  void Function(String)? onChanged;
  String? prefixIconImageName;
  String? Function(String?)? volditer;
  bool isPassword;

  DefualtTextForm({
    required this.hintText,
    this.controller,
    this.onChanged,
    this.prefixIconImageName,
    this.volditer,
    this.isPassword = false,
  });

  @override
  State<DefualtTextForm> createState() => _DefualtTextFormState();
}

class _DefualtTextFormState extends State<DefualtTextForm> {
 late bool isObscur = widget.isPassword;
  @override
  Widget build(BuildContext context) {
  

    return TextFormField(
      controller: widget.controller,
      onChanged: widget.onChanged,
      style: Theme.of(context).textTheme.titleMedium,
      decoration: InputDecoration(
        hintText: widget.hintText,
        prefixIcon:
            widget.prefixIconImageName == null
                ? null
                : SvgPicture.asset(
                  'assets/icons/${widget.prefixIconImageName}.svg',
                  height: 24,
                  width: 24,
                  fit: BoxFit.scaleDown,
                ),

        suffixIcon:
            widget.isPassword
                ? IconButton(
                  onPressed: () {
                    isObscur = !isObscur;
                    setState(() {
                      
                    });
                  },
                  icon: Icon(isObscur  ? Icons.visibility_off : Icons.visibility, color: AppThem.black),
                )
                : null,
      ),
      validator: widget.volditer,
      obscureText: isObscur,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
    );
  }
}
