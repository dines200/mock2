class QuizQuestion {
  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

class QuizData {
  QuizData._();

  static const Map<String, List<QuizQuestion>> byCategory = {
    'Daily First Aid Quiz': [
      QuizQuestion(
        question: 'What is the very first step before helping an injured person?',
        options: [
          'Check that the scene is safe',
          'Move the person immediately',
          'Offer them water',
          'Remove their jacket',
        ],
        correctIndex: 0,
        explanation: 'Ensuring scene safety protects both you and the victim.',
      ),
      QuizQuestion(
        question: 'How many chest compressions per minute are recommended for adult CPR?',
        options: [
          '40–60 per minute',
          '60–80 per minute',
          '100–120 per minute',
          '150–180 per minute',
        ],
        correctIndex: 2,
        explanation: 'Push hard and fast at a rate of 100–120 compressions per minute.',
      ),
      QuizQuestion(
        question: 'What is the best immediate first aid for a minor burn?',
        options: [
          'Apply butter',
          'Cool under cool running water for 10–20 minutes',
          'Put ice directly on the burn',
          'Pop any blisters',
        ],
        correctIndex: 1,
        explanation: 'Cool running water reduces heat and limits tissue damage.',
      ),
      QuizQuestion(
        question: 'How should you stop severe bleeding from a wound?',
        options: [
          'Apply firm, direct pressure with a clean cloth',
          'Rinse with hot water',
          'Leave it open to air',
          'Massage around the cut',
        ],
        correctIndex: 0,
        explanation: 'Direct pressure helps control and stop blood loss.',
      ),
      QuizQuestion(
        question: 'What should you do for a suspected broken bone?',
        options: [
          'Try to straighten it yourself',
          'Keep the injured area still and immobilized',
          'Ask the person to keep moving it',
          'Apply strong heat immediately',
        ],
        correctIndex: 1,
        explanation: 'Immobilizing the limb prevents further injury and eases pain.',
      ),
    ],
    'Basic First Aid': [
      QuizQuestion(
        question: 'What is the very first step when arriving at an emergency scene?',
        options: [
          'Check for scene safety',
          'Move the injured person immediately',
          'Give the person water',
          'Remove the person’s shoes',
        ],
        correctIndex: 0,
        explanation: 'Always make sure the scene is safe before approaching.',
      ),
      QuizQuestion(
        question: 'Which item is essential in a basic first aid kit?',
        options: [
          'Perfume',
          'Sterile bandages and gauze',
          'Cotton candy',
          'Hair spray',
        ],
        correctIndex: 1,
        explanation: 'Sterile bandages and gauze help cover and protect wounds.',
      ),
      QuizQuestion(
        question: 'Why should you wear disposable gloves when giving first aid?',
        options: [
          'To keep your hands warm',
          'To look professional',
          'To protect against infection and bodily fluids',
          'To grip bandages tighter',
        ],
        correctIndex: 2,
        explanation: 'Gloves protect both you and the injured person from infection.',
      ),
      QuizQuestion(
        question: 'What should you do if a person is unconscious but breathing normally?',
        options: [
          'Leave them flat on their back',
          'Place them in the recovery position',
          'Give them food to wake them up',
          'Splash hot water on their face',
        ],
        correctIndex: 1,
        explanation: 'The recovery position keeps the airway clear.',
      ),
    ],
    'CPR': [
      QuizQuestion(
        question: 'What is the recommended chest compression rate for adult CPR?',
        options: [
          '40–60 compressions per minute',
          '60–80 compressions per minute',
          '100–120 compressions per minute',
          '150–180 compressions per minute',
        ],
        correctIndex: 2,
        explanation: 'Push hard and fast at 100–120 compressions per minute.',
      ),
      QuizQuestion(
        question: 'Where should you place your hands for adult chest compressions?',
        options: [
          'Center of the chest on the lower sternum',
          'Left side of the neck',
          'Upper abdomen',
          'Top of the shoulders',
        ],
        correctIndex: 0,
        explanation: 'Hands go on the center of the chest between the nipples.',
      ),
      QuizQuestion(
        question: 'How deep should chest compressions be for an adult?',
        options: [
          'About 0.5 inch (1 cm)',
          'About 2 inches (5 cm)',
          'About 4 inches (10 cm)',
          'About 6 inches (15 cm)',
        ],
        correctIndex: 1,
        explanation: 'Compressions should be about 2 inches (5 cm) deep.',
      ),
      QuizQuestion(
        question: 'What does CPR stand for?',
        options: [
          'Cardiac Pulse Recovery',
          'Chest Pressure Response',
          'Cardiopulmonary Resuscitation',
          'Critical Patient Rescue',
        ],
        correctIndex: 2,
        explanation: 'CPR stands for Cardiopulmonary Resuscitation.',
      ),
    ],
    'Burns': [
      QuizQuestion(
        question: 'What is the best immediate treatment for a minor thermal burn?',
        options: [
          'Apply butter or oil',
          'Cool under cool running water for 10–20 minutes',
          'Apply ice directly',
          'Break any blisters immediately',
        ],
        correctIndex: 1,
        explanation: 'Cool running water reduces heat and limits skin damage.',
      ),
      QuizQuestion(
        question: 'What should you NOT put on a fresh burn?',
        options: [
          'Cool running water',
          'Clean non-stick dressing',
          'Toothpaste or butter',
          'Loose sterile gauze',
        ],
        correctIndex: 2,
        explanation: 'Oils, butter, and toothpaste trap heat and risk infection.',
      ),
      QuizQuestion(
        question: 'How should you handle blisters caused by a burn?',
        options: [
          'Pop them with a needle',
          'Leave them intact and cover loosely',
          'Scrub them with soap',
          'Peel the skin off',
        ],
        correctIndex: 1,
        explanation: 'Intact blisters protect the healing skin underneath.',
      ),
      QuizQuestion(
        question: 'When should a burn victim seek emergency medical care?',
        options: [
          'For a tiny red mark on a finger',
          'When the burn is large, deep, or on the face',
          'Only if it stops hurting',
          'Never, all burns heal at home',
        ],
        correctIndex: 1,
        explanation: 'Severe, deep, or facial burns require urgent care.',
      ),
    ],
    'Bleeding': [
      QuizQuestion(
        question: 'What is the most effective first step to stop severe external bleeding?',
        options: [
          'Apply firm, direct pressure with a clean cloth',
          'Wash it with hot water',
          'Leave it uncovered to air dry',
          'Rub ice over the wound',
        ],
        correctIndex: 0,
        explanation: 'Direct pressure helps slow and stop blood flow.',
      ),
      QuizQuestion(
        question: 'What should you do if blood soaks through the first bandage?',
        options: [
          'Remove the soaked bandage completely',
          'Add more bandages on top and keep pressing',
          'Stop applying pressure',
          'Rinse with alcohol',
        ],
        correctIndex: 1,
        explanation: 'Removing the first bandage can disturb forming clots.',
      ),
      QuizQuestion(
        question: 'How should you position someone having a minor nosebleed?',
        options: [
          'Lie flat on their back',
          'Tilt their head far back',
          'Sit upright and lean slightly forward',
          'Stand upside down',
        ],
        correctIndex: 2,
        explanation: 'Leaning forward prevents blood from going down the throat.',
      ),
      QuizQuestion(
        question: 'Which sign can indicate severe internal or external blood loss (shock)?',
        options: [
          'Pale, cool, clammy skin and rapid pulse',
          'Dry warm skin and slow pulse',
          'Sudden burst of energy',
          'Increased appetite',
        ],
        correctIndex: 0,
        explanation: 'Pale, clammy skin and a fast pulse are warning signs of shock.',
      ),
    ],
    'Fractures': [
      QuizQuestion(
        question: 'What is the primary goal when giving first aid for a suspected fracture?',
        options: [
          'Try to snap the bone back into place',
          'Keep the injured limb still and immobilized',
          'Ask the person to walk on it',
          'Massage the painful area firmly',
        ],
        correctIndex: 1,
        explanation: 'Immobilizing prevents further injury and reduces pain.',
      ),
      QuizQuestion(
        question: 'What can help reduce swelling around a closed fracture?',
        options: [
          'A hot water bottle',
          'A cold pack wrapped in a cloth',
          'Tight elastic tape directly on skin',
          'Warm oil massage',
        ],
        correctIndex: 1,
        explanation: 'A wrapped cold pack helps limit swelling and pain.',
      ),
      QuizQuestion(
        question: 'What should you do for an open (compound) fracture where bone shows?',
        options: [
          'Push the bone back inside',
          'Cover loosely with a sterile dressing and call emergency services',
          'Scrub the bone with a brush',
          'Ignore the bleeding',
        ],
        correctIndex: 1,
        explanation: 'Protect the wound from infection and get urgent help.',
      ),
      QuizQuestion(
        question: 'When applying a splint, what should you always check?',
        options: [
          'That it is tight enough to stop circulation',
          'That circulation below the splint stays normal',
          'That the person can bend the broken bone',
          'That the splint is heated first',
        ],
        correctIndex: 1,
        explanation: 'Ensure fingers or toes stay warm and have normal feeling.',
      ),
    ],
  };

  static List<QuizQuestion> forCategory(String category) {
    return byCategory[category] ?? byCategory['Basic First Aid']!;
  }
}
