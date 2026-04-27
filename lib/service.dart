import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

Future<void> addstudent(
  String name,
  String gender,
  int age,
  int rollno,
  BuildContext context,
) async {
  await FirebaseFirestore.instance.collection("students").add({
    "name": name,
    "gender": gender,
    "age": age,
    "rollno": rollno,
  });
  ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text("Student added sucessfully")));
}

Stream<QuerySnapshot> getstudents() {
  return FirebaseFirestore.instance.collection("students").snapshots();
}

Future<void> deletestudent(String id, BuildContext context) async {
  await FirebaseFirestore.instance.collection("students").doc(id).delete();
  ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text("Removed sucessfully")));
}

Future<void> updatestudent(
  String id,
  String name,
  int age,
  int rollno,
  String gender,
  BuildContext context,
) async {
  await FirebaseFirestore.instance.collection("students").doc(id).update({
    "name": name,
    "gender": gender,
    "age": age,
    "rollno": rollno,
  });
  Navigator.pop(context);
  ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text("Updated Successfully")));
}
