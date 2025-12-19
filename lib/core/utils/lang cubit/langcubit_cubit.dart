
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:giftly/core/utils/lang%20cubit/langcubit_state.dart';
import 'package:giftly/core/utils/language%20cache%20helper.dart';
import 'package:giftly/core/utils/shared%20_pref.dart';
class LocaleCubit extends Cubit<ChangeLocaleState> {
  LocaleCubit() : super(ChangeLocaleState(locale: const Locale('en')));
  static LocaleCubit get(context) => BlocProvider.of(context);
  Future<void> getSavedLanguage() async {
    final String cachedLanguageCode =
    await LanguageCacheHelper().getCachedLanguageCode();
    emit(ChangeLocaleState(locale: Locale(cachedLanguageCode)));
  }
  Future<void> changeLanguage(String languageCode) async {
    await LanguageCacheHelper().cacheLanguageCode(languageCode);
    emit(ChangeLocaleState(locale: Locale(languageCode)));
    print('success lang $languageCode');
    PreferenceUtils.setString(SharedKeys.language, languageCode);
  }
}