import 'package:get/get.dart';

class DropdownController extends GetxController {
  // var isChecked = false.obs;
  final RxBool isChecked = false.obs;
  final RxBool isEnglish = true.obs;

  //privacy policy screen controller
  RxInt openQuestionIndex = (-1).obs; // -1 means no question is open

  var isDropdownOpened = false.obs;
  var isDropdownOpenedTilesSelected = false.obs;
  final RxInt selectedDropdownIndex = (-1).obs;
  var isTilesContainerVisible = false.obs;

  void toggleQuestion(int index) {
    if (openQuestionIndex.value == index) {
      openQuestionIndex.value = -1; // close if already open
    } else {
      openQuestionIndex.value = index; // open the new one
    }
  }

  void toggleTilesContainer() {
    isTilesContainerVisible.value = !isTilesContainerVisible.value;
    isDropdownOpenedTilesSelected.value = isTilesContainerVisible.value;
  }

  void toggleCheck() {
    isChecked.value = !isChecked.value;
  }

  List<String> questions = [
    "🕊️  Morning Prayer" ,
    "🌅  Evening Prayer",
    "🛌️  Prayer Before Sleep",
    "🛐  The Creed",
    "📿  The Lord's Prayer",
  ];

  List<String> questionsEA = [
  "🕊️  Πρωινή Προσευχή",
  "🌅  Εσπερινή Προσευχή",
  "🛌️  Προσευχή πριν τον Ύπνο",
  "🛐  Το Σύμβολο της Πίστεως",
  "📿  Το Πάτερ Ημών",
];

  List<String> answers = [
    // 1. Morning Prayer
    '''Heavenly Father, as the light of a new day breaks upon the world,
we come before You with hearts full of gratitude and hope.
Thank You for the gift of restful sleep and the miracle of waking again.
We recognize that every breath is a blessing, and every sunrise is a sign of Your faithful love.
Guide our thoughts and actions today, so they may reflect Your goodness and grace.
Help us to embrace every task with joy and every challenge with courage.
When we encounter others, may we offer kindness, patience, and compassion.
Let our words uplift, let our hands serve, and let our hearts remain ever open to Your voice.
''',

    // 2. Evening Prayer
    '''Lord, as the day winds to a close and the world grows quiet,
we come before You with hearts thankful for all that we have experienced.
Thank You for every moment of joy, every lesson learned, and every blessing received.
Forgive us for the times we failed to live up to Your ways and grant us Your mercy.
We lay our cares and worries at Your feet, trusting that You will guard our rest.
Help us to release all stress and embrace the serenity only You can give.
''',

    // 3. Prayer Before Sleep
    '''Almighty God, as we prepare to close our eyes and rest for the night,
we come to You with hearts full of gratitude for Your unending grace.
Thank You for sustaining us through this day and for the countless ways You showed us Your love.
We recognize that every breath is a gift and every moment is held in Your hands.
As darkness settles, we place our fears, burdens, and worries into Your care.
Your Word reminds us that You neither slumber nor sleep, and we can rest safely under Your watch.
Please calm every anxious thought and soothe every weary soul.
''',

    // 4. The Creed
    '''We believe in one God, the Father Almighty, maker of heaven and earth,
of all things visible and invisible.
And in one Lord Jesus Christ, the only Son of God,
eternally begotten of the Father, God from God, Light from Light,
true God from true God, begotten, not made,
of one Being with the Father; through Him all things were made.
For us and for our salvation He came down from heaven,
was incarnate by the Holy Spirit and the Virgin Mary, and became truly human.
For our sake He was crucified under Pontius Pilate;
''',

    // 5. The Lord's Prayer
    '''Our Father, who art in heaven, hallowed be Thy name;
Thy kingdom come; Thy will be done on earth as it is in heaven.
Give us this day our daily bread;
And forgive us our trespasses as we forgive those who trespass against us;
And lead us not into temptation, but deliver us from evil.
For Thine is the kingdom, and the power, and the glory forever and ever.
Lord, we acknowledge that all we have comes from Your gracious hand.
Help us to trust You for all our needs and to be generous with those around us.
Teach us humility so we do not hold grudges or withhold forgiveness.
Strengthen us to stand against temptation and to walk in Your ways.
''',
  ];
List<String> answersEA = [
  // 1. Morning Prayer
  '''Επουράνιε Πατέρα, καθώς το φως μιας νέας μέρας απλώνεται στον κόσμο,
ερχόμαστε ενώπιόν Σου με καρδιές γεμάτες ευγνωμοσύνη και ελπίδα.
Σ’ ευχαριστούμε για το δώρο του ξεκούραστου ύπνου και το θαύμα του να ξυπνάμε ξανά.
Αναγνωρίζουμε ότι κάθε ανάσα είναι ευλογία και κάθε ανατολή είναι σημάδι της πιστής Σου αγάπης.
Καθοδήγησε τις σκέψεις και τις πράξεις μας σήμερα, ώστε να αντανακλούν την καλοσύνη και τη χάρη Σου.
Βοήθησέ μας να αγκαλιάσουμε κάθε καθήκον με χαρά και κάθε πρόκληση με θάρρος.
Όταν συναντούμε άλλους, ας προσφέρουμε καλοσύνη, υπομονή και συμπόνια.
Ας είναι τα λόγια μας ενθαρρυντικά, ας υπηρετούν τα χέρια μας, και ας παραμένουν οι καρδιές μας πάντα ανοιχτές στη φωνή Σου.
''',

  // 2. Evening Prayer
  '''Κύριε, καθώς η μέρα φτάνει στο τέλος της και ο κόσμος ησυχάζει,
ερχόμαστε ενώπιόν Σου με καρδιές γεμάτες ευγνωμοσύνη για όλα όσα ζήσαμε.
Σ’ ευχαριστούμε για κάθε στιγμή χαράς, για κάθε μάθημα που πήραμε και για κάθε ευλογία που δεχτήκαμε.
Συγχώρησέ μας για τις φορές που δεν ανταποκριθήκαμε στις οδούς Σου και χάρισέ μας το έλεός Σου.
Αφήνουμε τις έγνοιες και τις ανησυχίες μας στα πόδια Σου, με εμπιστοσύνη ότι Εσύ φυλάς την ανάπαυσή μας.
Βοήθησέ μας να απελευθερώσουμε κάθε άγχος και να δεχτούμε τη γαλήνη που μόνο Εσύ προσφέρεις.
''',

  // 3. Prayer Before Sleep
  '''Παντοδύναμε Θεέ, καθώς ετοιμαζόμαστε να κλείσουμε τα μάτια μας για την νύχτα,
ερχόμαστε σε Σένα με καρδιές γεμάτες ευγνωμοσύνη για την αστείρευτη χάρη Σου.
Σ’ ευχαριστούμε που μας στήριξες όλη την ημέρα και για τους αμέτρητους τρόπους που μας έδειξες την αγάπη Σου.
Αναγνωρίζουμε ότι κάθε ανάσα είναι δώρο και κάθε στιγμή βρίσκεται στα χέρια Σου.
Καθώς πέφτει το σκοτάδι, αφήνουμε στα χέρια Σου τους φόβους, τα βάρη και τις ανησυχίες μας.
Ο Λόγος Σου μας θυμίζει ότι Εσύ ούτε νυστάζεις ούτε κοιμάσαι, κι έτσι μπορούμε να ξεκουραστούμε με ασφάλεια υπό την προστασία Σου.
Καθησύχασε κάθε ανήσυχη σκέψη και γαλήνεψε κάθε κουρασμένη ψυχή.
''',

  // 4. The Creed
  '''Πιστεύουμε σε έναν Θεό, Πατέρα παντοκράτορα, δημιουργό ουρανού και γης,
όλων των ορατών και αοράτων.
Και σε έναν Κύριο Ιησού Χριστό, τον μονογενή Υιό του Θεού,
γεννηθέντα από τον Πατέρα προ πάντων των αιώνων, Φως εκ Φωτός,
Θεόν αληθινό εκ Θεού αληθινού, γεννηθέντα, ου ποιηθέντα,
ομοούσιον τω Πατρί, δι’ Ου τα πάντα εγένετο.
Δι’ ημάς τους ανθρώπους και δια την ημετέραν σωτηρίαν κατελθόντα εκ των ουρανών,
σαρκωθέντα εκ Πνεύματος Αγίου και Μαρίας της Παρθένου και ενανθρωπήσαντα.
Σταυρωθέντα τε υπέρ ημών επί Ποντίου Πιλάτου.
''',

  // 5. The Lord's Prayer
  '''Πάτερ ημών, ο εν τοις ουρανοίς, αγιασθήτω το όνομά Σου,
ελθέτω η βασιλεία Σου, γενηθήτω το θέλημά Σου,
ως εν ουρανώ και επί της γης.
Τον άρτον ημών τον επιούσιον δος ημίν σήμερον,
και άφες ημίν τα οφειλήματα ημών
ως και ημείς αφίεμεν τοις οφειλέταις ημών,
και μη εισενέγκης ημάς εις πειρασμόν,
αλλά ρύσαι ημάς από του πονηρού.
Διότι Σου εστίν η βασιλεία και η δύναμις και η δόξα
εις τους αιώνας των αιώνων.
Κύριε, αναγνωρίζουμε ότι όσα έχουμε προέρχονται από το γενναιόδωρο χέρι Σου.
Βοήθησέ μας να Σε εμπιστευόμαστε για όλες μας τις ανάγκες και να είμαστε γενναιόδωροι προς τους άλλους.
Δίδαξέ μας την ταπεινότητα, ώστε να μην κρατάμε μνησικακία ούτε να στερούμε τη συγχώρηση.
Ενίσχυσέ μας ώστε να αντισταθούμε στον πειρασμό και να βαδίζουμε στις οδούς Σου.
''',
];

  // List<String> answers = [
  //   "We collect data such as your name, email address, device information, and usage patterns to improve our service experience.",
  //   "We collect your data to personalize content, enhance app functionality, and deliver a more relevant user experience.",
  //   "Your data is stored securely using industry-standard encryption and security protocols to prevent unauthorized access.",
  //   "You can review, update, or delete your personal information anytime. You also have the right to opt out of data sharing.",
  //   "Cookies help us understand how you use our app so we can improve it. You can manage cookie preferences in your settings.",
  // ];
}
