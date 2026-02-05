import 'package:date_time_picker/date_time_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const App803());
}
class App803 extends StatelessWidget{
  const App803({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    home: HomePage(),);
}

class HomePage extends StatefulWidget{
  @override
  State<HomePage> createState() => HomePageState();
}

class HomePageState extends State<HomePage>{
  var varEmail = TextEditingController();
  var varPassword = TextEditingController();
  var varName = TextEditingController();
  String varStr = '';
@override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text("textField"),),
    body:  Center(
      child: SizedBox(
        width: 350,
        child: Column(
          children: [
            SizedBox(height: 30,),
            // Text("Email   :"),
            textFieldEmail(),
            SizedBox(height: 20,),
            // Text("Password  :"),
            textFieldPWD(),
            SizedBox(height: 20,),
            // Text("Name  :"),
            textFieldName(),
            SizedBox(height: 20,),
            DateTimePicker(
              type: DateTimePickerType.dateTimeSeparate,
              dateMask: 'd MMM, yyy',
              initialValue: DateTime.now().toString(),
              firstDate:  DateTime(2000),
              lastDate: DateTime(2100),
              icon: const Icon(Icons.event),
              dateLabelText: 'วันที่',
              timeHintText: 'เวลา',
              onChanged: (val) => print(val),
            ),
            SizedBox(height: 40,),
            // Text("String  :"),
            Text('$varStr'),
          ],
        ),
      ),
    ),
    floatingActionButton: FloatingActionButton(
      child: const Icon(Icons.pedal_bike, size: 30, color: Colors.red,),
      onPressed: (){print('ได้กดปุ่มเรียบร้อย');},
    ),
  );
  //1-------------------------------------------------------------------
  OutlineInputBorder outlinedBorder()=> const OutlineInputBorder(
    borderSide: BorderSide(
      color: Colors.grey,
      width: 2
    )
  );
  //2-------------------------------------------------------------------
  TextStyle textStyle()=> const TextStyle(
    color:  Colors.indigo,
    fontSize: 20,
    fontWeight: FontWeight.normal
  );
  //3-------------------------------------------------------------------
  Widget textFieldEmail()=>TextField(
    controller: varEmail,
    decoration: InputDecoration(
      border: outlinedBorder(),
      hintText: 'Email',
    ),
    keyboardType: TextInputType.emailAddress,
    style: textStyle(),
    onChanged: (text)=> updateText(),
    onSubmitted: null,
  );
  //4-------------------------------------------------------------------
  Widget textFieldPWD()=>TextField(
    controller: varPassword,
    obscureText: true,
    decoration: InputDecoration(
      border: outlinedBorder(),
      hintText: 'Password',
    ),
    keyboardType: TextInputType.text,
    style: textStyle(),
    onChanged: (text)=> updateText(),
    onSubmitted: null,
  );
  //5-------------------------------------------------------------------
  Widget textFieldName()=>TextField(
    controller: varName,
    decoration: InputDecoration(
      border: outlinedBorder(),
      hintText: 'Name',
    ),
    keyboardType: TextInputType.text,
    style: textStyle(),
    onChanged: (text)=> updateText(),
    onSubmitted: null,
  );
  //6-------------------------------------------------------------------
  void updateText()=> setState(() {
    varStr = 'Email : ${varEmail.value.text}\n';
    varStr += 'Password : ${varPassword.value.text}\n';
    varStr += 'Name : ${varName.value.text}\n';
  });
}