import '../data/models/intro_model.dart';

class IntroService {
  List<IntroModel> getPages() {
    return const [
      IntroModel(
        image: "assets/intro/intro1.png",
        title: "Find Trusted Professionals",
        description:
        "Connect with verified doctors, lawyers, chartered accountants and other professionals near you.",
      ),
      IntroModel(
        image: "assets/intro/intro2.png",
        title: "Manage Appointments Easily",
        description:
        "Book, reschedule and track appointments with a smooth and hassle-free experience.",
      ),
      IntroModel(
        image: "assets/intro/intro3.png",
        title: "Grow Your Professional Business",
        description:
        "Accept appointments, manage earnings and build trust with your clients using Y2Worry Join.",
      ),
    ];
  }
}