import 'package:portfolio/core/constants/portfolio_enums.dart';
import 'package:portfolio/core/utils/model_normalizer.dart';
import 'package:portfolio/data/models/portfolio_project.dart';

/// A Firestore entry takes precedence even if it has been disabled.
List<PortfolioProject> mergeProjects(List<PortfolioProject> remote) {
  final slugs = remote.map((project) => project.slug).toSet();
  final titles = remote
      .map((project) => ModelNormalizer.slugify(project.title))
      .toSet();
  final ordered = ModelNormalizer.enabledAndOrdered(
    remote,
    enabled: (project) => project.enabled,
    order: (project) => project.order,
  );
  return [
    for (final project in _projects)
      if (!slugs.contains(project.slug) &&
          !titles.contains(ModelNormalizer.slugify(project.title)))
        project,
    ...ordered,
  ];
}

final _projects = [
  _app(
    order: 38,
    slug: 'mehroo',
    title: 'Mehroo',
    code: 'MEH',
    tags: ['Flutter', 'BLoC', 'Drift', 'Speech to Text'],
    description:
        'A voice-first expense tracker with manual entry, custom categories, budgets and spending trends.',
    challenge:
        'Small purchases are easy to forget when logging each one means filling out a form. A spoken entry also needs to fit the categories the user already tracks.',
    solution:
        'Mehroo transcribes speech in the selected language and sends the transcript and available categories to an expense parser. Users can also type expenses and review their history and spending trends from local Drift records.',
  ),
  _app(
    order: 39,
    slug: 'mindful-meals',
    title: 'Mindful Meals',
    code: 'MIM',
    tags: ['Flutter', 'GoRouter', 'Screen Time', 'SharedPreferences'],
    description:
        'A meal timer that shields selected apps during meals and tracks habits through short check-ins.',
    challenge:
        'Someone who wants a quieter lunch may still need access to calls or other apps. The restriction needs to follow their meal schedule and app choices.',
    solution:
        'Users choose apps and start a meal manually or on a schedule. The app uses Screen Time on iOS and a reminder overlay on Android. After a session, a check-in feeds the progress view.',
  ),
  _app(
    order: 40,
    slug: 'mindstep',
    title: 'Mindstep',
    code: 'MIN',
    tags: ['Flutter', 'Flame', 'Hive', 'Riverpod'],
    description:
        'An offline memory game with two challenges. Repeat a growing sequence of sounds and lights or flip cards to match mascots.',
    challenge:
        'A player retrying a level needs the same puzzle, even after closing the game. The timing of each cue also matters when the player switches between watching and tapping.',
    solution:
        'Flame controls playback and input in Sequence Recall and card turns in Mascot Match. Flutter presents the level maps and results. Hive stores the random seed and player progress locally for offline play.',
  ),
  _app(
    order: 41,
    slug: 'aquax',
    title: 'AquaX Water Delivery Tracker',
    code: 'AQU',
    tags: ['Flutter', 'Drift', 'Supabase', 'Svelte'],
    description:
        'A delivery ledger for water suppliers that tracks bottles, returns and payments and shares customer statements through WhatsApp.',
    challenge:
        'A delivery can change both the amount a customer owes and the number of bottles they hold. Suppliers need to record both on a route, even when connectivity drops.',
    solution:
        'The Flutter app records deliveries and payments in Drift and syncs with Supabase. Suppliers can resolve conflicting entries and send a WhatsApp link to a Svelte ledger where customers can review deliveries and balances by month.',
  ),
  _app(
    order: 42,
    slug: 'bok-yone',
    title: 'Bok Yone',
    code: 'BOK',
    tags: ['Flutter', 'Provider', 'Firebase Auth', 'Firestore'],
    description:
        'A French and English carpooling app for Senegal with route publishing, seat requests, booking chat and ride reviews.',
    challenge:
        'A passenger needs to find a ride between two cities and coordinate pickup while the driver manages requests and available seats.',
    solution:
        'Drivers register vehicles and publish routes. Passengers filter by departure, arrival and date, then request seats. Firestore keeps booking decisions and chat tied to the trip, with separate completion steps for driver and passenger.',
  ),
  _app(
    order: 43,
    slug: 'geo-guard-pro',
    title: 'Geo Guard Pro',
    code: 'GGP',
    tags: ['Flutter', 'GetX', 'Dio', 'Geolocator'],
    description:
        'A security workforce app for guard attendance, scheduled check calls, incident reports and property inspections.',
    challenge:
        'Guards need to find the right task quickly during a shift, while administrators need a record of attendance, check calls and site reports.',
    solution:
        'A searchable dashboard groups shift tools, reports and communications. Guards can clock in, review check calls and capture photos for reports. Administrators manage shifts and check calls through dedicated screens.',
  ),
  _app(
    order: 44,
    slug: 'brillex-security',
    title: 'Brillex Security',
    code: 'BRI',
    tags: ['Flutter', 'GetX', 'Dio', 'Camera'],
    description:
        'A branded workforce app for Brillex guards with shift tools, visitor records and gate logs for vehicles and deliveries.',
    challenge:
        'A guard taking over a gate needs to distinguish visits that are still open from completed entries and see what was recorded on arrival.',
    solution:
        'The gate log separates outstanding entries from the day’s records. Guards select an entry type, fill in its required fields and can capture photos at arrival and departure. The same dashboard provides access to shifts and timesheets.',
  ),
  _app(
    order: 45,
    slug: 'secure360',
    title: 'Secure360',
    code: 'S36',
    tags: ['Flutter', 'GetX', 'HTTP', 'Image Picker'],
    description:
        'A guard self-service app for booking open shifts, requesting leave, completing site tasks and writing daily reports.',
    challenge:
        'A guard may need to change availability, pick up an open shift and document work at a site. An interrupted daily report needs to be easy to resume.',
    solution:
        'The dashboard links to open shifts and resumes saved daily occurrence reports. A guard service handles shift bookings, leave requests and task updates, including photo uploads for site activities.',
  ),
];

PortfolioProject _app({
  required int order,
  required String slug,
  required String title,
  required String code,
  required List<String> tags,
  required String description,
  required String challenge,
  required String solution,
}) => PortfolioProject(
  order: order,
  slug: slug,
  title: title,
  code: code,
  tags: tags,
  description: description,
  details: solution,
  category: ProjectCategory.mobile,
  projectType: 'Application',
  iconName: 'mobile',
  imageUrl: 'assets/images/projects/$slug-thumbnail.jpg',
  featured: false,
  url: '',
  destinationLabel: '',
  appStoreUrl: null,
  playStoreUrl: null,
  pubDevUrl: null,
  liveUrl: null,
  sourceUrl: null,
  caseStudy: ProjectCaseStudy(
    role: 'Flutter Developer',
    timeline: 'Repository implementation',
    challenge: challenge,
    solution: solution,
    results: const [],
    architecture: tags,
  ),
);
