import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/backend/design_repository.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/localization/localization_service.dart';
import '../../../core/models/clothing_item.dart';
import '../../../core/widgets/design_photo.dart';
import '../../auth/presentation/auth_hub_screen.dart';
import '../../auth/providers/auth_provider.dart';
import '../../voting/providers/voting_provider.dart';

final myDesignsProvider = FutureProvider.autoDispose<List<ClothingItem>>((ref) {
  ref.watch(authProvider.select((u) => u.id));
  return ref.read(designRepositoryProvider).mine();
});

/// Submit your own design and follow how the community votes on it.
class CreateDesignScreen extends ConsumerStatefulWidget {
  const CreateDesignScreen({super.key});

  @override
  ConsumerState<CreateDesignScreen> createState() => _CreateDesignScreenState();
}

class _CreateDesignScreenState extends ConsumerState<CreateDesignScreen> {
  final _title = TextEditingController();
  final _description = TextEditingController();
  String _category = 'tshirt';
  Uint8List? _photo;
  bool _ownsIt = false;
  bool _sending = false;

  static const _categories = {
    'tshirt': 'tshirts',
    'hoodie': 'hoodies',
    'sweatshirt': 'sweatshirts',
    'jacket': 'jackets',
  };

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    super.dispose();
  }

  Future<void> _pick() async {
    final file = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxWidth: 720,
        maxHeight: 900,
        imageQuality: 68);
    if (file == null) return;
    final bytes = await file.readAsBytes();
    if (!mounted) return;
    if (bytes.length > DesignRepository.maxImageBytes) {
      _toast('photo_too_large');
      return;
    }
    setState(() => _photo = bytes);
  }

  void _toast(String key) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(ref.read(localeProvider.notifier).translate(key))));

  Future<void> _submit() async {
    final title = _title.text.trim();
    if (title.isEmpty || _photo == null || !_ownsIt) {
      _toast('create_missing');
      return;
    }
    setState(() => _sending = true);
    try {
      final name = ref.read(authProvider).username;
      await ref.read(designRepositoryProvider).submit(
            title: title,
            description: _description.text.trim(),
            category: _category,
            authorName: name.length > 30 ? name.substring(0, 30) : name,
            photo: _photo!,
          );
      if (!mounted) return;
      _title.clear();
      _description.clear();
      setState(() {
        _photo = null;
        _ownsIt = false;
      });
      ref.invalidate(myDesignsProvider);
      _toast('create_sent');
    } catch (_) {
      if (mounted) _toast('action_failed');
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(localeProvider);
    final loc = ref.read(localeProvider.notifier);
    final user = ref.watch(authProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          children: [
            Text(loc.translate('create_title'),
                style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: AppColors.textPrimary)),
            const SizedBox(height: 6),
            Text(loc.translate('create_subtitle'),
                style: const TextStyle(color: AppColors.textSecondary)),
            const SizedBox(height: 20),
            if (user.isGuest) ...[
              Text(loc.translate('create_needs_account'),
                  style: const TextStyle(color: AppColors.textSecondary)),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const AuthHubScreen())),
                child: Text(loc.translate('sign_in')),
              ),
            ] else ...[
              GestureDetector(
                onTap: _sending ? null : _pick,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Container(
                    height: 260,
                    color: AppColors.surfaceElevated,
                    child: _photo == null
                        ? Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.add_photo_alternate_outlined,
                                    size: 48, color: AppColors.cyberLime),
                                const SizedBox(height: 8),
                                Text(loc.translate('add_photo')),
                              ],
                            ),
                          )
                        : Image.memory(_photo!, fit: BoxFit.cover),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _title,
                maxLength: 80,
                decoration:
                    InputDecoration(hintText: loc.translate('design_name')),
              ),
              TextField(
                controller: _description,
                maxLength: 500,
                maxLines: 3,
                decoration:
                    InputDecoration(hintText: loc.translate('design_about')),
              ),
              Wrap(
                spacing: 8,
                children: [
                  for (final entry in _categories.entries)
                    ChoiceChip(
                      label: Text(loc.translate(entry.value)),
                      selected: _category == entry.key,
                      onSelected: (_) => setState(() => _category = entry.key),
                    ),
                ],
              ),
              CheckboxListTile(
                value: _ownsIt,
                onChanged: (v) => setState(() => _ownsIt = v ?? false),
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                title: Text(loc.translate('own_design'),
                    style: const TextStyle(fontSize: 13)),
              ),
              const SizedBox(height: 8),
              FilledButton(
                onPressed: _sending ? null : _submit,
                child: _sending
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2))
                    : Text(loc.translate('send_for_review')),
              ),
              const SizedBox(height: 28),
              Text(loc.translate('my_designs'),
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              ref.watch(myDesignsProvider).when(
                    loading: () => const Center(
                        child: CircularProgressIndicator(
                            color: AppColors.cyberLime)),
                    error: (_, _) => Text(loc.translate('action_failed')),
                    data: (designs) => Column(
                      children: [
                        if (designs.isEmpty)
                          Text(loc.translate('no_designs_yet'),
                              style: const TextStyle(
                                  color: AppColors.textSecondary)),
                        for (final d in designs)
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: DesignPhoto(d.image, width: 52, height: 52),
                            ),
                            title: Text(d.title),
                            subtitle: Text(d.status == 'approved'
                                ? '${d.approvalRate.round()}% · ${d.totalVotes} ${loc.translate('votes')}'
                                : loc.translate('status_${d.status}')),
                          ),
                      ],
                    ),
                  ),
            ],
          ],
        ),
      ),
    );
  }
}
