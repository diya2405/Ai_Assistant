import 'package:ai_chat_generate_image_translatelanguage/Controllers/TranslateController.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class LanguageSheet extends StatefulWidget {
  final TranslateController c;
  final RxString s;

  const LanguageSheet({super.key, required this.c, required this.s});

  @override
  State<LanguageSheet> createState() => _LanguageSheetState();
}

class _LanguageSheetState extends State<LanguageSheet> {
  final search = ''.obs;

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.sizeOf(context);


    return Container(
      padding: EdgeInsets.only(
          left: mq.width * 0.02, right: mq.width * 0.02, top: mq.height * 0.03),
      height: mq.height * 0.5,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(20),
          topLeft: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          TextField(
            // controller: _c.resultC,
            onChanged: (s) => search.value = s.toLowerCase(),
            onTapOutside: (e) => FocusScope.of(context).unfocus(),
            style: TextStyle(color: Colors.black, fontSize: 18),
            decoration: InputDecoration(
              prefixIcon: Icon(
                Icons.translate_rounded,
                color: Colors.blue,
              ),
              hintText: "Search Language...",
              hintStyle: TextStyle(fontSize: 16),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
          ),
          Expanded(
            child: Obx(
              () {
                final List<String> list = search.isEmpty ? widget.c.lang : widget.c.lang.where( (e) => e.toLowerCase().contains(search.value)).toList();
                return ListView.builder(
                  physics: BouncingScrollPhysics(),
                padding: EdgeInsets.only(top: mq.height * 0.02 , left: 6),
                itemCount: list.length,
                itemBuilder: (cnt, i) => InkWell(
                  onTap: (){
                    widget.s.value = list[i];
                    Get.back();
                  },
                  child: Padding(
                    padding: EdgeInsets.only(bottom: mq.height * 0.02),
                    child: Text(list[i]),
                  ),
                ),

              );
              },
            ),
          )
        ],
      ),
    );
  }
}
