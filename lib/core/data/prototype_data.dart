import 'package:family_tree_mobile/core/database/database.dart';
import 'package:family_tree_mobile/features/documentaries/models/documentary.dart';
import 'package:family_tree_mobile/features/events/models/event.dart';
import 'package:family_tree_mobile/features/galleries/models/gallery.dart';
import 'package:family_tree_mobile/features/persons/models/person.dart';

class FamilyHistoryEntry {
  final int id;
  final String year;
  final String title;
  final String subtitle;
  final String description;
  final String location;
  final String category;

  const FamilyHistoryEntry({
    required this.id,
    required this.year,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.location,
    required this.category,
  });
}

class ChatMessageItem {
  final String id;
  final String senderName;
  final String senderInitials;
  final String text;
  final String time;
  final bool isMe;

  const ChatMessageItem({
    required this.id,
    required this.senderName,
    required this.senderInitials,
    required this.text,
    required this.time,
    this.isMe = false,
  });
}

class FamilyChatRoom {
  final String id;
  final String name;
  final String description;
  final int memberCount;
  final int unreadCount;
  final List<ChatMessageItem> messages;

  const FamilyChatRoom({
    required this.id,
    required this.name,
    required this.description,
    required this.memberCount,
    required this.unreadCount,
    required this.messages,
  });
}

class FamilyNotificationItem {
  final String id;
  final String title;
  final String body;
  final String timeAgo;
  final String category;
  final bool isRead;

  const FamilyNotificationItem({
    required this.id,
    required this.title,
    required this.body,
    required this.timeAgo,
    required this.category,
    this.isRead = false,
  });

  FamilyNotificationItem copyWith({bool? isRead}) {
    return FamilyNotificationItem(
      id: id,
      title: title,
      body: body,
      timeAgo: timeAgo,
      category: category,
      isRead: isRead ?? this.isRead,
    );
  }
}

/// Hardcoded static prototype dataset for offline demonstration.
class PrototypeData {
  PrototypeData._();

  static const int defaultLocalProfileId = 3;

  static final DateTime _seedTimestamp = DateTime(2026, 11, 20, 10, 0);

  static List<Person> get persons => [
        Person(
          id: 1,
          title: 'Alhaji',
          firstName: 'Salman',
          middleName: 'Olatunji',
          lastName: 'Adeyemi',
          gender: 'male',
          dateOfBirth: '1938-04-12',
          dateOfDeath: '2018-09-03',
          placeOfBirth: 'Ilorin, Kwara',
          nationality: 'Nigerian',
          state: 'Kwara',
          lga: 'Ilorin West',
          village: 'Okesuna',
          homeAddress: '14 Heritage Lane, Ilorin',
          occupation: 'Master Educator & Community Elder',
          religion: 'Islam',
          tribe: 'Yoruba',
          maritalStatus: 'married',
          biography:
              'Founder of the modern Salman Family lineage. Dedicated four decades to community education and established the annual family gathering in Ilorin.',
          passport: 'assets/images/tree_logo.png',
          status: 'dead',
          createdAt: _seedTimestamp,
          updatedAt: _seedTimestamp,
        ),
        Person(
          id: 2,
          title: 'Hajiya',
          firstName: 'Amina',
          middleName: 'Folashade',
          lastName: 'Salman',
          gender: 'female',
          dateOfBirth: '1944-08-21',
          placeOfBirth: 'Offa, Kwara',
          nationality: 'Nigerian',
          state: 'Kwara',
          lga: 'Ilorin West',
          village: 'Okesuna',
          homeAddress: '14 Heritage Lane, Ilorin',
          currentAddress: '14 Heritage Lane, Ilorin',
          occupation: 'Retired Textile Merchant',
          phone: '+2348021001102',
          religion: 'Islam',
          tribe: 'Yoruba',
          maritalStatus: 'widowed',
          bloodGroup: 'O+',
          genotype: 'AA',
          biography:
              'Beloved matriarch and storyteller of the Salman family, keeper of oral histories and family recipes.',
          passport: 'assets/images/tree_logo.png',
          status: 'alive',
          createdAt: _seedTimestamp,
          updatedAt: _seedTimestamp,
        ),
        Person(
          id: 3,
          title: 'Dr.',
          firstName: 'Ibrahim',
          middleName: 'Babatunde',
          lastName: 'Salman',
          gender: 'male',
          dateOfBirth: '1968-03-14',
          placeOfBirth: 'Ilorin, Kwara',
          nationality: 'Nigerian',
          state: 'FCT Abuja',
          lga: 'Municipal Area Council',
          village: 'Okesuna',
          homeAddress: '14 Heritage Lane, Ilorin',
          currentAddress: '28 Crescent Close, Maitama, Abuja',
          occupation: 'Consultant Physician',
          company: 'National Heritage Medical Center',
          phone: '+2348034567890',
          email: 'ibrahim@salmanfamily.org',
          religion: 'Islam',
          tribe: 'Yoruba',
          maritalStatus: 'married',
          bloodGroup: 'O+',
          genotype: 'AA',
          biography:
              'Eldest son of Alhaji Salman. Coordinates the Salman Family Scholarship Fund and medical outreach programs.',
          passport: 'assets/images/app_icon.png',
          fatherId: 1,
          motherId: 2,
          status: 'alive',
          createdAt: _seedTimestamp,
          updatedAt: _seedTimestamp,
        ),
        Person(
          id: 4,
          title: 'Arc.',
          firstName: 'Fatima',
          middleName: 'Oyindamola',
          lastName: 'Salman-Bello',
          gender: 'female',
          dateOfBirth: '1971-11-05',
          placeOfBirth: 'Ilorin, Kwara',
          nationality: 'Nigerian',
          state: 'Lagos',
          lga: 'Eti-Osa',
          currentAddress: '9 Admiralty Way, Lekki Phase 1, Lagos',
          occupation: 'Principal Architect',
          company: 'Crescent Design Studio',
          phone: '+2348092233445',
          email: 'fatima@salmanfamily.org',
          religion: 'Islam',
          tribe: 'Yoruba',
          maritalStatus: 'married',
          bloodGroup: 'A+',
          genotype: 'AS',
          biography:
              'Lead designer of the renovated Salman Family Homestead and organizer of the annual Lagos family retreat.',
          fatherId: 1,
          motherId: 2,
          status: 'alive',
          createdAt: _seedTimestamp,
          updatedAt: _seedTimestamp,
        ),
        Person(
          id: 5,
          title: 'Engr.',
          firstName: 'Yusuf',
          middleName: 'Adekunle',
          lastName: 'Salman',
          gender: 'male',
          dateOfBirth: '1974-06-29',
          placeOfBirth: 'Ilorin, Kwara',
          nationality: 'Nigerian',
          state: 'Kano',
          lga: 'Nassarawa',
          currentAddress: '17 Civic Road, Nassarawa GRA, Kano',
          occupation: 'Civil Infrastructure Engineer',
          company: 'Northern Grid Engineering Ltd',
          phone: '+2348057788990',
          email: 'yusuf@salmanfamily.org',
          religion: 'Islam',
          tribe: 'Yoruba',
          maritalStatus: 'married',
          bloodGroup: 'O+',
          genotype: 'AA',
          biography:
              'Structural engineer and mentor to younger cousins pursuing STEM careers.',
          fatherId: 1,
          motherId: 2,
          status: 'alive',
          createdAt: _seedTimestamp,
          updatedAt: _seedTimestamp,
        ),
        Person(
          id: 6,
          title: 'Mrs.',
          firstName: 'Zainab',
          middleName: 'Khadijah',
          lastName: 'Salman',
          gender: 'female',
          dateOfBirth: '1973-01-19',
          placeOfBirth: 'Kaduna',
          nationality: 'Nigerian',
          state: 'FCT Abuja',
          lga: 'Municipal Area Council',
          currentAddress: '28 Crescent Close, Maitama, Abuja',
          occupation: 'Senior Curriculum Director',
          company: 'Horizon Academy Abuja',
          phone: '+2348039988776',
          email: 'zainab@salmanfamily.org',
          religion: 'Islam',
          tribe: 'Hausa',
          maritalStatus: 'married',
          bloodGroup: 'B+',
          genotype: 'AA',
          biography:
              'Educator and mother of Aisha and Mustapha. Leads the family literacy archive initiative.',
          status: 'alive',
          createdAt: _seedTimestamp,
          updatedAt: _seedTimestamp,
        ),
        Person(
          id: 7,
          firstName: 'Aisha',
          middleName: 'Zainab',
          lastName: 'Salman',
          gender: 'female',
          dateOfBirth: '1996-07-22',
          placeOfBirth: 'Abuja',
          nationality: 'Nigerian',
          state: 'FCT Abuja',
          lga: 'Municipal Area Council',
          currentAddress: '12 Oakwood Court, Wuse II, Abuja',
          occupation: 'Senior Software Engineer',
          company: 'Savannah Tech Labs',
          phone: '+2348123456789',
          email: 'aisha@salmanfamily.org',
          religion: 'Islam',
          tribe: 'Yoruba',
          maritalStatus: 'married',
          bloodGroup: 'O+',
          genotype: 'AA',
          biography:
              'Built the first digital prototype of the Salman Family Tree mobile application.',
          fatherId: 3,
          motherId: 6,
          status: 'alive',
          createdAt: _seedTimestamp,
          updatedAt: _seedTimestamp,
        ),
        Person(
          id: 8,
          firstName: 'Mustapha',
          middleName: 'Sadiq',
          lastName: 'Salman',
          gender: 'male',
          dateOfBirth: '1999-12-03',
          placeOfBirth: 'Abuja',
          nationality: 'Nigerian',
          state: 'Oyo',
          lga: 'Ibadan North',
          currentAddress: 'UCH Residency Quarters, Ibadan',
          occupation: 'Resident Medical Officer',
          company: 'University College Hospital',
          phone: '+2348145566778',
          email: 'mustapha@salmanfamily.org',
          religion: 'Islam',
          tribe: 'Yoruba',
          maritalStatus: 'single',
          bloodGroup: 'B+',
          genotype: 'AA',
          biography:
              'Following in Dr. Ibrahim’s footsteps in community medicine and public health.',
          fatherId: 3,
          motherId: 6,
          status: 'alive',
          createdAt: _seedTimestamp,
          updatedAt: _seedTimestamp,
        ),
        Person(
          id: 9,
          firstName: 'Maryam',
          middleName: 'Halima',
          lastName: 'Bello',
          gender: 'female',
          dateOfBirth: '1998-05-16',
          placeOfBirth: 'Lagos',
          nationality: 'Nigerian',
          state: 'Lagos',
          lga: 'Ikoyi-Obalende',
          currentAddress: '5 Bourdillon Flats, Ikoyi, Lagos',
          occupation: 'Lead Product Designer',
          company: 'Studio Nile',
          phone: '+2348188899001',
          email: 'maryam@salmanfamily.org',
          religion: 'Islam',
          tribe: 'Yoruba',
          maritalStatus: 'married',
          bloodGroup: 'A+',
          genotype: 'AA',
          biography:
              'Curates the Salman Family photo albums and documentary visual archives.',
          motherId: 4,
          status: 'alive',
          createdAt: _seedTimestamp,
          updatedAt: _seedTimestamp,
        ),
        Person(
          id: 10,
          firstName: 'Umar',
          middleName: 'Farooq',
          lastName: 'Salman',
          gender: 'male',
          dateOfBirth: '2002-09-10',
          placeOfBirth: 'Kano',
          nationality: 'Nigerian',
          state: 'Kano',
          lga: 'Nassarawa',
          currentAddress: '17 Civic Road, Nassarawa GRA, Kano',
          occupation: 'Data & GIS Analyst',
          company: 'Sahel Analytics',
          phone: '+2348171122334',
          email: 'umar@salmanfamily.org',
          religion: 'Islam',
          tribe: 'Yoruba',
          maritalStatus: 'single',
          bloodGroup: 'O+',
          genotype: 'AS',
          biography:
              'Mapping ancestral family homesteads and migration history across Nigeria.',
          fatherId: 5,
          status: 'alive',
          createdAt: _seedTimestamp,
          updatedAt: _seedTimestamp,
        ),
        Person(
          id: 11,
          firstName: 'Zayd',
          middleName: 'Olatunji',
          lastName: 'Salman',
          gender: 'male',
          dateOfBirth: '2024-02-18',
          placeOfBirth: 'Abuja',
          nationality: 'Nigerian',
          state: 'FCT Abuja',
          currentAddress: '12 Oakwood Court, Wuse II, Abuja',
          maritalStatus: 'single',
          biography: 'Fourth-generation member of the Salman family.',
          motherId: 7,
          status: 'alive',
          createdAt: _seedTimestamp,
          updatedAt: _seedTimestamp,
        ),
        Person(
          id: 12,
          firstName: 'Hana',
          middleName: 'Amina',
          lastName: 'Bello',
          gender: 'female',
          dateOfBirth: '2025-06-09',
          placeOfBirth: 'Lagos',
          nationality: 'Nigerian',
          state: 'Lagos',
          currentAddress: '5 Bourdillon Flats, Ikoyi, Lagos',
          maritalStatus: 'single',
          biography: 'Youngest member of the Salman family branch in Lagos.',
          motherId: 9,
          status: 'alive',
          createdAt: _seedTimestamp,
          updatedAt: _seedTimestamp,
        ),
      ];

  static List<Event> get events => [
        Event(
          id: 1,
          title: 'Salman Family Annual Reunion 2026',
          type: 'reunion',
          description:
              'Four-generation gathering with heritage storytelling, scholarship awards, and group portraits.',
          startsAt: DateTime(2026, 12, 26, 10, 0),
          endsAt: DateTime(2026, 12, 27, 17, 0),
          location: 'Salman Heritage Pavilion, Ilorin, Kwara',
          status: 'scheduled',
          createdBy: 3,
          creator: const EventCreator(
            id: 3,
            name: 'Dr. Ibrahim Salman',
            email: 'ibrahim@salmanfamily.org',
          ),
          rsvpSummary: const RsvpSummary(
            attending: 28,
            maybe: 6,
            declined: 2,
            total: 36,
          ),
          userRsvpStatus: 'attending',
          createdAt: _seedTimestamp,
          updatedAt: _seedTimestamp,
        ),
        Event(
          id: 2,
          title: "Zayd's 3rd Birthday Celebration",
          type: 'birth',
          description:
              'Afternoon garden celebration with family brunch and games for the youngest cousins.',
          startsAt: DateTime(2027, 2, 18, 14, 0),
          endsAt: DateTime(2027, 2, 18, 18, 0),
          location: '28 Crescent Close, Maitama, Abuja',
          status: 'scheduled',
          createdBy: 7,
          creator: const EventCreator(
            id: 7,
            name: 'Aisha Salman',
            email: 'aisha@salmanfamily.org',
          ),
          rsvpSummary: const RsvpSummary(
            attending: 14,
            maybe: 3,
            declined: 0,
            total: 17,
          ),
          userRsvpStatus: 'attending',
          createdAt: _seedTimestamp,
          updatedAt: _seedTimestamp,
        ),
        Event(
          id: 3,
          title: 'Alhaji Salman Memorial Lecture & Prayer',
          type: 'death',
          description:
              'Annual remembrance prayer and community education endowment announcement.',
          startsAt: DateTime(2027, 9, 3, 9, 30),
          endsAt: DateTime(2027, 9, 3, 13, 0),
          location: '14 Heritage Lane, Okesuna, Ilorin',
          status: 'scheduled',
          createdBy: 2,
          creator: const EventCreator(
            id: 2,
            name: 'Hajiya Amina Salman',
            email: 'amina@salmanfamily.org',
          ),
          rsvpSummary: const RsvpSummary(
            attending: 40,
            maybe: 2,
            declined: 0,
            total: 42,
          ),
          userRsvpStatus: 'attending',
          createdAt: _seedTimestamp,
          updatedAt: _seedTimestamp,
        ),
        Event(
          id: 4,
          title: '2025 Lagos Family Thanksgiving Anniversary',
          type: 'anniversary',
          description:
              'Year-end dinner celebrating graduations, promotions, and welcoming baby Hana.',
          startsAt: DateTime(2025, 12, 20, 18, 0),
          endsAt: DateTime(2025, 12, 20, 22, 0),
          location: 'Victoria Island, Lagos',
          status: 'completed',
          createdBy: 4,
          creator: const EventCreator(
            id: 4,
            name: 'Arc. Fatima Salman-Bello',
            email: 'fatima@salmanfamily.org',
          ),
          rsvpSummary: const RsvpSummary(
            attending: 31,
            maybe: 0,
            declined: 3,
            total: 34,
          ),
          userRsvpStatus: 'attending',
          createdAt: _seedTimestamp,
          updatedAt: _seedTimestamp,
        ),
      ];

  static List<Gallery> get galleries => [
        Gallery(
          id: 1,
          personId: 1,
          title: 'Annual Family Reunion 2025',
          description:
              'Candid moments, group portraits, and cultural festivities from last year’s reunion in Ilorin.',
          coverPhoto: 'assets/images/tree_banner.png',
          photos: const [
            'assets/images/tree_banner.png',
            'assets/images/tree_logo.png',
            'assets/images/app_icon.png',
          ],
          createdAt: _seedTimestamp,
          updatedAt: _seedTimestamp,
        ),
        Gallery(
          id: 2,
          personId: 4,
          title: 'Ilorin Heritage Compound',
          description:
              'Architectural restoration photos of the original 1965 family home at Okesuna.',
          coverPhoto: 'assets/images/tree_logo.png',
          photos: const [
            'assets/images/tree_logo.png',
            'assets/images/tree_banner.png',
          ],
          createdAt: _seedTimestamp,
          updatedAt: _seedTimestamp,
        ),
        Gallery(
          id: 3,
          personId: 9,
          title: 'Generations Portrait Archive',
          description:
              'Digitized monochrome and modern portraits across four generations of the Salman lineage.',
          coverPhoto: 'assets/images/app_icon.png',
          photos: const [
            'assets/images/app_icon.png',
            'assets/images/tree_logo.png',
          ],
          createdAt: _seedTimestamp,
          updatedAt: _seedTimestamp,
        ),
        Gallery(
          id: 4,
          personId: 8,
          title: 'Graduations & Career Milestones',
          description:
              'Celebrating medical residency, engineering certifications, and academic honors.',
          coverPhoto: 'assets/images/tree_banner.png',
          photos: const [
            'assets/images/tree_banner.png',
            'assets/images/app_icon.png',
          ],
          createdAt: _seedTimestamp,
          updatedAt: _seedTimestamp,
        ),
      ];

  static List<Documentary> get documentaries => [
        Documentary(
          id: 1,
          personId: 1,
          title: 'Origins of the Salman Dynasty (1938–Present)',
          content:
              'Born in Ilorin in 1938, Alhaji Salman Olatunji Adeyemi believed education and unity were the strongest pillars a family could build. This documentary traces his early teaching career, his marriage to Hajiya Amina in 1965, and how their children carried those values across Abuja, Lagos, Kano, and Ibadan.\n\nIncludes archival letters, family council notes, and interviews recorded during the 2024 reunion.',
          photos: const [
            'assets/images/tree_banner.png',
            'assets/images/tree_logo.png',
          ],
          videoUrl: 'https://www.youtube.com/watch?v=salman1938',
          publishedDate: '2026-09-01',
          status: 'published',
          createdAt: _seedTimestamp,
          updatedAt: _seedTimestamp,
        ),
        Documentary(
          id: 2,
          personId: 2,
          title: 'Oral Histories with Grandma Amina',
          content:
              'Recorded in the courtyard of 14 Heritage Lane, Hajiya Amina recounts the founding of the family textile business, childhood proverbs passed down through generations, and her hopes for Zayd and Hana.',
          photos: const [
            'assets/images/tree_logo.png',
            'assets/images/app_icon.png',
          ],
          videoUrl: 'https://www.youtube.com/watch?v=amina1944',
          publishedDate: '2026-10-15',
          status: 'published',
          createdAt: _seedTimestamp,
          updatedAt: _seedTimestamp,
        ),
        Documentary(
          id: 3,
          personId: 3,
          title: 'The Salman Scholarship Endowment Story',
          content:
              'Established in 2005, the Salman Education Endowment has supported over 18 family members and local students through university and medical training.',
          photos: const [
            'assets/images/app_icon.png',
          ],
          status: 'published',
          createdAt: _seedTimestamp,
          updatedAt: _seedTimestamp,
        ),
        Documentary(
          id: 4,
          personId: 4,
          title: 'Restoring the Okesuna Homestead',
          content:
              'An architectural chronicle detailing the 2021 preservation of the family compound courtyard while maintaining its original clay and timber heritage character.',
          photos: const [
            'assets/images/tree_banner.png',
          ],
          status: 'draft',
          createdAt: _seedTimestamp,
          updatedAt: _seedTimestamp,
        ),
      ];

  static const List<FamilyHistoryEntry> histories = [
    FamilyHistoryEntry(
      id: 1,
      year: '1938',
      title: 'Birth of the Family Patriarch',
      subtitle: 'Alhaji Salman Olatunji Adeyemi',
      description:
          'Born in Okesuna, Ilorin. Known early on for his dedication to community scholarship and mentorship.',
      location: 'Ilorin, Kwara',
      category: 'Origins',
    ),
    FamilyHistoryEntry(
      id: 2,
      year: '1965',
      title: 'Founding of the Heritage Homestead',
      subtitle: 'Marriage of Alhaji Salman & Hajiya Amina',
      description:
          'The couple established the family home at 14 Heritage Lane, which became the gathering place for every future generation.',
      location: 'Okesuna, Ilorin',
      category: 'Milestone',
    ),
    FamilyHistoryEntry(
      id: 3,
      year: '1988',
      title: 'First Annual Family Reunion',
      subtitle: 'December Tradition Begins',
      description:
          'With children studying and working in different cities, the family instituted an annual December reunion to keep ties strong.',
      location: 'Ilorin, Kwara',
      category: 'Tradition',
    ),
    FamilyHistoryEntry(
      id: 4,
      year: '2005',
      title: 'Salman Education Endowment',
      subtitle: 'Investing in Future Generations',
      description:
          'Dr. Ibrahim, Arc. Fatima, and Engr. Yusuf launched a shared family fund supporting tuition and community learning.',
      location: 'Abuja & Lagos',
      category: 'Legacy',
    ),
    FamilyHistoryEntry(
      id: 5,
      year: '2026',
      title: 'Digital Family Tree & Archive',
      subtitle: 'Four Generations Connected',
      description:
          'The Salman Family mobile prototype launches to preserve stories, photos, events, and lineage records for generations to come.',
      location: 'Global Family Network',
      category: 'Innovation',
    ),
  ];

  static List<FamilyChatRoom> get chatRooms => const [
        FamilyChatRoom(
          id: 'general',
          name: 'Salman Family General',
          description: 'Daily updates, prayers & family announcements',
          memberCount: 12,
          unreadCount: 2,
          messages: [
            ChatMessageItem(
              id: 'm1',
              senderName: 'Hajiya Amina',
              senderInitials: 'AS',
              text: 'Assalamu alaikum everyone! Wishing you all a blessed week ahead.',
              time: '09:15 AM',
            ),
            ChatMessageItem(
              id: 'm2',
              senderName: 'Arc. Fatima',
              senderInitials: 'FS',
              text: 'Wa alaikumussalam Mama! Just uploaded the updated compound photos to the Gallery.',
              time: '09:28 AM',
            ),
            ChatMessageItem(
              id: 'm3',
              senderName: 'Dr. Ibrahim',
              senderInitials: 'IS',
              text: 'Looking forward to seeing everyone in Ilorin this December!',
              time: '09:42 AM',
              isMe: true,
            ),
          ],
        ),
        FamilyChatRoom(
          id: 'reunion',
          name: 'Reunion 2026 Planning',
          description: 'Logistics, catering & accommodation coordination',
          memberCount: 7,
          unreadCount: 1,
          messages: [
            ChatMessageItem(
              id: 'r1',
              senderName: 'Engr. Yusuf',
              senderInitials: 'YS',
              text: 'Pavilion seating for 40 guests is confirmed for Dec 26.',
              time: 'Yesterday',
            ),
            ChatMessageItem(
              id: 'r2',
              senderName: 'Maryam Bello',
              senderInitials: 'MB',
              text: 'I am bringing printed lineage charts for each household.',
              time: '08:05 AM',
            ),
          ],
        ),
        FamilyChatRoom(
          id: 'youth',
          name: 'Youth & Mentorship Circle',
          description: 'Career advice, internships & study support',
          memberCount: 6,
          unreadCount: 0,
          messages: [
            ChatMessageItem(
              id: 'y1',
              senderName: 'Aisha Salman',
              senderInitials: 'AS',
              text: 'Let me know if anyone needs help reviewing CV or portfolio drafts this weekend.',
              time: 'Mon',
            ),
            ChatMessageItem(
              id: 'y2',
              senderName: 'Umar Salman',
              senderInitials: 'US',
              text: 'Thanks sister Aisha! Sharing my GIS portfolio tonight.',
              time: 'Mon',
            ),
          ],
        ),
        FamilyChatRoom(
          id: 'elders',
          name: 'Elders & Heritage Council',
          description: 'Archives, endowment & family stewardship',
          memberCount: 4,
          unreadCount: 0,
          messages: [
            ChatMessageItem(
              id: 'e1',
              senderName: 'Dr. Ibrahim',
              senderInitials: 'IS',
              text: 'Scholarship nominations for 2027 close on January 15.',
              time: 'Nov 24',
              isMe: true,
            ),
          ],
        ),
      ];

  static List<FamilyNotificationItem> get notifications => const [
        FamilyNotificationItem(
          id: 'n1',
          title: 'Reunion 2026 Schedule Published',
          body: 'Salman Family Annual Reunion 2026 is confirmed for Dec 26 at Ilorin.',
          timeAgo: '15m ago',
          category: 'event',
          isRead: false,
        ),
        FamilyNotificationItem(
          id: 'n2',
          title: 'New Documentary Added',
          body: '"Origins of the Salman Dynasty (1938–Present)" is ready to view.',
          timeAgo: '2h ago',
          category: 'documentary',
          isRead: false,
        ),
        FamilyNotificationItem(
          id: 'n3',
          title: 'New Photo Album Shared',
          body: 'Arc. Fatima shared photos in "Ilorin Heritage Compound".',
          timeAgo: 'Yesterday',
          category: 'gallery',
          isRead: false,
        ),
        FamilyNotificationItem(
          id: 'n4',
          title: 'Family Directory Updated',
          body: 'Fourth-generation profiles for Zayd and Hana have been added.',
          timeAgo: '3d ago',
          category: 'person',
          isRead: true,
        ),
      ];

  /// Seeds the local SQLite database with prototype data when tables are empty.
  static Future<void> seedIfEmpty(AppDatabase db) async {
    final now = DateTime.now();

    final existingPersons = await db.getAllPersonRows();
    if (existingPersons.isEmpty) {
      await db.savePersons(persons, now);
    }

    final existingProfile = await db.getLocalProfileRow();
    if (existingProfile == null) {
      final hasDefault = (await db.getPersonRowById(defaultLocalProfileId)) != null;
      if (hasDefault) {
        await db.setLocalProfile(defaultLocalProfileId);
      }
    }

    final existingEvents = await db.getAllEventRows();
    if (existingEvents.isEmpty) {
      await db.saveEvents(events, now);
    }

    final existingGalleries = await db.getAllGalleryRows();
    if (existingGalleries.isEmpty) {
      await db.saveGalleries(galleries, now);
    }

    final existingDocs = await db.getAllDocumentaryRows();
    if (existingDocs.isEmpty) {
      await db.saveDocumentaries(documentaries, now);
    }
  }
}
