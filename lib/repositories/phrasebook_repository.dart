import 'package:rahhal/core/storage/prefs_store.dart';
import 'package:rahhal/models/phrase.dart';

abstract class PhrasebookRepository {
  List<Phrase> all();
  bool isSaved(String id);
  bool toggleSaved(String id);
}

class PhrasebookRepositoryImpl implements PhrasebookRepository {
  PhrasebookRepositoryImpl._internal() {
    _saved.addAll(PrefsStore().getStringList(_key));
  }
  static const _key = 'phrases.saved.v1';
  static final PhrasebookRepositoryImpl _instance =
      PhrasebookRepositoryImpl._internal();
  factory PhrasebookRepositoryImpl() => _instance;

  final Set<String> _saved = {};

  static const List<Phrase> _phrases = [
    Phrase('g1', PhraseCategory.greetings, 'Hello', 'مرحبا', 'marhaba'),
    Phrase('g2', PhraseCategory.greetings, 'Peace be upon you', 'السلام عليكم', 'as-salamu alaykum'),
    Phrase('g3', PhraseCategory.greetings, 'Good morning', 'صباح الخير', 'sabah al-khayr'),
    Phrase('g4', PhraseCategory.greetings, 'Good evening', 'مساء الخير', "masa' al-khayr"),
    Phrase('g5', PhraseCategory.greetings, 'Welcome', 'أهلا وسهلا', 'ahlan wa sahlan'),
    Phrase('g6', PhraseCategory.greetings, 'How are you?', 'كيف حالك؟', 'kayfa halak'),
    Phrase('g7', PhraseCategory.greetings, 'Thank you', 'شكرا', 'shukran'),
    Phrase('g8', PhraseCategory.greetings, "You're welcome", 'عفوا', 'afwan'),
    Phrase('g9', PhraseCategory.greetings, 'Please', 'من فضلك', 'min fadlak'),
    Phrase('g10', PhraseCategory.greetings, 'Goodbye', 'مع السلامة', "ma'a as-salama"),
    Phrase('t1', PhraseCategory.transport, 'Where is...?', 'أين ...؟', 'ayna'),
    Phrase('t2', PhraseCategory.transport, 'How much is the ticket?', 'كم سعر التذكرة؟', "kam si'r at-tadhkira"),
    Phrase('t3', PhraseCategory.transport, 'Please stop here', 'قف هنا من فضلك', 'qif huna min fadlak'),
    Phrase('t4', PhraseCategory.transport, 'To the airport', 'إلى المطار', 'ila al-matar'),
    Phrase('t5', PhraseCategory.transport, 'Left / Right / Straight', 'يسار / يمين / مباشرة', 'yasar / yamin / mubashara'),
    Phrase('s1', PhraseCategory.shopping, 'How much is this?', 'بكم هذا؟', 'bikam hadha'),
    Phrase('s2', PhraseCategory.shopping, 'Too expensive', 'غالي كثير', 'ghali kthir'),
    Phrase('s3', PhraseCategory.shopping, 'Is there a discount?', 'هل يوجد خصم؟', 'hal yujad khasm'),
    Phrase('s4', PhraseCategory.shopping, "I'll take it", 'سآخذه', "sa'akhudhuh"),
    Phrase('e1', PhraseCategory.emergency, 'Help!', 'النجدة', 'an-najda'),
    Phrase('e2', PhraseCategory.emergency, 'I need a doctor', 'أحتاج إلى طبيب', 'ahtaj ila tabib'),
    Phrase('e3', PhraseCategory.emergency, 'Call the police', 'اتصل بالشرطة', 'ittasil bish-shurta'),
    Phrase('e4', PhraseCategory.emergency, "I'm lost", 'أنا تائه', "ana ta'ih"),
    Phrase('e5', PhraseCategory.emergency, 'Hospital', 'مستشفى', 'mustashfa'),
  ];

  @override
  List<Phrase> all() => _phrases;

  @override
  bool isSaved(String id) => _saved.contains(id);

  @override
  bool toggleSaved(String id) {
    final removed = _saved.remove(id);
    if (!removed) _saved.add(id);
    PrefsStore().setStringList(_key, _saved.toList());
    return !removed;
  }
}
