// Data models for LPK Global App

class ContactPerson {
  final String name;
  final String role;
  final String phone;
  final String avatar;

  const ContactPerson({
    required this.name,
    required this.role,
    required this.phone,
    required this.avatar,
  });
}

class Program {
  final String id;
  final String title;
  final String category;
  final String country;
  final String salary;
  final String description;
  final String duration;
  final List<String> requirements;
  final List<String> syllabus;
  final String image;
  final List<String> features;
  final List<String> documents;
  final String fee;
  final ContactPerson contactPerson;

  const Program({
    required this.id,
    required this.title,
    required this.category,
    required this.country,
    required this.salary,
    required this.description,
    required this.duration,
    required this.requirements,
    required this.syllabus,
    required this.image,
    required this.features,
    required this.documents,
    required this.fee,
    required this.contactPerson,
  });
}

enum StudentStatus { inTraining, interviewing, visaPrep, deployed }

extension StudentStatusExtension on StudentStatus {
  String get label {
    switch (this) {
      case StudentStatus.inTraining:
        return 'In Training';
      case StudentStatus.interviewing:
        return 'Interviewing';
      case StudentStatus.visaPrep:
        return 'Visa Prep';
      case StudentStatus.deployed:
        return 'Deployed';
    }
  }
}

enum PaymentStatus { fullyPaid, installmentII, installmentI, unpaid }

extension PaymentStatusExtension on PaymentStatus {
  String get label {
    switch (this) {
      case PaymentStatus.fullyPaid:
        return 'Fully Paid';
      case PaymentStatus.installmentII:
        return 'Installment II';
      case PaymentStatus.installmentI:
        return 'Installment I';
      case PaymentStatus.unpaid:
        return 'Unpaid';
    }
  }
}

enum DocStatus { approved, reviewing, missing }

extension DocStatusExtension on DocStatus {
  String get label {
    switch (this) {
      case DocStatus.approved:
        return 'Approved';
      case DocStatus.reviewing:
        return 'Reviewing';
      case DocStatus.missing:
        return 'Missing';
    }
  }
}

class StudentDocuments {
  DocStatus passport;
  DocStatus diploma;
  DocStatus nationalId;
  DocStatus medicalCert;

  StudentDocuments({
    required this.passport,
    required this.diploma,
    required this.nationalId,
    required this.medicalCert,
  });

  int get approvedCount {
    int count = 0;
    if (passport == DocStatus.approved) count++;
    if (diploma == DocStatus.approved) count++;
    if (nationalId == DocStatus.approved) count++;
    if (medicalCert == DocStatus.approved) count++;
    return count;
  }

  int get reviewingCount {
    int count = 0;
    if (passport == DocStatus.reviewing) count++;
    if (diploma == DocStatus.reviewing) count++;
    if (nationalId == DocStatus.reviewing) count++;
    if (medicalCert == DocStatus.reviewing) count++;
    return count;
  }

  StudentDocuments copyWith({
    DocStatus? passport,
    DocStatus? diploma,
    DocStatus? nationalId,
    DocStatus? medicalCert,
  }) {
    return StudentDocuments(
      passport: passport ?? this.passport,
      diploma: diploma ?? this.diploma,
      nationalId: nationalId ?? this.nationalId,
      medicalCert: medicalCert ?? this.medicalCert,
    );
  }
}

class Student {
  final String id;
  final String name;
  final String email;
  final String avatar;
  final String programId;
  int progress;
  final String languageLevel;
  StudentStatus status;
  final String joinedDate;
  final double balance;
  final PaymentStatus paymentStatus;
  StudentDocuments documents;

  Student({
    required this.id,
    required this.name,
    required this.email,
    required this.avatar,
    required this.programId,
    required this.progress,
    required this.languageLevel,
    required this.status,
    required this.joinedDate,
    required this.balance,
    required this.paymentStatus,
    required this.documents,
  });

  Student copyWith({
    String? id,
    String? name,
    String? email,
    String? avatar,
    String? programId,
    int? progress,
    String? languageLevel,
    StudentStatus? status,
    String? joinedDate,
    double? balance,
    PaymentStatus? paymentStatus,
    StudentDocuments? documents,
  }) {
    return Student(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      avatar: avatar ?? this.avatar,
      programId: programId ?? this.programId,
      progress: progress ?? this.progress,
      languageLevel: languageLevel ?? this.languageLevel,
      status: status ?? this.status,
      joinedDate: joinedDate ?? this.joinedDate,
      balance: balance ?? this.balance,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      documents: documents ?? this.documents,
    );
  }
}

class LearnModule {
  final String id;
  final String title;
  final String category;
  int progress;
  final int lessonsCount;
  final String duration;
  final bool isLocked;
  final List<String> content;

  LearnModule({
    required this.id,
    required this.title,
    required this.category,
    required this.progress,
    required this.lessonsCount,
    required this.duration,
    required this.isLocked,
    required this.content,
  });
}

class ExamQuestion {
  final String id;
  final String text;
  final List<String> options;
  final int correctAnswer;
  final String explanation;

  const ExamQuestion({
    required this.id,
    required this.text,
    required this.options,
    required this.correctAnswer,
    required this.explanation,
  });
}

class ExamResult {
  final int score;
  final int totalQuestions;
  final Map<String, int> skills;
  final List<String> recommendations;

  const ExamResult({
    required this.score,
    required this.totalQuestions,
    required this.skills,
    required this.recommendations,
  });
}

class Invoice {
  final String id;
  final String studentName;
  final String amount;
  final String label;
  String status;
  final String dueDate;

  Invoice({
    required this.id,
    required this.studentName,
    required this.amount,
    required this.label,
    required this.status,
    required this.dueDate,
  });
}
