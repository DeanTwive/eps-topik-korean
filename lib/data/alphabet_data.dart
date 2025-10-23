import '../models/alphabet_item.dart';
import '../models/enums.dart';

final List<AlphabetItem> vowels = [
  AlphabetItem(koreanLetter: 'ㅏ', romanLetter: 'a', tagalogSyllabication: 'a'),
  AlphabetItem(koreanLetter: 'ㅐ', romanLetter: 'ae', tagalogSyllabication: 'ae'),
  AlphabetItem(koreanLetter: 'ㅑ', romanLetter: 'ya', tagalogSyllabication: 'ya'),
  AlphabetItem(koreanLetter: 'ㅒ', romanLetter: 'yae', tagalogSyllabication: 'yae'),
  AlphabetItem(koreanLetter: 'ㅓ', romanLetter: 'eo', tagalogSyllabication: 'eo'),
  AlphabetItem(koreanLetter: 'ㅔ', romanLetter: 'e', tagalogSyllabication: 'e'),
  AlphabetItem(koreanLetter: 'ㅕ', romanLetter: 'yeo', tagalogSyllabication: 'yeo'),
  AlphabetItem(koreanLetter: 'ㅖ', romanLetter: 'ye', tagalogSyllabication: 'ye'),
  AlphabetItem(koreanLetter: 'ㅗ', romanLetter: 'o', tagalogSyllabication: 'o'),
  AlphabetItem(koreanLetter: 'ㅘ', romanLetter: 'wa', tagalogSyllabication: 'wa'),
  AlphabetItem(koreanLetter: 'ㅙ', romanLetter: 'wae', tagalogSyllabication: 'wae'),
  AlphabetItem(koreanLetter: 'ㅚ', romanLetter: 'oe', tagalogSyllabication: 'oe'),
  AlphabetItem(koreanLetter: 'ㅛ', romanLetter: 'yo', tagalogSyllabication: 'yo'),
  AlphabetItem(koreanLetter: 'ㅜ', romanLetter: 'u', tagalogSyllabication: 'u'),
  AlphabetItem(koreanLetter: 'ㅝ', romanLetter: 'wo', tagalogSyllabication: 'wo'),
  AlphabetItem(koreanLetter: 'ㅞ', romanLetter: 'we', tagalogSyllabication: 'we'),
  AlphabetItem(koreanLetter: 'ㅟ', romanLetter: 'wi', tagalogSyllabication: 'wi'),
  AlphabetItem(koreanLetter: 'ㅠ', romanLetter: 'yu', tagalogSyllabication: 'yu'),
  AlphabetItem(koreanLetter: 'ㅡ', romanLetter: 'eu', tagalogSyllabication: 'eu'),
  AlphabetItem(koreanLetter: 'ㅢ', romanLetter: 'ui', tagalogSyllabication: 'ui'),
  AlphabetItem(koreanLetter: 'ㅣ', romanLetter: 'i', tagalogSyllabication: 'i'),
];

final List<AlphabetItem> consonants = [
  AlphabetItem(koreanLetter: 'ㄱ', romanLetter: 'g', tagalogSyllabication: 'g'),
  AlphabetItem(koreanLetter: 'ㄲ', romanLetter: 'kk', tagalogSyllabication: 'kk'),
  AlphabetItem(koreanLetter: 'ㄴ', romanLetter: 'n', tagalogSyllabication: 'n'),
  AlphabetItem(koreanLetter: 'ㄷ', romanLetter: 'd', tagalogSyllabication: 'd'),
  AlphabetItem(koreanLetter: 'ㄸ', romanLetter: 'tt', tagalogSyllabication: 'tt'),
  AlphabetItem(koreanLetter: 'ㄹ', romanLetter: 'r', tagalogSyllabication: 'r'),
  AlphabetItem(koreanLetter: 'ㅁ', romanLetter: 'm', tagalogSyllabication: 'm'),
  AlphabetItem(koreanLetter: 'ㅂ', romanLetter: 'b', tagalogSyllabication: 'b'),
  AlphabetItem(koreanLetter: 'ㅃ', romanLetter: 'pp', tagalogSyllabication: 'pp'),
  AlphabetItem(koreanLetter: 'ㅅ', romanLetter: 's', tagalogSyllabication: 's'),
  AlphabetItem(koreanLetter: 'ㅆ', romanLetter: 'ss', tagalogSyllabication: 'ss'),
  AlphabetItem(koreanLetter: 'ㅇ', romanLetter: 'ng', tagalogSyllabication: 'ng'),
  AlphabetItem(koreanLetter: 'ㅈ', romanLetter: 'j', tagalogSyllabication: 'j'),
  AlphabetItem(koreanLetter: 'ㅉ', romanLetter: 'jj', tagalogSyllabication: 'jj'),
  AlphabetItem(koreanLetter: 'ㅊ', romanLetter: 'ch', tagalogSyllabication: 'ch'),
  AlphabetItem(koreanLetter: 'ㅋ', romanLetter: 'k', tagalogSyllabication: 'k'),
  AlphabetItem(koreanLetter: 'ㅌ', romanLetter: 't', tagalogSyllabication: 't'),
  AlphabetItem(koreanLetter: 'ㅍ', romanLetter: 'p', tagalogSyllabication: 'p'),
  AlphabetItem(koreanLetter: 'ㅎ', romanLetter: 'h', tagalogSyllabication: 'h'),
];

final List<AlphabetItem> allAlphabet = [...vowels, ...consonants];