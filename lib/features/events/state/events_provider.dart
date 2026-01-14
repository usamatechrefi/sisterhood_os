import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/event_service_model.dart';

final eventServicesProvider = Provider<List<EventServiceModel>>((ref) {
  return [
    const EventServiceModel(
      id: '1',
      title: 'Photography',
      imageUrl: 'https://images.unsplash.com/photo-1516035069371-29a1b244cc32?q=80&w=1938&auto=format&fit=crop',
    ),
    const EventServiceModel(
      id: '2',
      title: 'Decor',
      imageUrl: 'https://images.unsplash.com/photo-1533174072545-7a4b6ad7a6c3?q=80&w=2070&auto=format&fit=crop',
    ),
    const EventServiceModel(
      id: '3',
      title: 'Gift Baskets',
      imageUrl: 'https://images.unsplash.com/photo-1549465220-1a8b9238cd48?q=80&w=2040&auto=format&fit=crop',
    ),
    const EventServiceModel(
      id: '4',
      title: 'Ink',
      imageUrl: 'https://images.unsplash.com/photo-1560529870-1efc5a43990f?q=80&w=1974&auto=format&fit=crop',
    ),
  ];
});

final eventHeroImageProvider = Provider<String>((ref) {
  return 'https://images.unsplash.com/photo-1519167758481-83f550bb49b3?q=80&w=2048&auto=format&fit=crop';
});

final photographyItemsProvider = Provider<List<EventServiceModel>>((ref) {
  return [
    const EventServiceModel(
      id: 'p1',
      title: 'photographer 1',
      imageUrl: 'https://images.unsplash.com/photo-1554048612-b6a482bc67e5?q=80&w=2070&auto=format&fit=crop',
    ),
    const EventServiceModel(
      id: 'p2',
      title: 'decor',
      imageUrl: 'https://images.unsplash.com/photo-1519225421980-715cb0215aed?q=80&w=2070&auto=format&fit=crop',
    ),
    const EventServiceModel(
      id: 'p3',
      title: 'photographer 3',
      imageUrl: 'https://images.unsplash.com/photo-1493863641943-9b68992a8d07?q=80&w=2058&auto=format&fit=crop',
    ),
    const EventServiceModel(
      id: 'p4',
      title: 'photographer 4',
      imageUrl: 'https://images.unsplash.com/photo-1511988617509-a57c8a288659?q=80&w=2071&auto=format&fit=crop',
    ),
  ];
});

final photographerPortfolioImagesProvider = Provider<List<String>>((ref) {
  return [
    'https://images.unsplash.com/photo-1511795409834-ef04bbd61622?q=80&w=2069&auto=format&fit=crop', // Romantic wedding kiss
    'https://images.unsplash.com/photo-1519741497674-611481863552?q=80&w=2070&auto=format&fit=crop', // Wedding rings
    'https://images.unsplash.com/photo-1515934751635-c81c6bc9a2d8?q=80&w=2070&auto=format&fit=crop', // Bride and groom walking
    'https://images.unsplash.com/photo-1532712938310-34cb3982ef74?q=80&w=2070&auto=format&fit=crop', // Wedding table setup
    'https://images.unsplash.com/photo-1583939003579-730e3918a45a?q=80&w=1974&auto=format&fit=crop', // Indian wedding details
    'https://images.unsplash.com/photo-1465495910483-0d67497d8482?q=80&w=2070&auto=format&fit=crop', // Modern outdoor wedding
    'https://images.unsplash.com/photo-1544273677-c433136021d4?q=80&w=2074&auto=format&fit=crop', // Bouquet close up
    'https://images.unsplash.com/photo-1510076857177-7470076d4098?q=80&w=2072&auto=format&fit=crop', // Happy reception moment
  ];
});
