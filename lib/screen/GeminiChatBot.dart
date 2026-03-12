import 'dart:io';

import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:ai_chat_generate_image_translatelanguage/helper/global.dart';
import 'package:intl/intl.dart';
import '../model/GeminiModel.dart';
import 'package:flutter/services.dart';

class Geminichatbot extends StatefulWidget {
  const Geminichatbot({super.key});

  @override
  State<Geminichatbot> createState() => _GeminichatbotState();
}

class _GeminichatbotState extends State<Geminichatbot> {
  TextEditingController promptController = TextEditingController();
  final model = GenerativeModel(model: 'gemini-pro', apiKey: apiKey);
  final List<ModelMessage> prompt = [];
  bool isLoading = false;

  var _ScrollController = ScrollController();

  void scrollDown(){
    _ScrollController.animateTo(_ScrollController.position.maxScrollExtent ,
    duration: const Duration(milliseconds: 150 ) , curve: Curves.ease);
  }

  // For loading indicator

  Future<void> sendMessage() async {
    if (promptController.text.trim().isNotEmpty){
      final message = promptController.text;

      // Clear the input field and add the user's prompt to the chat
      setState(() {
        promptController.clear();
        FocusScope.of(context).unfocus();
        prompt.add(ModelMessage(isprompt: true, message: message, time: DateTime.now()));
        isLoading = true;
        // Show loading indicator
      });

      try {
        // Generate AI response
        final content = [Content.text(message)];
        final respond = await model.generateContent(content);

        // Add AI response to the chat
        setState(() {
          prompt.add(ModelMessage(isprompt: false, message: respond.text ?? "No response generated.", time: DateTime.now()));
        });
      } on SocketException catch (_) {
        // Handle network error
        setState(() {
          prompt.add(ModelMessage(isprompt: false, message: "Network error: Please check your internet connection.", time: DateTime.now()));
        });
        showCustomSnackBar(context, "Network Error", "Please check your internet connection.");
      }
      catch (e) {
        // Handle error case
        setState(() {
          prompt.add(ModelMessage(isprompt: false, message: "Error: Could not generate response.", time: DateTime.now()));
        });
      } finally {
        // Hide loading indicator
        setState(() {
          isLoading = false;
          scrollDown();
        });
      }
    }
    else{
      showCustomSnackBar(context, "Error", "Please write your question" , );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("AI ChatBot"),
      ),

      body: Padding(
        padding: const EdgeInsets.only(bottom: 40.0 , left: 10 , right: 10),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                physics: const BouncingScrollPhysics(),
                controller: _ScrollController,

                itemCount: prompt.length + (isLoading ? 1 : 0), // Add extra item for loading indicator
                itemBuilder: (context, index) {
                  if (index == prompt.length && isLoading) {
                    // Show loading indicator as the last item
                    return Align(
                        alignment: Alignment.centerLeft,
                        child: UserPrompt(isprompt: false, date:" ", message: "Bot is typing...").animate()
                    );
                  }
                  final message = prompt[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: UserPrompt(
                      isprompt: message.isprompt,
                      message: message.message,
                      date: DateFormat("hh:mm a").format(message.time),
                    ),
                  );
                },
              ),
            ),


            // User input and btn to generate results
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Container(
                    constraints:BoxConstraints(maxHeight:MediaQuery.sizeOf(context).height * 0.2 ) ,
                    child: TextField(
                      maxLines: null,
                      controller: promptController,
                      textAlign: TextAlign.start,
                      style: TextStyle(color: Colors.black, fontSize: 15),
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        hintText: "Ask me anything you want...",
                        hintStyle: TextStyle(
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 10,),

                GestureDetector(
                  onTap: () {
                    if (isLoading){
                      // Call this function when needed
                      showCustomSnackBar(
                        context,
                        "Error",
                        "Wait for generating this prompt completely",
                      );

                      // ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Wait for generating this prompt completely"))); // Show a confirmation
                    }
                    else{
                      sendMessage();
                    }
                  },
                  child: CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.blue,
                    child: Icon(
                      Icons.rocket_launch,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }


  // Handing the view of chat happened between the user and the chatbot
  Widget UserPrompt({
    required final bool isprompt,
    required String message,
    required String date,
  }) {
    return isprompt ? Row(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Container(

          constraints: BoxConstraints(maxWidth:MediaQuery.sizeOf(context).width * 0.8 ),
          padding: EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(20),
              topLeft: isprompt ? Radius.circular(20) : Radius.zero,
              topRight: isprompt ? Radius.zero : Radius.circular(20),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                message,
                style: TextStyle(
                  fontWeight: isprompt ? FontWeight.bold : FontWeight.normal,
                  fontSize: 15,
                  color: isprompt ? Colors.white : Colors.black,
                ),
              ),
              SizedBox(height: 5),
              Text(
                date,
                style: TextStyle(
                  fontSize: 13,
                  color: isprompt ? Colors.white70 : Colors.black54,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(width: 10,),

        CircleAvatar(
          radius: 20,
          child: Icon(Icons.person , color: Colors.blue, size: 30,),
        ),
      ],
    )
        :
    Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 20,
          backgroundImage: AssetImage("assets/images/fatiicon/chatbot.png" ),
        ),

        const SizedBox(width: 10,),

        Container(
          constraints: BoxConstraints(maxWidth:MediaQuery.sizeOf(context).width * 0.8 ),
          padding: EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Colors.grey.withOpacity(0.2),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(20),
              topLeft: isprompt ? Radius.circular(20) : Radius.zero,
              topRight: isprompt ? Radius.zero : Radius.circular(20),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(message ,
                  style: TextStyle(
                    fontSize: 15, // Increase the font size here
                  ),
              ),

              isLoading ? Row() : Row(
                children: [
                  Text(
                    date,
                    style: TextStyle(
                      fontSize: 13,
                      color: isprompt ? Colors.white70 : Colors.black54,
                    ),
                  ),

                  IconButton(onPressed: (){
                    copyAllMessages(message);
                  }, icon: Icon(Icons.copy_all , size: 20,))
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }


  // Allows user to copy the output generated
  void copyAllMessages(message) {
    String allMessages = message; // Concatenate all messages
    Clipboard.setData(ClipboardData(text: allMessages)); // Copy to clipboard
    // ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("All messages copied to clipboard!"))); // Show a confirmation
  }


  // snack bar for error
  // for displaying error if happended
  void showCustomSnackBar(BuildContext context, String title , String message) {
    Get.snackbar(title, message , backgroundColor: Colors.red.withOpacity(0.7) , colorText: Colors.white);

    // Optionally, remove the overlay after a delay
    Future.delayed(Duration(seconds: 3), () {
      ScaffoldMessenger.of(context).removeCurrentSnackBar();
    });
  }


}
