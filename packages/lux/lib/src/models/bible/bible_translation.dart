import 'package:lux/i18n.dart';
import 'package:lux/src/models/audio_bible_source.dart';
import 'package:lux/src/models/bible/book_type.dart';
import 'package:lux/src/models/testament.dart';
import 'package:lux/src/utils/extensions/collection_extensions.dart';
import 'package:lux/src/utils/serialization_utils.dart';

enum BibleTranslation {
  // Dutch
  htb,
  nld1939,
  ov,
  sv,

  // English
  amp,
  asv,
  bsb,
  csb,
  kjv,
  msb,
  nasb95,
  niv11,
  nkjv,
  nlt,
  web,
  ylt,

  // French
  lsg,
  fob,
  martin1744,

  // German
  elb1905,
  hfa,
  lut1912,

  // Greek
  byz,
  lxx,
  statresgnt,
  tr,

  // Hebrew
  oshb,

  // Indonesian
  tsi,

  // Romanian
  ntr,

  // Russian
  nrt,
  synodal,

  // Spanish
  rvg,

  // Tagalog
  tglulb;

  String title() => multilineTitle().replaceAll('\n', '');

  String multilineTitle() => switch (this) {
    htb => 'HTB',
    nld1939 => 'NLD\n1939',
    ov => 'OV',
    sv => 'SV',
    amp => 'AMP',
    asv => 'ASV',
    bsb => 'BSB',
    csb => 'CSB',
    kjv => 'KJV',
    msb => 'MSB',
    nasb95 => 'NASB\n95',
    niv11 => 'NIV',
    nkjv => 'NKJV',
    nlt => 'NLT',
    web => 'WEB',
    ylt => 'YLT',
    lsg => 'LSG',
    fob => 'FOB',
    martin1744 => 'FMAR',
    elb1905 => 'ELB\n1905',
    hfa => 'HFA',
    lut1912 => 'LUT\n1912',
    byz => 'BYZ',
    lxx => 'LXX',
    statresgnt => 'SR',
    tr => 'TR',
    oshb => 'OSHB',
    tsi => 'TSI',
    ntr => 'NTR',
    nrt => 'NRT',
    synodal => 'SYNO',
    rvg => 'RVG',
    tglulb => 'ULB',
  };

  String fullName() => switch (this) {
    htb => 'Het Boek 2007',
    nld1939 => 'De Heilige Schrift, Petrus Canisiusvertaling, 1939',
    ov => 'OpenVertaling',
    sv => 'Statenvertaling',
    amp => 'Amplified Bible',
    asv => 'American Standard Version',
    bsb => 'Berean Standard Bible',
    csb => 'Christian Standard Bible',
    kjv => 'King James Version',
    msb => 'Majority Standard Bible',
    nasb95 => 'New American Standard Bible 1995',
    niv11 => 'New International Version 2011',
    nkjv => 'New King James Version',
    nlt => 'New Living Translation',
    web => 'World English Bible',
    ylt => 'Young\'s Literal Translation',
    lsg => 'Louis Segond 1910',
    fob => 'La Sainte Bible (Ostervald 1744)',
    martin1744 => 'Bible David Martin 1744',
    elb1905 => 'Unrevidierte Elberfelder 1905',
    hfa => 'Hoffnung für alle',
    lut1912 => 'Lutherbibel 1912',
    byz => 'Byzantine Textform 2005',
    lxx => 'Septuagint (Rahlfs)',
    statresgnt => 'Statistical Restoration Greek New Testament',
    tr => 'Textus Receptus (Stephens 1550)',
    oshb => 'Open Scriptures Hebrew Bible',
    tsi => 'Terjemahan Sederhana Indonesia',
    ntr => 'Noua Traducere Românească 2021',
    nrt => 'Новый русский перевод 2010',
    synodal => 'Синодальный перевод 1876',
    rvg => 'Reina Valera Gómez 2010',
    tglulb => 'Tagalog Unlocked Literal Bible',
  };

  String get publisher => switch (this) {
    htb || niv11 || hfa || ntr || nrt => 'Biblica',
    nld1939 => 'Het Spectrum',
    ov => 'William Carey Missions',
    sv => 'Staten-Generaal',
    amp || nasb95 => 'The Lockman Foundation',
    asv => 'Thomas Nelson & Sons',
    bsb || msb => 'Bible Hub',
    csb => 'Holman Bible Publishers',
    kjv => 'Cambridge University Press',
    nkjv => 'Thomas Nelson',
    nlt => 'Tyndale House Publishers',
    web => 'eBible.org',
    ylt => 'Robert Young',
    lsg => 'Louis Segond',
    fob => 'Jean-Frédéric Ostervald',
    martin1744 => 'David Martin',
    elb1905 => 'R. Brockhaus Verlag',
    lut1912 => 'Martin Luther',
    byz => 'Robinson & Pierpont',
    lxx => 'Deutsche Bibelgesellschaft',
    statresgnt => 'Center for New Testament Restoration',
    tr => 'Robert Estienne',
    oshb => 'Open Scriptures',
    tsi => 'Yayasan Alkitab Bahasa Kita',
    synodal => 'Святейший Синод',
    rvg => 'Humberto Gómez Caballero',
    tglulb => 'Door43 World Missions Community',
  };

  BibleTranslationSource get source => switch (this) {
    sv ||
    ov ||
    nld1939 ||
    bsb ||
    msb ||
    csb ||
    kjv ||
    asv ||
    web ||
    ylt ||
    lsg ||
    fob ||
    martin1744 ||
    elb1905 ||
    lut1912 ||
    lxx ||
    tr ||
    byz ||
    statresgnt ||
    oshb ||
    synodal ||
    rvg ||
    tglulb => .local,
    htb => .youVersion(75),
    nasb95 => .youVersion(100),
    amp => .youVersion(1588),
    niv11 => .youVersion(111),
    hfa => .youVersion(73),
    ntr => .youVersion(126),
    tsi => .youVersion(320),
    nrt => .youVersion(143),
    nlt || nkjv => .apiBible(),
  };

  BibleLanguage get bibleLanguage => switch (this) {
    sv || ov || nld1939 || htb => .dutch,
    bsb || msb || csb || nasb95 || amp || niv11 || nlt || nkjv || kjv || asv || web || ylt => .english,
    lsg || fob || martin1744 => .french,
    hfa || elb1905 || lut1912 => .german,
    lxx || tr || byz || statresgnt => .greek,
    oshb => .hebrew,
    tsi => .indonesian,
    ntr => .romanian,
    nrt || synodal => .russian,
    rvg => .spanish,
    tglulb => .tagalog,
  };

  String? get copyright => switch (this) {
    nasb95 =>
      'NEW AMERICAN STANDARD BIBLE®\nCopyright © 1960, 1962, 1963, 1968, 1971, 1972, 1973, 1975, 1977, 1995 by THE LOCKMAN FOUNDATION\nA Corporation Not for Profit\nLA HABRA, CA\nAll Rights Reserved\nhttp://www.lockman.org',
    amp =>
      'Amplified® Bible\nCopyright © 2015 by\nThe Lockman Foundation, La Habra, CA 90631\nAll rights reserved. http://www.lockman.org',
    niv11 =>
      'The Holy Bible, New International Version® NIV®\nCopyright © 1973, 1978, 1984, 2011 by Biblica, Inc.®\nUsed by Permission of Biblica, Inc.® All rights reserved worldwide.',
    csb =>
      'Scripture quotations marked CSB®, are taken from the Christian Standard Bible®,\nCopyright © 2017 by Holman Bible Publishers. Used by permission. Christian Standard\nBible®, and CSB® are federally registered trademarks of Holman Bible Publishers.',
    nlt =>
      'Holy Bible, New Living Translation, copyright © 1996, 2004, 2015 by Tyndale House Foundation. All rights reserved. Used by permission of Tyndale House Publishers, Carol Stream, Illinois 60188. All rights reserved.',
    nkjv => 'New King James Version®, Copyright© 1982, Thomas Nelson. All rights reserved.',
    nrt =>
      'Святая Библия, Новый русский перевод™ НРП™\n© Biblica, Inc., 2006, 2010, 2012, 2014, 2023\nИспользуется с разрешения. Все права защищены по всему миру.\nThe Holy Bible, New Russian Translation™ NRT™\nCopyright © 2006, 2010, 2012, 2014, 2023 by Biblica, Inc.\nUsed with permission. All rights reserved worldwide.',
    rvg => 'Copyright © 2004, 2010, 2023 Dr. Humberto Gómez Caballero',
    tsi => '©2014-2023 oleh Yayasan Alkitab Bahasa Kita dan Pioneer Bible Translators International',
    htb =>
      'Het Boek™\nCopyright © 1979, 1988, 1998, 2007 by Biblica, Inc.\nUsed by permission. All rights reserved worldwide.',
    hfa =>
      'Hoffnung für alle® (Hope for all)\nCopyright © 1983, 1996, 2002, 2015 by Biblica, Inc.®\nUsed by Permission of Biblica, Inc.® All rights reserved worldwide.',
    ntr =>
      'Biblia, Noua Traducere Românească™ NTR™\nCopyright © 2007, 2010, 2016, 2021 Biblica, Inc.\nFolosit cu permisiune. Toate drepturile sunt rezervate.\nThe Bible, New Romanian Translation™\nCopyright © 2007, 2010, 2016, 2021 by Biblica, Inc.\nUsed with permission. All rights reserved worldwide.',
    _ => null,
  };

  String? get audioCopyright => switch (this) {
    bsb =>
      'The Holy Bible, Berean Standard Audio Bible, BSB is produced in cooperation with Bible Hub, Discovery Bible, OpenBible.com, the Berean Bible Translation Committee, and Barry Hays. This audio narration of God\'s Word has been dedicated to the public domain.',
    kjv =>
      'King James Version (KJV) Audio Bible\nNarrated by David, from OpenBible.com. This recording has been dedicated to the public domain.',
    htb =>
      'Het Boek, Audio Edition Audio Copyright ℗ 2017 by Biblica, Inc.® Used by permission. All rights reserved worldwide.',
    nasb95 => 'NASB Audio Recording © 2007 by Dale McConachie',
    niv11 =>
      'The Listener’s Bible®: NIV® Edition\nAudio Copyright ℗ 2011 by Max McLean\nUsed by permission. All rights reserved worldwide.\nThe Holy Bible, New International Version® NIV®\nCopyright © 1973, 1978, 1984, 2011 by Biblica, Inc.®\nAll rights reserved worldwide.',
    hfa =>
      'Hoffnung für Alle® (Hope for All)\n© 1983,1996, 2002, 2009, 2015 by Biblica, Inc.®\nAll rights reserved worldwide.\nHoffnung für Alle® (Hope for All) is copyrighted and has been made available on the internet for your personal use only. Any other use including, but not limited to, copying or reposting on the internet is prohibited. These Scriptures may not be altered or modified in any form and must remain in their original context. These Scriptures may not be sold or otherwise offered for sale.\nThese Scriptures are not shareware and may not be duplicated.\nThese scriptures are not public domain.\nHoffnung für Alle®; is a registered trademark of\nBiblica, Inc.®. Used with permission.',
    ntr =>
      'Holy Bible, New Romanian Translation™, Audio Edition\nAudio Copyright ℗ 2023 by Biblica, Inc. and Davar Partners International\nHoly Bible, New Romanian Translation™, NTR™\nCopyright © 2007, 2010, 2016, 2021 by Biblica, Inc.',
    nrt =>
      'New Russian Translation, Audio Edition\nAudio Copyright ℗ 2013 by Biblica, Inc.®.\nUsed by permission. All rights reserved worldwide.\nСвятая Библия, Новый Русский Перевод\n© Biblica, Inc.®, 2006, 2010, 2012, 2014\nИспользуется с разрешения. Все права защищены по всему миру.\nHoly Bible, New Russian Translation\nCopyright © 2006, 2010, 2012, 2014 by Biblica, Inc.®\nUsed by permission. All rights reserved worldwide.\nThese Scriptures are copyrighted and have been made available on the internet for your personal use only. Any other use including, but not limited to, copying or reposting on the internet is prohibited. These Scriptures may not be altered or modified in any form and must remain in their original context. These Scriptures may not be sold or otherwise offered for sale.\nThese Scriptures are not shareware and may not be duplicated.\nThese scriptures are not public domain.',
    _ => null,
  };

  Testament? get testament => switch (this) {
    oshb || lxx => .oldTestament,
    tr || byz || statresgnt => .newTestament,
    _ => null,
  };

  DateTime? get expirationDate => switch (this) {
    csb => DateTime(2028, 8, 24),
    _ => null,
  };

  void throwIfLicenseExpired({DateTime? date}) {
    if (expirationDate case final expirationDate?) {
      final requestedAt = date ?? DateTime.now();
      final requestedDate = DateTime(requestedAt.year, requestedAt.month, requestedAt.day);
      if (requestedDate.isAfter(expirationDate)) {
        throw StateError('${title()} license expired on ${expirationDate.toIso8601String().split('T').first}');
      }
    }
  }

  bool get isRtl => this == oshb;

  List<BookType> get missingBooks => switch (this) {
    tsi => [.chronicles1, .chronicles2, .jeremiah, .ezekiel],
    _ => [],
  };

  bool containsBook(BookType book) => (testament == null || book.testament == testament) && !missingBooks.has(book);

  bool get isLocal => source == .local;
  bool get isOnline => !isLocal;

  String get onlineSourceName => switch (source) {
    YouVersionTranslationSource() => 'YouVersion Platform',
    ApiBibleTranslationSource() => 'API.Bible',
    _ => throw StateError('$this is not an online translation'),
  };

  bool get isStudy => this == bsb || this == kjv;
  AudioBibleSource? get audioSource => switch (this) {
    bsb || kjv => .hosted(),
    htb => .youVersion(stableId: 'v6-mIkj8V4Usjf0aioaP8g'),
    nasb95 => .youVersion(stableId: 'Wzc1ABLmtlBhrO6aeoNfWw'),
    niv11 => .youVersion(stableId: '86mZOMg-T43U6eRCwESNVQ'),
    hfa => .youVersion(stableId: 'leaonRj0mQKABHcGGGnA1w'),
    ntr => .youVersion(stableId: '1z0TWYho90Ylim5v8DhU7w'),
    nrt => .youVersion(stableId: 'hrrgLHtVZtbKzOh1F9VShQ'),
    _ => null,
  };

  bool get hasAudioBible => audioSource != null;

  bool get hasRedLetters => switch (this) {
    bsb || msb || kjv || web || nasb95 || amp || niv11 || csb || nlt || nkjv || ov || lsg => true,
    _ => false,
  };

  bool get hasNativeHeadings => switch (this) {
    bsb ||
    msb ||
    nasb95 ||
    amp ||
    niv11 ||
    csb ||
    nlt ||
    nkjv ||
    nrt ||
    martin1744 ||
    hfa ||
    ntr ||
    tsi ||
    ov ||
    lsg => true,
    _ => false,
  };

  bool get hasSyntheticHeadings => switch (this) {
    kjv || asv || web || ylt => true,
    _ => false,
  };

  bool get hasFootnotes => switch (this) {
    bsb || msb || kjv || nasb95 || amp || niv11 || csb || nlt || nkjv || asv || web || hfa || ntr || tsi || ov => true,
    _ => false,
  };

  bool get hasParagraphs => switch (this) {
    oshb || sv || ov || nrt || martin1744 || elb1905 || lut1912 || nld1939 || fob || synodal || tglulb || ylt => false,
    _ => true,
  };

  String getTestamentTitle() => switch (testament) {
    .oldTestament => t.testaments.oldOnly,
    .newTestament => t.testaments.newOnly,
    null => t.testaments.wholeBible,
  };

  String getTestamentDescription() => switch (testament) {
    .oldTestament => t.testaments.oldOnlyDescription,
    .newTestament => t.testaments.newOnlyDescription,
    null => t.testaments.wholeBibleDescription,
  };
}

sealed class BibleTranslationSource {
  static BibleTranslationSource local = LocalTranslationSource();
  factory BibleTranslationSource.youVersion(int bibleId) => YouVersionTranslationSource(bibleId);
  factory BibleTranslationSource.apiBible() => ApiBibleTranslationSource();

  const BibleTranslationSource();
}

class LocalTranslationSource implements BibleTranslationSource {}

class YouVersionTranslationSource implements BibleTranslationSource {
  final int bibleId;

  const YouVersionTranslationSource(this.bibleId);
}

class ApiBibleTranslationSource implements BibleTranslationSource {}

enum BibleLanguage {
  dutch,
  english,
  french,
  german,
  greek,
  hebrew,
  indonesian,
  romanian,
  russian,
  spanish,
  tagalog;

  String title() => switch (this) {
    dutch => t.languages.dutch,
    english => t.languages.english,
    french => t.languages.french,
    german => t.languages.german,
    greek => t.languages.greek,
    hebrew => t.languages.hebrew,
    indonesian => t.languages.indonesian,
    romanian => t.languages.romanian,
    russian => t.languages.russian,
    spanish => t.languages.spanish,
    tagalog => t.languages.tagalog,
  };
}

class KnownBibleTranslations extends KnownEnumList<BibleTranslation> {
  const KnownBibleTranslations() : super(BibleTranslation.values);
}
