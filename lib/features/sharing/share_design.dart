import 'package:share_plus/share_plus.dart';
import '../../core/localization/localization_service.dart';
import '../../core/models/clothing_item.dart';

Future<void> shareDesign(ClothingItem item, LocaleNotifier loc) =>
    Share.share('"${item.title}" · ${loc.translate('share_text')}');
