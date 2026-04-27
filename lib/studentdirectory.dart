import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:student_directory_flutter/service.dart';

class Studentdirectorys extends StatefulWidget {
  const Studentdirectorys({super.key});

  @override
  State<Studentdirectorys> createState() => _StudentdirectorysState();
}

class _StudentdirectorysState extends State<Studentdirectorys> {
  TextEditingController namecontroller = TextEditingController();
  TextEditingController agecontroller = TextEditingController();
  TextEditingController rollnocontroller = TextEditingController();
  String? _selectGender;
  void editbox(DocumentSnapshot doc) {
    namecontroller.text = doc["name"].toString();
    agecontroller.text = doc["age"].toString();
    rollnocontroller.text = doc["rollno"].toString();
    _selectGender = doc["gender"] ?? "not specified";

    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.only(left: 25, right: 25),
          child: Column(
            children: [
              SizedBox(height: 10),
              Text(
                "Edit Student",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),
              TextField(
                controller: namecontroller,
                decoration: InputDecoration(
                  labelText: "Student Name",
                  labelStyle: TextStyle(color: Colors.pinkAccent),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.pinkAccent),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.pinkAccent),
                  ),
                  fillColor: Colors.white,
                ),
              ),

              SizedBox(height: 16),
              TextField(
                controller: agecontroller,
                decoration: InputDecoration(
                  labelText: "Student Age",
                  labelStyle: TextStyle(color: Colors.pinkAccent),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.pinkAccent),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.pinkAccent),
                  ),
                  fillColor: Colors.white,
                ),
              ),
              SizedBox(height: 16),
              TextField(
                controller: rollnocontroller,
                decoration: InputDecoration(
                  labelText: "Student Rollno",
                  labelStyle: TextStyle(color: Colors.pinkAccent),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.pinkAccent),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.pinkAccent),
                  ),
                  fillColor: Colors.white,
                ),
              ),
              SizedBox(height: 16),
              DropdownButtonFormField<String>(
                hint: Text(
                  "Choose Gender",
                  style: TextStyle(color: Colors.pinkAccent),
                ),
                value: _selectGender,
                items: ["Female", "Male", "Others"]
                    .map(
                      (e) => DropdownMenuItem(
                        value: e,
                        child: Text(
                          e,
                          style: TextStyle(color: Colors.pinkAccent),
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _selectGender = value;
                  });
                },
                decoration: InputDecoration(
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.pinkAccent),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.pinkAccent),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text("Cancel"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.pinkAccent,
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      final age = int.tryParse(agecontroller.text);
                      final rollno = int.tryParse(rollnocontroller.text);
                      updatestudent(
                        doc.id,
                        namecontroller.text,
                        age!,
                        rollno!,
                        _selectGender!,
                        context,
                      );
                    },
                    child: Text("Update"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.pinkAccent,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.pinkAccent,
        title: Center(child: Text("Student Directory")),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          namecontroller.clear();
          agecontroller.clear();
          rollnocontroller.clear();
          _selectGender = null;

          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: Text(
                  "Add Student",
                  style: TextStyle(color: Colors.pinkAccent),
                ),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(height: 20),
                    TextField(
                      controller: namecontroller,
                      decoration: InputDecoration(
                        labelText: "Student Name",
                        labelStyle: TextStyle(color: Colors.pinkAccent),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.pinkAccent),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.pinkAccent),
                        ),
                        fillColor: Colors.white,
                      ),
                    ),
                    SizedBox(height: 20),
                    TextField(
                      controller: agecontroller,
                      decoration: InputDecoration(
                        labelText: "Age",
                        labelStyle: TextStyle(color: Colors.pinkAccent),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.pinkAccent),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.pinkAccent),
                        ),
                        fillColor: Colors.white,
                      ),
                    ),
                    SizedBox(height: 20),
                    TextField(
                      controller: rollnocontroller,
                      decoration: InputDecoration(
                        labelText: "Roll no.",
                        labelStyle: TextStyle(color: Colors.pinkAccent),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.pinkAccent),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.pinkAccent),
                        ),
                        fillColor: Colors.white,
                      ),
                    ),
                    SizedBox(height: 20),
                    DropdownButtonFormField<String>(
                      hint: Text(
                        "Choose Gender",
                        style: TextStyle(color: Colors.pinkAccent),
                      ),
                      value: _selectGender,
                      items: ["Female", "Male", "Others"]
                          .map(
                            (e) => DropdownMenuItem(
                              value: e,
                              child: Text(
                                e,
                                style: TextStyle(color: Colors.pinkAccent),
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectGender = value;
                        });
                      },
                      decoration: InputDecoration(
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.pinkAccent),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.pinkAccent),
                        ),
                      ),
                    ),
                  ],
                ),
                actions: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text("Cancel"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.pinkAccent,
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      final age = int.tryParse(agecontroller.text);
                      final rollno = int.tryParse(rollnocontroller.text);
                      addstudent(
                        namecontroller.text,
                        _selectGender!,
                        age!,
                        rollno!,
                        context,
                      );
                    },
                    child: Text("Add"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.pinkAccent,
                    ),
                  ),
                ],
              );
            },
          );
        },
        backgroundColor: Colors.pinkAccent,
        child: Icon(Icons.add),
      ),
      body: StreamBuilder(
        stream: getstudents(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }
          final studentdata = snapshot.data!.docs;
          return ListView.builder(
            itemCount: studentdata.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text("${studentdata[index]["name"]}"),
                subtitle: Text(
                  "Gender:   ${studentdata[index]["gender"]}  |Age: ${studentdata[index]["age"]} |RollNo:\ ${studentdata[index]["rollno"]}",
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      onPressed: () {
                        editbox(studentdata[index]);
                      },
                      icon: Icon(Icons.edit),
                    ),
                    IconButton(
                      onPressed: () {
                        deletestudent(studentdata[index].id, context);
                      },
                      icon: Icon(Icons.delete),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
