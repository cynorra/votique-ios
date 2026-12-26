enum AppLanguage {
  en,
  tr,
}

class AppStrings {
  AppStrings._();

  static const Map<String, Map<AppLanguage, String>> _localizedValues = {
    // General & Branding
    'app_name': {
      AppLanguage.en: 'Votique',
      AppLanguage.tr: 'Votique',
    },
    'app_tagline': {
      AppLanguage.en: 'Shape the Future of Fashion',
      AppLanguage.tr: 'Geleceğin Modasına Yön Ver',
    },
    'currency_symbol': {
      AppLanguage.en: '\$',
      AppLanguage.tr: '₺',
    },

    // Onboarding
    'onboarding_title_1': {
      AppLanguage.en: 'Shape the Fashion',
      AppLanguage.tr: 'Modaya Sen Karar Ver',
    },
    'onboarding_desc_1': {
      AppLanguage.en: 'Decide what fashion brands will produce before fabrics are cut.',
      AppLanguage.tr: 'Giyim markalarının ne üreteceğine ve basacağına sen karar ver.',
    },
    'onboarding_title_2': {
      AppLanguage.en: 'Vote with a Swipe',
      AppLanguage.tr: 'Tek Kaydırmayla Oyla',
    },
    'onboarding_desc_2': {
      AppLanguage.en: 'Swipe right if you’d buy it, swipe left to pass. Simple & instant.',
      AppLanguage.tr: 'Sağa kaydır alırım de, sola kaydır pas geç. Zahmetsiz ve hızlı.',
    },
    'onboarding_title_3': {
      AppLanguage.en: 'Earn Real Discounts',
      AppLanguage.tr: 'Net İndirimler Kazan',
    },
    'onboarding_desc_3': {
      AppLanguage.en: 'Convert voting points into exclusive brand coupons and pre-order access.',
      AppLanguage.tr: 'Topladığın puanları giyim markalarından gerçek indirim kuponlarına çevir.',
    },
    'skip': {
      AppLanguage.en: 'Skip',
      AppLanguage.tr: 'Atla',
    },
    'get_started': {
      AppLanguage.en: 'Get Started',
      AppLanguage.tr: 'Hemen Başla',
    },

    // Auth Hub
    'welcome_back': {
      AppLanguage.en: 'Welcome to Votique',
      AppLanguage.tr: 'Votique\'e Hoş Geldin',
    },
    'auth_subtitle': {
      AppLanguage.en: 'Join thousands shaping modern streetwear drops',
      AppLanguage.tr: 'Sokak modasına yön veren binlerce trendsetter\'a katıl',
    },
    'continue_google': {
      AppLanguage.en: 'Continue with Google',
      AppLanguage.tr: 'Google ile Devam Et',
    },
    'continue_apple': {
      AppLanguage.en: 'Continue with Apple',
      AppLanguage.tr: 'Apple ile Devam Et',
    },
    'browse_as_guest': {
      AppLanguage.en: 'Browse as Guest',
      AppLanguage.tr: 'Misafir Olarak Keşfet',
    },
    'login': {
      AppLanguage.en: 'Sign In',
      AppLanguage.tr: 'Giriş Yap',
    },
    'signup': {
      AppLanguage.en: 'Sign Up',
      AppLanguage.tr: 'Kayıt Ol',
    },
    'email': {
      AppLanguage.en: 'Email Address',
      AppLanguage.tr: 'E-posta Adresi',
    },
    'password': {
      AppLanguage.en: 'Password',
      AppLanguage.tr: 'Şifre',
    },
    'forgot_password': {
      AppLanguage.en: 'Forgot Password?',
      AppLanguage.tr: 'Şifremi Unuttum',
    },

    // Demographic Setup
    'demographic_title': {
      AppLanguage.en: 'Style & Fit Profile',
      AppLanguage.tr: 'Tarz & Kalıp Profili',
    },
    'demographic_subtitle': {
      AppLanguage.en: 'Complete your profile to earn +50 Points & personalized drops',
      AppLanguage.tr: 'Profilini tamamla, +50 Puan kazan ve sana özel ürünleri yakala',
    },
    'gender_label': {
      AppLanguage.en: 'Gender Preference',
      AppLanguage.tr: 'Cinsiyet Tercihi',
    },
    'gender_male': {
      AppLanguage.en: 'Men',
      AppLanguage.tr: 'Erkek',
    },
    'gender_female': {
      AppLanguage.en: 'Women',
      AppLanguage.tr: 'Kadın',
    },
    'gender_unisex': {
      AppLanguage.en: 'Unisex',
      AppLanguage.tr: 'Unisex',
    },
    'gender_prefer_not': {
      AppLanguage.en: 'Prefer not to say',
      AppLanguage.tr: 'Belirtmek İstemiyorum',
    },
    'age_label': {
      AppLanguage.en: 'Age Group',
      AppLanguage.tr: 'Yaş Grubu',
    },
    'style_label': {
      AppLanguage.en: 'Style Aesthetics (Select all that fit)',
      AppLanguage.tr: 'Giyim Tarzın (Birden fazla seçebilirsin)',
    },
    'fit_label': {
      AppLanguage.en: 'Preferred Cut & Fit',
      AppLanguage.tr: 'Kalıp Tercihi',
    },
    'save_and_earn': {
      AppLanguage.en: 'Save & Claim +50 Pts',
      AppLanguage.tr: 'Kaydet ve +50 Puan Kazan',
    },

    // Voting Deck
    'buy': {
      AppLanguage.en: 'BUY',
      AppLanguage.tr: 'ALIRIM',
    },
    'pass': {
      AppLanguage.en: 'PASS',
      AppLanguage.tr: 'PAS',
    },
    'undo': {
      AppLanguage.en: 'Undo',
      AppLanguage.tr: 'Geri Al',
    },
    'daily_quota': {
      AppLanguage.en: 'Daily Quota',
      AppLanguage.tr: 'Günlük Kota',
    },
    'pts': {
      AppLanguage.en: 'PTS',
      AppLanguage.tr: 'PUAN',
    },
    'all': {
      AppLanguage.en: 'All',
      AppLanguage.tr: 'Tümü',
    },
    'tshirts': {
      AppLanguage.en: 'T-Shirts',
      AppLanguage.tr: 'T-Shirt',
    },
    'hoodies': {
      AppLanguage.en: 'Hoodies',
      AppLanguage.tr: 'Hoodie',
    },
    'sweatshirts': {
      AppLanguage.en: 'Sweatshirts',
      AppLanguage.tr: 'Sweatshirt',
    },
    'jackets': {
      AppLanguage.en: 'Jackets',
      AppLanguage.tr: 'Ceket & Mont',
    },

    // Feedback Sheet
    'pass_feedback_title': {
      AppLanguage.en: 'Why did you pass?',
      AppLanguage.tr: 'Neden pas geçtin?',
    },
    'pass_feedback_subtitle': {
      AppLanguage.en: 'Help brands refine this drop and earn +2 bonus points',
      AppLanguage.tr: 'Markaya değerli geri bildirim ver ve +2 ekstra puan kazan',
    },
    'reason_expensive': {
      AppLanguage.en: 'Price Too High',
      AppLanguage.tr: 'Fiyatı Yüksek',
    },
    'reason_fit': {
      AppLanguage.en: 'Bad Cut & Fit',
      AppLanguage.tr: 'Kalıbı / Kesimi Kötü',
    },
    'reason_print': {
      AppLanguage.en: 'Colorway & Print',
      AppLanguage.tr: 'Rengi / Deseni Zayıf',
    },
    'reason_style': {
      AppLanguage.en: 'Not My Style',
      AppLanguage.tr: 'Benim Tarzım Değil',
    },
    'submit_feedback': {
      AppLanguage.en: 'Send (+2 Extra Points)',
      AppLanguage.tr: 'Gönder (+2 Ekstra Puan)',
    },

    // Anti-cheat & Quota
    'attention_check_title': {
      AppLanguage.en: 'Quick Vibe Check',
      AppLanguage.tr: 'Hızlı Dikkat Kontrolü',
    },
    'attention_check_desc': {
      AppLanguage.en: 'To maintain verified market analytics, what was the primary color of the item you just reviewed?',
      AppLanguage.tr: 'Pazar verisinin güvenilirliğini korumak için: Az önce oyladığın ürünün ana rengi neydi?',
    },
    'quota_reached_title': {
      AppLanguage.en: 'Daily Quota Reached!',
      AppLanguage.tr: 'Günün Modasını Belirledin!',
    },
    'quota_reached_desc': {
      AppLanguage.en: 'You earned maximum points for today (50/50). Points reset tomorrow at midnight. You can still vote for pure influence!',
      AppLanguage.tr: 'Bugünkü 50/50 puan kotanı doldurdun. Puan kazanımı yarın gece yenilenecek. Yine de zevkine oylamaya devam edebilirsin!',
    },
    'pool_empty_title': {
      AppLanguage.en: 'No More Drops Right Now',
      AppLanguage.tr: 'Oylanacak Yeni Kıyafet Kalmadı',
    },
    'pool_empty_desc': {
      AppLanguage.en: 'Partner brands are preparing fresh collections. Turn on notifications to catch the next drop first!',
      AppLanguage.tr: 'Partner markalarımızın yeni koleksiyonları hazırlanıyor. Yeni drop düştüğünde anında haberdar ol.',
    },
    'notify_me': {
      AppLanguage.en: 'Notify When Drops Arrive',
      AppLanguage.tr: 'Yeni Droplarda Bildir',
    },

    // Explore Screen
    'explore': {
      AppLanguage.en: 'Explore',
      AppLanguage.tr: 'Keşfet',
    },
    'top_voted': {
      AppLanguage.en: 'Top Voted This Week',
      AppLanguage.tr: 'Haftanın Trendleri',
    },
    'now_in_production': {
      AppLanguage.en: 'Now In Production',
      AppLanguage.tr: 'Üretime Geçenler',
    },
    'brand_hubs': {
      AppLanguage.en: 'Partner Brands',
      AppLanguage.tr: 'Partner Markalar',
    },
    'approval_rate': {
      AppLanguage.en: 'Approval Rate',
      AppLanguage.tr: 'Beğeni Oranı',
    },
    'votes_count': {
      AppLanguage.en: 'votes',
      AppLanguage.tr: 'oy',
    },
    'buy_in_store': {
      AppLanguage.en: 'Buy in Store',
      AppLanguage.tr: 'Mağazadan Satın Al',
    },

    // Rewards & Wallet
    'rewards': {
      AppLanguage.en: 'Rewards',
      AppLanguage.tr: 'Ödüller',
    },
    'my_wallet': {
      AppLanguage.en: 'My Wallet',
      AppLanguage.tr: 'Cüzdanım',
    },
    'available_points': {
      AppLanguage.en: 'Available Points',
      AppLanguage.tr: 'Mevcut Puanın',
    },
    'tier_bronze': {
      AppLanguage.en: 'Bronze Trendsetter',
      AppLanguage.tr: 'Bronz Trend Belirleyici',
    },
    'tier_silver': {
      AppLanguage.en: 'Silver Trendsetter',
      AppLanguage.tr: 'Gümüş Trend Belirleyici',
    },
    'tier_gold': {
      AppLanguage.en: 'Gold Trendsetter',
      AppLanguage.tr: 'Altın Trend Belirleyici',
    },
    'claim_coupon': {
      AppLanguage.en: 'Unlock Coupon',
      AppLanguage.tr: 'Kuponu Aç',
    },
    'points_needed': {
      AppLanguage.en: 'Points Needed',
      AppLanguage.tr: 'Gereken Puan',
    },
    'points_left': {
      AppLanguage.en: 'pts needed',
      AppLanguage.tr: 'puan kaldı',
    },
    'coupon_unlocked_success': {
      AppLanguage.en: 'Coupon Successfully Unlocked!',
      AppLanguage.tr: 'Kupon Başarıyla Açıldı!',
    },
    'copy_code': {
      AppLanguage.en: 'Copy Code',
      AppLanguage.tr: 'Kodu Kopyala',
    },
    'code_copied': {
      AppLanguage.en: 'Code copied to clipboard!',
      AppLanguage.tr: 'Kod panoya kopyalandı!',
    },
    'active_coupons': {
      AppLanguage.en: 'Active Coupons',
      AppLanguage.tr: 'Aktif Kuponlar',
    },
    'expired_coupons': {
      AppLanguage.en: 'Used & Expired',
      AppLanguage.tr: 'Kullanılmış & Süresi Dolanlar',
    },

    // Profile & Settings
    'profile': {
      AppLanguage.en: 'Profile',
      AppLanguage.tr: 'Profil',
    },
    'fashion_dna': {
      AppLanguage.en: 'Fashion DNA & Wrapped',
      AppLanguage.tr: 'Moda DNA & Özet Karnem',
    },
    'share_dna': {
      AppLanguage.en: 'Share My Taste',
      AppLanguage.tr: 'Zevkimi Paylaş',
    },
    'total_votes': {
      AppLanguage.en: 'Total Votes',
      AppLanguage.tr: 'Toplam Verilen Oy',
    },
    'drops_produced': {
      AppLanguage.en: 'Drops Produced',
      AppLanguage.tr: 'Üretime Girenler',
    },
    'market_accuracy': {
      AppLanguage.en: 'Market Accuracy',
      AppLanguage.tr: 'Pazar İsabet Oranı',
    },
    'voting_history': {
      AppLanguage.en: 'Voting History',
      AppLanguage.tr: 'Oylama Geçmişim',
    },
    'settings': {
      AppLanguage.en: 'Settings',
      AppLanguage.tr: 'Ayarlar',
    },
    'language': {
      AppLanguage.en: 'Language / Dil',
      AppLanguage.tr: 'Dil / Language',
    },
    'notifications': {
      AppLanguage.en: 'Notifications',
      AppLanguage.tr: 'Bildirimler',
    },
    'terms_privacy': {
      AppLanguage.en: 'Privacy & Terms (GDPR/KVKK)',
      AppLanguage.tr: 'Gizlilik & Sözleşme (KVKK/GDPR)',
    },
    'delete_account': {
      AppLanguage.en: 'Delete Account',
      AppLanguage.tr: 'Hesabı Sil',
    },
    'logout': {
      AppLanguage.en: 'Log Out',
      AppLanguage.tr: 'Çıkış Yap',
    },

    // Share Modal
    'share_title': {
      AppLanguage.en: 'Share & Earn +10 Pts',
      AppLanguage.tr: 'Paylaş & +10 Puan Kazan',
    },
    'share_subtitle': {
      AppLanguage.en: 'Friends who vote will earn you +25 Pts referral reward',
      AppLanguage.tr: 'Oylayan her arkadaşından +25 Puan referans ödülü kap',
    },
    'format_story': {
      AppLanguage.en: '9:16 Story (IG/TikTok)',
      AppLanguage.tr: '9:16 Story (IG/TikTok)',
    },
    'format_square': {
      AppLanguage.en: '1:1 Square (WhatsApp)',
      AppLanguage.tr: '1:1 Kare (WhatsApp)',
    },
    'theme_dark': {
      AppLanguage.en: 'Cyber Dark',
      AppLanguage.tr: 'Cyber Koyu',
    },
    'theme_light': {
      AppLanguage.en: 'Minimal Light',
      AppLanguage.tr: 'Minimal Açık',
    },
    'theme_acid': {
      AppLanguage.en: 'Acid Wash',
      AppLanguage.tr: 'Asit Yıkama',
    },
    'share_instagram': {
      AppLanguage.en: 'Instagram Story',
      AppLanguage.tr: 'Instagram Hikaye',
    },
    'share_whatsapp': {
      AppLanguage.en: 'WhatsApp Share',
      AppLanguage.tr: 'WhatsApp\'ta Paylaş',
    },
    'save_image': {
      AppLanguage.en: 'Save Image',
      AppLanguage.tr: 'Görseli Kaydet',
    },
    'copy_link': {
      AppLanguage.en: 'Copy Link',
      AppLanguage.tr: 'Linki Kopyala',
    },

    // Extended UI Keys (No Hardcoded Strings)
    'auth_missing_fields': {
      AppLanguage.en: 'Please enter email and password',
      AppLanguage.tr: 'Lütfen e-posta ve şifrenizi girin',
    },
    'auth_password_reset_sent': {
      AppLanguage.en: 'Password reset instructions sent!',
      AppLanguage.tr: 'Şifre sıfırlama talimatları gönderildi!',
    },
    'auth_or': {
      AppLanguage.en: 'OR',
      AppLanguage.tr: 'VEYA',
    },
    'demographic_points_badge': {
      AppLanguage.en: '+50 REWARD POINTS',
      AppLanguage.tr: '+50 ÖDÜL PUANI',
    },
    'demographic_points_awarded': {
      AppLanguage.en: '+50 Points added to your wallet! 🎯',
      AppLanguage.tr: '+50 Puan cüzdanına eklendi! 🎯',
    },
    'pass_feedback_success': {
      AppLanguage.en: '+2 Extra Points added to your wallet! 🎯',
      AppLanguage.tr: '+2 Ekstra Puan cüzdanına eklendi! 🎯',
    },
    'vote_free_influence': {
      AppLanguage.en: 'Vote for Free Influence',
      AppLanguage.tr: 'Etki İçin Oylamaya Devam Et',
    },
    'refresh_deck': {
      AppLanguage.en: 'Refresh Deck',
      AppLanguage.tr: 'Desteyi Yenile',
    },
    'undo_success': {
      AppLanguage.en: 'Last vote undone! ↩️',
      AppLanguage.tr: 'Son oyun geri alındı! ↩️',
    },
    'coupon_unlocked_ready': {
      AppLanguage.en: 'Coupon unlocked! Code is ready to use 🎟️',
      AppLanguage.tr: 'Kupon açıldı! Kod kullanıma hazır 🎟️',
    },
    'coupon_insufficient_points': {
      AppLanguage.en: 'Insufficient points to unlock this reward.',
      AppLanguage.tr: 'Bu ödülü açmak için puanın yetersiz.',
    },
    'terms_and_conditions': {
      AppLanguage.en: 'Terms & Conditions',
      AppLanguage.tr: 'Kullanım Koşulları',
    },
    'spend_pts_unlock': {
      AppLanguage.en: 'Spend {pts} Pts & Unlock Code',
      AppLanguage.tr: '{pts} Puan Harca & Kodu Aç',
    },
    'go_to_brand_store': {
      AppLanguage.en: 'Go to Brand Store',
      AppLanguage.tr: 'Marka Mağazasına Git',
    },
    'discount_code_label': {
      AppLanguage.en: 'DISCOUNT CODE',
      AppLanguage.tr: 'İNDİRİM KODU',
    },
    'status_ready_to_use': {
      AppLanguage.en: 'READY TO USE',
      AppLanguage.tr: 'KULLANIMA HAZIR',
    },
    'status_redeemed': {
      AppLanguage.en: 'REDEEMED',
      AppLanguage.tr: 'KULLANILDI',
    },
    'no_active_coupons': {
      AppLanguage.en: 'No active coupons yet',
      AppLanguage.tr: 'Henüz aktif kuponun yok',
    },
    'no_active_coupons_desc': {
      AppLanguage.en: 'Unlock exclusive brand discounts by voting on upcoming drops in the deck.',
      AppLanguage.tr: 'Destede yeni tasarımları oylayarak özel marka indirim kuponlarını aç.',
    },
    'no_used_coupons': {
      AppLanguage.en: 'No used coupons',
      AppLanguage.tr: 'Kullanılmış kupon bulunmuyor',
    },
    'tier_bronze_short': {
      AppLanguage.en: 'Bronze',
      AppLanguage.tr: 'Bronz',
    },
    'tier_silver_short': {
      AppLanguage.en: 'Silver (500)',
      AppLanguage.tr: 'Gümüş (500)',
    },
    'tier_gold_short': {
      AppLanguage.en: 'Gold (1500)',
      AppLanguage.tr: 'Altın (1500)',
    },
    'unlocked_view_code': {
      AppLanguage.en: 'Unlocked — View Code',
      AppLanguage.tr: 'Açıldı — Kodu Gör',
    },
    'category_all_perks': {
      AppLanguage.en: 'All Perks',
      AppLanguage.tr: 'Tüm Ödüller',
    },
    'category_discounts': {
      AppLanguage.en: '% Discounts',
      AppLanguage.tr: '% İndirimler',
    },
    'category_free_shipping': {
      AppLanguage.en: 'Free Shipping',
      AppLanguage.tr: 'Ücretsiz Kargo',
    },
    'category_gift_cards': {
      AppLanguage.en: 'Gift Cards',
      AppLanguage.tr: 'Hediye Kartları',
    },
    'share_link_copied': {
      AppLanguage.en: 'Link copied! +10 Points earned ⚡',
      AppLanguage.tr: 'Link kopyalandı! +10 Puan kazanıldı ⚡',
    },
    'share_shared_awarded': {
      AppLanguage.en: 'Shared! +10 Points awarded ⚡',
      AppLanguage.tr: 'Paylaşıldı! +10 Puan kazanıldı ⚡',
    },
    'format_story_short': {
      AppLanguage.en: 'IG Story',
      AppLanguage.tr: 'IG Story',
    },
    'format_square_short': {
      AppLanguage.en: 'WhatsApp',
      AppLanguage.tr: 'WhatsApp',
    },
    'clothing_card_take': {
      AppLanguage.en: 'TAKE?',
      AppLanguage.tr: 'ALINIR MI?',
    },
    'clothing_card_community_poll': {
      AppLanguage.en: 'COMMUNITY POLL',
      AppLanguage.tr: 'TOPLULUK ANKETİ',
    },
    'clothing_card_scan_vote': {
      AppLanguage.en: 'Scan to vote & earn +50 Pts',
      AppLanguage.tr: 'Oyla ve +50 Puan kazan',
    },
    'profile_dna_title_badge': {
      AppLanguage.en: 'DNA 2026',
      AppLanguage.tr: 'DNA 2026',
    },
    'profile_dna_validated': {
      AppLanguage.en: 'Taste validated by Cynorra',
      AppLanguage.tr: 'Cynorra tarafından onaylanmış stil',
    },
    'profile_dna_scan': {
      AppLanguage.en: 'Scan to compare your taste & get +50 Pts',
      AppLanguage.tr: 'Stilini karşılaştır ve +50 Puan kazan',
    },
    'community_demand_score': {
      AppLanguage.en: 'COMMUNITY DEMAND SCORE',
      AppLanguage.tr: 'TOPLULUK TALEP SKORU',
    },
    'technical_specifications': {
      AppLanguage.en: 'Technical Specifications',
      AppLanguage.tr: 'Teknik Özellikler',
    },
    'about_this_drop': {
      AppLanguage.en: 'About this Drop',
      AppLanguage.tr: 'Bu Tasarım Hakkında',
    },
    'status_in_production': {
      AppLanguage.en: 'IN PRODUCTION',
      AppLanguage.tr: 'ÜRETİMDE',
    },
    'status_demand_validation': {
      AppLanguage.en: 'DEMAND VALIDATION IN PROGRESS',
      AppLanguage.tr: 'TALEP DOĞRULAMASI DEVAM EDİYOR',
    },
    'follow_drop_updates': {
      AppLanguage.en: 'Follow Drop Updates',
      AppLanguage.tr: 'Gelişmeleri Takip Et',
    },
    'drop_notification_enabled': {
      AppLanguage.en: 'Notifications turned on for this drop!',
      AppLanguage.tr: 'Bu tasarım için bildirimler açıldı!',
    },
    'explore_subtitle': {
      AppLanguage.en: 'Community intelligence & factory pipelines',
      AppLanguage.tr: 'Topluluk zekası ve fabrika üretim hatları',
    },
    'tag_hot': {
      AppLanguage.en: 'HOT 🔥',
      AppLanguage.tr: 'SICAK 🔥',
    },
    'tag_factory_ready': {
      AppLanguage.en: 'FACTORY READY 🏭',
      AppLanguage.tr: 'ÜRETİME HAZIR 🏭',
    },
    'tag_verified': {
      AppLanguage.en: 'VERIFIED ⚡',
      AppLanguage.tr: 'ONAYLI ⚡',
    },
    'drops_count_label': {
      AppLanguage.en: 'Drops',
      AppLanguage.tr: 'Tasarım',
    },
    'dna_shared_points': {
      AppLanguage.en: 'Fashion DNA shared! +30 Points earned 🧬',
      AppLanguage.tr: "Moda DNA'sı paylaşıldı! +30 Puan kazanıldı 🧬",
    },
    'dna_share_ig': {
      AppLanguage.en: 'Share to Instagram Story (+30 Pts)',
      AppLanguage.tr: "Instagram Hikaye'de Paylaş (+30 Puan)",
    },
    'dna_share_wa': {
      AppLanguage.en: 'Share via WhatsApp & Messages',
      AppLanguage.tr: 'WhatsApp & Mesajlarda Paylaş',
    },
    'member_since': {
      AppLanguage.en: 'Member since Jan 2026',
      AppLanguage.tr: "Ocak 2026'dan beri üye",
    },
    'no_votes_desc': {
      AppLanguage.en: 'No votes recorded in this session yet.\nStart swiping on the deck to build your voting history!',
      AppLanguage.tr: 'Henüz bu oturumda kaydedilmiş oy yok.\nDestede kaydırarak oy geçmişini oluştur!',
    },
    'vote_bought': {
      AppLanguage.en: 'BOUGHT',
      AppLanguage.tr: 'ALIRIM',
    },
    'vote_passed': {
      AppLanguage.en: 'PASSED',
      AppLanguage.tr: 'PAS',
    },
    'dialog_ok': {
      AppLanguage.en: 'OK',
      AppLanguage.tr: 'Tamam',
    },
    'dialog_cancel': {
      AppLanguage.en: 'Cancel',
      AppLanguage.tr: 'Vazgeç',
    },
    'dialog_delete_account_confirm': {
      AppLanguage.en: 'Delete Account',
      AppLanguage.tr: 'Kalıcı Olarak Sil',
    },
    'dialog_delete_account_title': {
      AppLanguage.en: 'Delete Account?',
      AppLanguage.tr: 'Hesabı Silmek İstiyor musunuz?',
    },
    'dialog_delete_account_desc': {
      AppLanguage.en: 'All your earned points, unlocked coupons, and taste profile will be irreversibly erased in compliance with App Store guidelines.',
      AppLanguage.tr: 'Tüm kazanılmış puanlarınız, kuponlarınız ve stil profiliniz App Store yönergeleri gereği geri alınamaz biçimde silinecektir.',
    },
    'dialog_logout_title': {
      AppLanguage.en: 'Log Out?',
      AppLanguage.tr: 'Çıkış Yapılsın mı?',
    },
    'dialog_logout_desc': {
      AppLanguage.en: 'Are you sure you want to log out of Cynorra?',
      AppLanguage.tr: 'Cynorra hesabınızdan çıkış yapmak istediğinize emin misiniz?',
    },
    'dialog_privacy_title': {
      AppLanguage.en: 'Privacy Policy & KVKK',
      AppLanguage.tr: 'Gizlilik Sözleşmesi & KVKK',
    },
    'dialog_privacy_desc': {
      AppLanguage.en: 'Cynorra processes only aggregated fashion taste and vote feedback for streetwear production analytics. Your identity is fully pseudonymized and encrypted adhering strictly to GDPR and KVKK standards.',
      AppLanguage.tr: 'Cynorra, giyim üretimi analizleri için yalnızca toplu moda zevki ve oy verilerini işler. Kimliğiniz KVKK ve GDPR standartlarına uygun olarak tamamen anonimleştirilir ve şifrelenir.',
    },
    'test_notification_button': {
      AppLanguage.en: 'Send Test Drop Alert',
      AppLanguage.tr: 'Test Bildirimi Gönder',
    },
    'settings_pref_title': {
      AppLanguage.en: 'Update Style & Fit Preferences',
      AppLanguage.tr: 'Stil & Kalıp Tercihlerini Güncelle',
    },
    'settings_pref_desc': {
      AppLanguage.en: 'Personalize your voting feed',
      AppLanguage.tr: 'Kıyafet havuzunu kişiselleştir',
    },
    'settings_notif_desc': {
      AppLanguage.en: 'Alert when voted drops enter production',
      AppLanguage.tr: 'Droplar üretime girdiğinde bildir',
    },
    'settings_terms_desc': {
      AppLanguage.en: 'GDPR and Demand Forecasting Terms',
      AppLanguage.tr: 'KVKK ve Veri İşleme Koşulları',
    },
    'settings_test_notif': {
      AppLanguage.en: 'Send Test Drop Alert',
      AppLanguage.tr: 'Test Bildirimi Gönder',
    },
    'settings_test_notif_desc': {
      AppLanguage.en: 'Trigger immediate system & in-app drop notification',
      AppLanguage.tr: 'Anında sistem ve uygulama içi bildirim tetikle',
    },
    'test_notification_sent': {
      AppLanguage.en: 'Test notification sent! Check your notification center.',
      AppLanguage.tr: 'Test bildirimi gönderildi! Bildirim panelini kontrol edin.',
    },
    'language_en': {
      AppLanguage.en: 'English (USD \$)',
      AppLanguage.tr: 'English (USD \$)',
    },
    'next': {
      AppLanguage.en: 'Next',
      AppLanguage.tr: 'İleri',
    },
    'onboarding_tag_1': {
      AppLanguage.en: 'DEMAND VALIDATION',
      AppLanguage.tr: 'TALEP DOĞRULAMA',
    },
    'onboarding_tag_2': {
      AppLanguage.en: 'SWIPE TO VOTE',
      AppLanguage.tr: 'KAYDIR VE OYLA',
    },
    'onboarding_tag_3': {
      AppLanguage.en: 'REAL REWARDS & DROPS',
      AppLanguage.tr: 'GERÇEK ÖDÜLLER & DROPLAR',
    },
    'maintenance_title': {
      AppLanguage.en: 'Scheduled Maintenance',
      AppLanguage.tr: 'Sistem Bakımda',
    },
    'update_title': {
      AppLanguage.en: 'Critical Update Required',
      AppLanguage.tr: 'Zorunlu Güncelleme',
    },
    'maintenance_desc': {
      AppLanguage.en: 'We are upgrading our demand-validation infrastructure. Cynorra will return shortly with fresh streetwear drops.',
      AppLanguage.tr: 'Daha iyi bir deneyim ve yeni giyim dropları için sunucularımız kısa süreliğine bakımda. Lütfen birazdan tekrar dene.',
    },
    'update_desc': {
      AppLanguage.en: 'A mandatory update is required to continue voting on exclusive drops and redeeming coupon codes.',
      AppLanguage.tr: 'Cynorra’in en yeni sürümünde yeni oylama mekanikleri ve indirim kuponları var. Devam etmek için lütfen güncelle.',
    },
    'update_now': {
      AppLanguage.en: 'Update Now',
      AppLanguage.tr: 'Hemen Güncelle',
    },
    'watch_ad_bonus': {
      AppLanguage.en: 'Watch Ad for +25 Bonus Pts 🎁',
      AppLanguage.tr: 'Reklam İzle & +25 Bonus Puan 🎁',
    },
    'ad_not_ready': {
      AppLanguage.en: 'The ad is not ready yet, please try again shortly.',
      AppLanguage.tr: 'Reklam henüz hazır değil, biraz sonra tekrar dene.',
    },
    'ad_reward_success': {
      AppLanguage.en: '+25 Bonus points added to your wallet! 🎯',
      AppLanguage.tr: '+25 Bonus puan cüzdanına eklendi! 🎯',
    },
    'redirecting_store': {
      AppLanguage.en: 'Redirecting to App Store / Google Play...',
      AppLanguage.tr: 'Mağaza bağlantısı açılıyor...',
    },
    'language_tr': {
      AppLanguage.en: 'Türkçe (TRY ₺)',
      AppLanguage.tr: 'Türkçe (TRY ₺)',
    },
  };

  static const Map<String, Map<AppLanguage, String>> _extra = {
    'onboarding_desc_1': {AppLanguage.en: 'Creators share their clothing designs. You decide which ones people would really wear.', AppLanguage.tr: 'Tasarımcılar kıyafet tasarımlarını paylaşır. Hangisinin gerçekten giyileceğine sen karar verirsin.'},
    'onboarding_title_3': {AppLanguage.en: 'Share Your Own Design', AppLanguage.tr: 'Kendi Tasarımını Paylaş'},
    'onboarding_desc_3': {AppLanguage.en: 'Upload a photo of your design and see what the community thinks of it.', AppLanguage.tr: 'Tasarımının fotoğrafını yükle, topluluğun ne düşündüğünü gör.'},
    'onboarding_tag_1': {AppLanguage.en: 'COMMUNITY DESIGNS', AppLanguage.tr: 'TOPLULUK TASARIMLARI'},
    'onboarding_tag_3': {AppLanguage.en: 'YOUR DESIGN', AppLanguage.tr: 'SENİN TASARIMIN'},
    'share_text': {AppLanguage.en: 'Would you wear it? Vote on Votique.', AppLanguage.tr: 'Giyer miydin? Votique\u2019te oyla.'},
    'points': {AppLanguage.en: 'Points', AppLanguage.tr: 'Puan'},
    'dialog_delete_account_desc': {AppLanguage.en: 'Your account, your designs and your votes are permanently deleted.', AppLanguage.tr: 'Hesabın, tasarımların ve oyların kalıcı olarak silinir.'},
    'dialog_privacy_desc': {AppLanguage.en: 'Votique stores your sign-in details, the designs you submit and your votes. Ads are shown by Google AdMob. You can delete your account and data here at any time. Do not post content you do not own or that is offensive; it is removed and the account may be blocked.', AppLanguage.tr: 'Votique giriş bilgilerini, gönderdiğin tasarımları ve oylarını saklar. Reklamlar Google AdMob tarafından gösterilir. Hesabını ve verilerini buradan istediğin zaman silebilirsin. Sana ait olmayan veya rahatsız edici içerik paylaşma; kaldırılır ve hesap engellenebilir.'},
    'settings_terms_desc': {AppLanguage.en: 'Privacy and community rules', AppLanguage.tr: 'Gizlilik ve topluluk kuralları'},
    'auth_tagline': {AppLanguage.en: 'Vote on new clothing designs, or submit your own and see who wants it.', AppLanguage.tr: 'Yeni kıyafet tasarımlarını oyla ya da kendi tasarımını gönder, kimlerin istediğini gör.'},
    'privacy_policy': {AppLanguage.en: 'Privacy policy', AppLanguage.tr: 'Gizlilik politikası'},
    'contact_support': {AppLanguage.en: 'Contact support', AppLanguage.tr: 'Destek ile iletişim'},
    'ad_privacy': {AppLanguage.en: 'Ad privacy choices', AppLanguage.tr: 'Reklam gizlilik tercihleri'},
    'auth_terms': {AppLanguage.en: 'By continuing you agree not to post content you do not own or that is offensive.', AppLanguage.tr: 'Devam ederek sana ait olmayan veya rahatsız edici içerik paylaşmamayı kabul edersin.'},
    'continue_apple': {AppLanguage.en: 'Continue with Apple', AppLanguage.tr: 'Apple ile devam et'},
    'continue_google': {AppLanguage.en: 'Continue with Google', AppLanguage.tr: 'Google ile devam et'},
    'browse_as_guest': {AppLanguage.en: 'Vote as a guest', AppLanguage.tr: 'Misafir olarak oyla'},
    'sign_in': {AppLanguage.en: 'Sign in', AppLanguage.tr: 'Giriş yap'},
    'sign_in_failed': {AppLanguage.en: 'Sign-in did not finish.', AppLanguage.tr: 'Giriş tamamlanmadı.'},
    'create': {AppLanguage.en: 'Create', AppLanguage.tr: 'Yükle'},
    'create_title': {AppLanguage.en: 'Your design', AppLanguage.tr: 'Tasarımın'},
    'create_subtitle': {AppLanguage.en: 'Submit a photo of your design. It appears after review.', AppLanguage.tr: 'Tasarımının fotoğrafını gönder. İncelemeden sonra yayınlanır.'},
    'create_needs_account': {AppLanguage.en: 'Sign in to submit a design. Voting works as a guest.', AppLanguage.tr: 'Tasarım göndermek için giriş yap. Oylama misafir olarak da çalışır.'},
    'add_photo': {AppLanguage.en: 'Add a photo', AppLanguage.tr: 'Fotoğraf ekle'},
    'design_name': {AppLanguage.en: 'Name of the design', AppLanguage.tr: 'Tasarımın adı'},
    'design_about': {AppLanguage.en: 'What makes it special? (optional)', AppLanguage.tr: 'Onu özel yapan ne? (isteğe bağlı)'},
    'own_design': {AppLanguage.en: 'This is my own design or photo and I may share it.', AppLanguage.tr: 'Bu tasarım ve fotoğraf bana ait, paylaşma hakkım var.'},
    'send_for_review': {AppLanguage.en: 'Send for review', AppLanguage.tr: 'İncelemeye gönder'},
    'create_sent': {AppLanguage.en: 'Sent. It will appear once approved.', AppLanguage.tr: 'Gönderildi. Onaylanınca görünecek.'},
    'create_missing': {AppLanguage.en: 'Add a photo, a name and tick the box.', AppLanguage.tr: 'Fotoğraf ve ad ekle, kutuyu işaretle.'},
    'photo_too_large': {AppLanguage.en: 'This photo is too large.', AppLanguage.tr: 'Bu fotoğraf çok büyük.'},
    'my_designs': {AppLanguage.en: 'My designs', AppLanguage.tr: 'Tasarımlarım'},
    'no_designs_yet': {AppLanguage.en: 'No designs yet. Be the first to submit one.', AppLanguage.tr: 'Henüz tasarım yok. İlk gönderen sen ol.'},
    'votes': {AppLanguage.en: 'votes', AppLanguage.tr: 'oy'},
    'status_pending': {AppLanguage.en: 'Waiting for review', AppLanguage.tr: 'İnceleme bekliyor'},
    'status_rejected': {AppLanguage.en: 'Not approved', AppLanguage.tr: 'Onaylanmadı'},
    'report': {AppLanguage.en: 'Report', AppLanguage.tr: 'Şikayet et'},
    'report_offensive': {AppLanguage.en: 'Offensive or inappropriate', AppLanguage.tr: 'Rahatsız edici veya uygunsuz'},
    'report_stolen': {AppLanguage.en: 'Not their own design', AppLanguage.tr: 'Başkasının tasarımı'},
    'report_spam': {AppLanguage.en: 'Spam or advertising', AppLanguage.tr: 'Spam veya reklam'},
    'report_sent': {AppLanguage.en: 'Thanks, we will review it.', AppLanguage.tr: 'Teşekkürler, inceleyeceğiz.'},
    'block_creator': {AppLanguage.en: 'Block this creator', AppLanguage.tr: 'Bu tasarımcıyı engelle'},
    'creator_blocked': {AppLanguage.en: 'Creator blocked.', AppLanguage.tr: 'Tasarımcı engellendi.'},
    'action_failed': {AppLanguage.en: 'That did not work. Check your connection.', AppLanguage.tr: 'İşlem yapılamadı. Bağlantını kontrol et.'},
    'retry': {AppLanguage.en: 'Try again', AppLanguage.tr: 'Tekrar dene'},
    'attention_check_title': {AppLanguage.en: 'Quick check: which design did you just see?', AppLanguage.tr: 'Kısa kontrol: az önce hangi tasarımı gördün?'},
  };

  static String get(String key, AppLanguage lang) {
    final added = _extra[key]?[lang];
    if (added != null) return added;
    return _localizedValues[key]?[lang] ?? _localizedValues[key]?[AppLanguage.en] ?? key;
  }
}

