import 'package:ai_chat_generate_image_translatelanguage/screen/GeminiChatBot.dart';
import 'package:ai_chat_generate_image_translatelanguage/screen/LanguageTranslator.dart';
import 'package:ai_chat_generate_image_translatelanguage/screen/aiImageGenerator.dart';
import 'package:flutter/cupertino.dart';

enum HomeType { aiChatBot, aiImage, aiTranslator }

extension MyHomeType on HomeType {
  String get title => switch (this) {
    HomeType.aiChatBot => "AI ChatBot",
    HomeType.aiImage => "AI Image Generator",
    HomeType.aiTranslator => "Language Translator",
  };

  String get lottie => switch (this) {
    HomeType.aiChatBot => "Hand_Waving_Robot.json",
    HomeType.aiImage => "ImageGenerator.json",
    HomeType.aiTranslator => "LanguageTranslator.json",
  };

  bool get leftAlign => switch (this) {
    HomeType.aiChatBot => true,
    HomeType.aiImage => false,
    HomeType.aiTranslator => true,
  };

  Object get pages => switch (this) {
    HomeType.aiChatBot => Geminichatbot(),
    HomeType.aiImage => AiImageGenerator(),
    HomeType.aiTranslator => Languagetranslator(),
  };
}
