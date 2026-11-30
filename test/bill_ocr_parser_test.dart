import 'package:flutter_test/flutter_test.dart';
import 'package:gas_khorasan_jonoubi_learning_app/bill_ocr_parser.dart';

void main() {
  group('BillOcrParser', () {
    test('normalizes Persian and Arabic digits', () {
      expect(BillOcrParser.normalizeDigits('۱۲۳٤۵۶'), '123456');
    });

    test('filters OCR numeric candidates and rejects Latin hallucinations', () {
      expect(
        BillOcrParser.numericCandidates(
          'Sw YTYEEVIL AST\\nWYYAF. AST\\nشناسه: ۰۰۲۱۴۵۶۷۰۸۶۳۰',
          minDigits: 10,
          maxDigits: 20,
        ),
        ['0021456708630'],
      );
      expect(
        BillOcrParser.numericCandidates(
          'شناسه: ۱۲۳ ۴۵۶ ۷۸۹',
          minDigits: 5,
          maxDigits: 20,
        ),
        ['123456789'],
      );
      expect(
        BillOcrParser.numericCandidates(
          'Sw YTYEEVIL AST\\nWYYAF. AST',
          minDigits: 5,
          maxDigits: 20,
        ),
        isEmpty,
      );
      expect(
        BillOcrParser.numericCandidates('۰۹۱۲۳۴۵۶۷۸۹', exactDigits: 11),
        ['09123456789'],
      );
    });


    test('keeps plausible Persian full names and rejects OCR numeric noise', () {
      expect(
        BillOcrParser.persianNameCandidates(
          '4 طاهره نادریان\n010008\nمدای بط\n۶ بت | ووو ۹۷۰\n'
          '012000\nاسعد مناد و ۰۰\n'
          '۲ محمود نادری',
        ),
        ['طاهره نادریان', 'محمود نادری'],
      );
    });

    test('limits and de-duplicates Persian name candidates', () {
      expect(
        BillOcrParser.persianNameCandidates(
          'علی محمدی\nعلی محمدی\nرضا رضایی\nمینا کریمی\nحسن احمدی\n'
          'سارا اکبری\nمهدی حسینی\nنرگس جعفری',
        ),
        hasLength(6),
      );
    });

    test('normalizes Iranian mobile numbers from international formats', () {
      expect(BillOcrParser.normalizeIranianMobile('+989123456789'), '09123456789');
      expect(BillOcrParser.normalizeIranianMobile('00989123456789'), '09123456789');
      expect(BillOcrParser.normalizeIranianMobile('98 912-345-6789'), '09123456789');
      expect(BillOcrParser.normalizeIranianMobile('۰۹۱۲۳۴۵۶۷۸۹'), '09123456789');
      expect(BillOcrParser.normalizeIranianMobile('09123456789'), '09123456789');
      expect(BillOcrParser.isValidIranianMobile('+98 (912) 345-6789'), isTrue);
      expect(BillOcrParser.isValidIranianMobile('00989123456789'), isTrue);
    });

    test('accepts only Iranian mobile numbers with exactly 11 digits', () {
      expect(BillOcrParser.isValidIranianMobile('09123456789'), isTrue);
      expect(BillOcrParser.isValidIranianMobile('۰۹۱۲۳۴۵۶۷۸۹'), isTrue);
      expect(BillOcrParser.isValidIranianMobile('٠٩١٢٣٤٥٦٧٨٩'), isTrue);
      expect(BillOcrParser.isValidIranianMobile('0912345678'), isFalse);
      expect(BillOcrParser.isValidIranianMobile('091234567890'), isFalse);
      expect(BillOcrParser.isValidIranianMobile('08123456789'), isFalse);
      expect(BillOcrParser.isValidIranianMobile('09 123 456 789'), isFalse);
    });

    test('extracts Persian bill fields from multi-line OCR text', () {
      const sample = '''
نام و نام خانوادگی: علی محمدی
شناسه قبض: ۱۲۳۴۵۶۷۸۹۰
شناسه پرداخت: ۹۸۷۶۵۴۳۲۱۰
مبلغ قابل پرداخت: ۲۸۷۵۰۰۰
تعداد دوره بدهی: ۲
شماره همراه: ۰۹۱۲۳۴۵۶۷۸۹
''';
      final result = BillOcrParser.parse(sample);
      expect(result.name, 'علی محمدی');
      expect(result.billId, '1234567890');
      expect(result.paymentId, '9876543210');
      expect(result.amount, '2875000');
      expect(result.periods, '2');
      expect(result.mobile, '09123456789');
    });

    test('reads values placed on the line after their labels', () {
      const sample = '''
نام مشترک
رضا رضایی
شناسه قبض
۱۲۳۴۵۶۷۸۹
شناسه پرداخت
۹۸۷۶۵۴۳۲۱
مبلغ قابل پرداخت
۴۵۶۷۸۹
''';
      final result = BillOcrParser.parse(sample);
      expect(result.name, 'رضا رضایی');
      expect(result.billId, '123456789');
      expect(result.paymentId, '987654321');
      expect(result.amount, '456789');
    });


    test('never treats outstanding balance as total bill amount', () {
      const sample = '''
نام مشترک: علی محمدی
مبلغ کل قبض: ۲۸۷۵۰۰۰
بدهی مشترک: ۱۰۰۰۰۰۰
تعداد: ۳
''';
      final result = BillOcrParser.parse(sample);
      expect(result.amount, '2875000');
      final message = BillOcrParser.buildMessage(
        name: result.name ?? '',
        billId: '',
        paymentId: '',
        amount: result.amount ?? '',
        periods: result.periods ?? '',
      );
      expect(message, contains('مبلغ کل قبض: 2.875.000 ریال'));
      expect(message, isNot(contains('1.000.000')));
      expect(message, isNot(contains('بدهی مشترک')));
    });

    test('does not extract outstanding balance when total bill amount is absent', () {
      const sample = '''
بدهی مشترک: ۱۰۰۰۰۰۰
مانده بدهی: ۵۰۰۰۰۰
''';
      expect(BillOcrParser.parse(sample).amount, isNull);
    });

    test('formats amount as rial without converting to toman', () {
      expect(BillOcrParser.formatRial('۲۸۷۵۰۰۰'), '2.875.000');
      final message = BillOcrParser.buildMessage(
        name: 'علی محمدی',
        billId: '123',
        paymentId: '456',
        amount: '2875000',
        periods: '2',
      );
      expect(message, contains('مبلغ کل قبض: 2.875.000 ریال'));
      expect(message, contains('نام مشترک: علی محمدی\n\nشناسه قبض: 123'));
      expect(message, contains('شناسه قبض: 123\n\nشناسه پرداخت: 456'));
      expect(message, contains('شناسه پرداخت: 456\n\nمبلغ کل قبض: 2.875.000 ریال'));
      expect(message, contains('مبلغ کل قبض: 2.875.000 ریال\n\nتعداد دوره بدهی: 2'));
      expect(message, isNot(contains('تومان')));
    });
  });
}
