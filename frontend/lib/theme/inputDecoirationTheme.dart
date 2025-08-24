import 'package:flutter/material.dart';

final InputDecoration commonInputDecoration = InputDecoration(
  contentPadding: const EdgeInsets.all(27),
  labelText: '',
  enabledBorder: OutlineInputBorder(
    borderSide: BorderSide(
      color: Colors.black,
      width: 3,
    ),
    borderRadius: BorderRadius.circular(10),
  ),
  focusedBorder: OutlineInputBorder(
    borderSide: BorderSide(
      color: Colors.black,
      width: 3,
    ),
    borderRadius: BorderRadius.circular(10),
  ),
  border:  OutlineInputBorder(
    borderSide: BorderSide(
      color: Colors.black,
      width: 3,
    ),
    borderRadius: BorderRadius.circular(10),
  ),
  errorBorder: OutlineInputBorder(
    borderSide: BorderSide(color: Colors.red, width: 3),
    borderRadius: BorderRadius.circular(10),
  ),
   focusedErrorBorder: OutlineInputBorder(  // <-- Add this
    borderSide: BorderSide(color: Colors.red, width: 3),
    borderRadius: BorderRadius.circular(10),
  ),
);
