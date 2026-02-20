class Doctor {
  Doctor({
    this.doctorName = '',
    this.doctorSpecialty = '',
    this.doctorRating = '',
    this.doctorHospital = '',
    this.doctorNumberOfPatient = '',
    this.doctorYearOfExperience = '',
    this.doctorDescription = '',
    this.doctorPicture = '',
    this.doctorIsOpen = false,
  });

  String doctorName;
  String doctorSpecialty;
  String doctorRating;
  String doctorHospital;
  String doctorNumberOfPatient;
  String doctorYearOfExperience;
  String doctorDescription;
  String doctorPicture;
  bool doctorIsOpen;
}

var topDoctors = [
  Doctor(
    doctorName: 'Dr. Boris JOHNSON',
    doctorSpecialty: 'Cardio',
    doctorRating: '4.8',
    doctorHospital: 'Clinique La Guérison',
    doctorNumberOfPatient: '1221',
    doctorYearOfExperience: '3',
    doctorDescription:
        'is one of the best doctors in the Clinique La Guérison. He has saved more than 1000 patients in the past 3 years. He has also received many awards from domestic and abroad as the best doctors. He is available on a private or schedule.',
    doctorPicture: 'assets/images/img-men-01.png',
    doctorIsOpen: true,
  ),
  Doctor(
    doctorName: 'Dr. Séphora KAMOUGUE',
    doctorSpecialty: 'Dentaire',
    doctorRating: '3.7',
    doctorHospital: 'Clinique La Compassion',
    doctorNumberOfPatient: '964',
    doctorYearOfExperience: '4',
    doctorDescription:
        'is one of the best doctors in the Clinique La Compassion. He has saved more than 900 patients in the past 4 years. He has also received many awards from domestic and abroad as the best doctors. He is available on a private or schedule.',
    doctorPicture: 'assets/images/img-women-01.png',
    doctorIsOpen: false,
  ),
  Doctor(
    doctorName: 'Dr. FOLLY Jules',
    doctorSpecialty: 'Yeux',
    doctorRating: '2.9',
    doctorHospital: 'Clinique Des Cocotiers',
    doctorNumberOfPatient: '762',
    doctorYearOfExperience: '5',
    doctorDescription:
        'is one of the best doctors in the Clinique Des Cocotiers. He has saved more than 700 patients in the past 5 years. He has also received many awards from domestic and abroad as the best doctors. He is available on a private or schedule.',
    doctorPicture: 'assets/images/img-men-02.png',
    doctorIsOpen: true,
  ),
  Doctor(
    doctorName: 'Dr. ABLAMBA  Johnson',
    doctorSpecialty: 'Cardio',
    doctorRating: '1.8',
    doctorHospital: 'Clinique Esperance',
    doctorNumberOfPatient: '1451',
    doctorYearOfExperience: '6',
    doctorDescription:
        'is one of the best doctors in the Clinique Esperance. He has saved more than 1400 patients in the past 6 years. He has also received many awards from domestic and abroad as the best doctors. He is available on a private or schedule.',
    doctorPicture: 'assets/images/img-women-02.png',
    doctorIsOpen: false,
  ),
  Doctor(
    doctorName: 'Dr. Bismarck TETE',
    doctorSpecialty: 'Gynéco',
    doctorRating: '3.6',
    doctorHospital: 'Clinique Les amoureux',
    doctorNumberOfPatient: '551',
    doctorYearOfExperience: '3',
    doctorDescription:
        'is one of the best doctors in the Clinique Les amoureux. He has saved more than 500 patients in the past 3 years. He has also received many awards from domestic and abroad as the best doctors. He is available on a private or schedule.',
    doctorPicture: 'assets/images/img-men-03.png',
    doctorIsOpen: true,
  ),
  Doctor(
    doctorName: 'Dr. Fidèle EGATOR',
    doctorSpecialty: 'Cardio',
    doctorRating: '2.7',
    doctorHospital: 'Clinique la Vie',
    doctorNumberOfPatient: '888',
    doctorYearOfExperience: '4',
    doctorDescription:
        'is one of the best doctors in the Clinique la Vie. He has saved more than 800 patients in the past 4 years. He has also received many awards from domestic and abroad as the best doctors. He is available on a private or schedule.',
    doctorPicture: 'assets/images/img-women-03.png',
    doctorIsOpen: true,
  ),
];

class DoctorMenu {
  String name;
  String image;

  DoctorMenu({this.name = '', this.image = ''});
}

var doctorMenu = [
  DoctorMenu(name: 'Consultation', image: 'assets/svg/img-consultation.svg'),
  DoctorMenu(name: 'Dentaire', image: 'assets/svg/img-dental.svg'),
  DoctorMenu(name: 'Cardio', image: 'assets/svg/img-heart.svg'),
  DoctorMenu(name: 'Hôpitaux', image: 'assets/svg/img-hospital.svg'),
  DoctorMenu(name: 'Médicaments', image: 'assets/svg/img-medicine.svg'),
  DoctorMenu(name: 'Médecins', image: 'assets/svg/img-physician.svg'),
  DoctorMenu(name: 'Peau', image: 'assets/svg/img-skin.svg'),
  DoctorMenu(name: 'Chirurgie', image: 'assets/svg/img-surgeon.svg'),
];
