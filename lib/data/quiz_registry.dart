import 'quiz_content.dart';
import 'customer_service_quiz.dart';
import 'receivables_quiz.dart';
import 'maintenance_quiz.dart';
import 'management_quiz.dart';
import 'gas_industry_quiz.dart';
import 'environmental_quiz.dart';
import 'information_security_quiz.dart';
import 'professional_ethics_quiz.dart';
import 'continuity_quiz.dart';
import 'productivity_quiz.dart';
import 'records_management_quiz.dart';
import 'quality_improvement_quiz.dart';
import 'teamwork_quiz.dart';
import 'project_management_quiz.dart';
import 'digital_skills_quiz.dart';
import 'resource_procurement_quiz.dart';
import 'customer_experience_quiz.dart';
import 'risk_management_quiz.dart';
import 'change_management_quiz.dart';
import 'quiz_models.dart';

const QuizPack rescueQuizProgressPack = QuizPack(
  id: 'rescue-1396-progress',
  title: 'نمونه سوالات آزمون کتبی امدادگران',
  description: 'بانک سؤال‌های تأییدشده آزمون امدادگران سال ۱۳۹۶؛ این بانک به‌تدریج تکمیل می‌شود.',
  questions: [
    {
      'q': 'کدام یک از موارد ذیل جزء خط‌مشی شرکت گاز است؟',
      'a': [
        'رعایت الزامات قانونی و استانداردهای ملی و بین‌المللی',
        'احترام به کارکنان و ارتقاء سطح انگیزه',
        'حفظ و مراقبت از محیط زیست و جلوگیری از آلودگی',
        'همه موارد',
      ],
      'correct': 3,
      'sourceNo': 1,
      'sourceYear': 1396,
    },

    {
      'q': 'کلمه HSE مخفف چه کلماتی است؟',
      'a': [
        'بهداشت حرفه‌ای، ایمنی، محیط زیست',
        'ایمنی سازمان، بهداشت',
        'ایمنی جامعه، انرژی',
        'هیچ‌کدام',
      ],
      'correct': 0,
      'sourceNo': 2,
    },
    {
      'q': 'در صورت رؤیت کدهای مصرف ۴۰، ۳۰، ۲۰ و ۱۰ روی قبض گاز، نوع مصرف از چپ به راست برابر است با:',
      'a': [
        'صنعتی، تجاری، تجاری ویژه، خانگی',
        'پالایشگاه، تجاری، صنعتی، ورزشی',
        'کشاورزی، تجاری ویژه، دولتی، خانگی',
        'CNGها، تجاری، تجاری ویژه، موتورخانه بدون چیلر',
      ],
      'correct': 0,
      'sourceNo': 3,
    },
    {
      'q': 'حداکثر قطر اسمی مجاز برای لوله‌کشی داخلی منازل مشترکین جزء چند اینچ است؟',
      'a': [
        '۶ اینچ',
        '۲ اینچ',
        '۳ اینچ',
        '۴ اینچ',
      ],
      'correct': 3,
      'sourceNo': 4,
    },
    {
      'q': 'حداکثر طول مجاز و قطر شیلنگ جهت وصل گاز به دستگاه گازسوز چه میزان است؟',
      'a': [
        'طول ۲/۵ متر و قطر ۲۰ میلی‌متر',
        'طول ۱ متر و قطر ۱۰ میلی‌متر',
        'طول ۱/۲ متر و قطر ۱۶ میلی‌متر',
        'طول ۲ متر و قطر ۳۵ میلی‌متر',
      ],
      'correct': 2,
      'sourceNo': 5,
    },
    {
      'q': 'استفاده از دودکش مشترک چه زمانی مجاز است؟',
      'a': [
        'برای محیط‌های تجاری و صنعتی',
        'زمانی که مصرف دستگاه‌ها کمتر از ۱ متر مکعب بر ساعت باشد',
        'زمانی که به دلیل فضای کم امکان اجرای دودکش مجزا وجود نداشته باشد',
        'به هیچ عنوان مجاز نمی‌باشد',
      ],
      'correct': 3,
      'sourceNo': 6,
    },
    {
      'q': 'کلید اصلی کنترل اتومبیل .......... است؟',
      'a': [
        'خوب دیدن',
        'صحیح نشستن',
        'خوب حس کردن',
        'تمرکز کامل داشتن',
      ],
      'correct': 3,
      'sourceNo': 7,
    },
    {
      'q': 'کدام‌یک از موارد زیر جزء بازدیدهای روزانه اتومبیل به حساب نمی‌آید؟',
      'a': [
        'بدنه بیرونی خودرو از نظر وجود خط و خش و آسیب',
        'زیر خودرو از نظر وجود نشتی در رادیاتور و روغن موتور',
        'داخل خودرو، چراغ‌های ترمز و هشداردهنده و کمربند ایمنی',
        'چک نمودن سطح روغن و در صورت لزوم اضافه نمودن به آن',
      ],
      'correct': 0,
      'sourceNo': 8,
    },
  ],
);

final List<QuizPack> rescueQuizPacks = [rescueQuizProgressPack];

final List<QuizPack> quizPacks = [
  ...rescueQuizPacks,
  hseQuizPack,
  customerServiceQuizPack,
  receivablesQuizPack,
  maintenanceQuizPack,
  managementQuizPack,
  gasIndustryQuizPack,
  environmentalQuizPack,
  informationSecurityQuizPack,
  professionalEthicsQuizPack,
  continuityQuizPack,
  productivityQuizPack,
  recordsManagementQuizPack,
  qualityImprovementQuizPack,
  teamworkQuizPack,
  projectManagementQuizPack,
  digitalSkillsQuizPack,
  resourceProcurementQuizPack,
  customerExperienceQuizPack,
  riskManagementQuizPack,
  changeManagementQuizPack,
];
