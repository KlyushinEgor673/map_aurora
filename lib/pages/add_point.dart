import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:image_picker_platform_interface/image_picker_platform_interface.dart';
import 'package:map/points.dart';
import 'package:provider/provider.dart';
import 'package:image_picker_aurora/image_picker_aurora.dart';

class AddPoint extends StatefulWidget {
  const AddPoint({super.key, required this.latitude, required this.longitude});
  final double latitude;
  final double longitude;

  @override
  State<AddPoint> createState() => _AddPointState();
}

class _AddPointState extends State<AddPoint> {
  Color _pickedColor = Colors.deepOrangeAccent;
  List imagesBytes = [];

  @override
  Widget build(BuildContext context) {
    Points points = context.watch<Points>();
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Expanded(child: ListView(
            children: [
              imagesBytes.isEmpty ? GestureDetector(
                child: AspectRatio(
                  aspectRatio: 3 / 4,
                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    // height: 500,
                    color: Colors.grey,
                  ),
                ),
                onTap: () async{
                  ImagePickerAurora picker = ImagePickerAurora();
                  List<XFile> images =  await picker.getMultiImage();
                  for (XFile image in images){
                    var bytes = await image.readAsBytes();
                    imagesBytes.add(bytes);
                  }
                  setState(() {
                    imagesBytes;
                  });
                },
              ) : Image.memory(imagesBytes[0]),
              Align(
                alignment: Alignment.topLeft,
                child: IconButton(onPressed: (){
                  showDatePicker(context: context, firstDate: DateTime(1900), lastDate: DateTime(DateTime.now().year));
                }, icon: const Icon(Icons.calendar_month)),
              ),
              Align(
                alignment: Alignment.bottomLeft,
                child: IconButton(onPressed: (){
                  showDialog(context: context, builder: (BuildContext context){
                    return AlertDialog(
                      content: SingleChildScrollView(
                        child: ColorPicker(pickerColor: _pickedColor, onColorChanged: (newColor){
                          setState(() {
                            _pickedColor = newColor;
                          });
                        }),
                      ),
                    );
                  });
                }, icon: Icon(Icons.brush, color: _pickedColor,)),
              ),
              const TextField(
                decoration: InputDecoration(
                  hintText: 'Описание'
                ),
                maxLines: null,
              )
            ],
          )),
          GestureDetector(
              child: Container(
                // margin: EdgeInsets.all(20),
                width: 300,
                height: 55,
                decoration: BoxDecoration(
                  color: Colors.deepOrangeAccent,
                  borderRadius: BorderRadius.circular(25)
                ),
                child: Center(child: Text('Сохранить')),
              ),
              onTap: () async {
                await points.addPoint(widget.latitude, widget.longitude);
                Navigator.pop(context);
              },
          ),
        ],
      ),
    );
  }
}