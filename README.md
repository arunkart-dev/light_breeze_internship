# LingoBreeze Internship Assignment - Onboarding Flow

## 🚀 Execution Guide
1. Ensure Flutter is installed (`flutter doctor`).
2. Clone/Extract the project.
3. Run `flutter pub get` to fetch dependencies.
4. Run `flutter run` on an Emulator or Physical Device.

## 🎞 Animations Implemented
- **Hero Transitions:** Used for seamless character movement between screens.
- **Floating Idle Animation:** Hoppie and Moksh feature a vertical sine-wave drift using `AnimatedBuilder` for an organic feel.
- **Staggered Sequencing:** In Screen 2, the boat arrives first via `SlideTransition`, followed by the speech bubble using an `ElasticOut` curve.
- **Responsive Layout:** Used custom utility extensions to ensure the Arc and Buttons scale across different screen sizes.

## 🛠 Tech Stack
- **Flutter SDK:** Material 3
- **State Management:** StatefulWidget (optimized with local controllers for animations)
- **Architecture:** Feature-based folder structure (Core, Features, Shared).