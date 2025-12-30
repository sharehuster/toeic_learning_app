import '../models/topic.dart';
import '../models/vocab.dart';

const topics = <Topic>[
  Topic(id: 'business', name: 'Business & Office', wordCount: 600),
  Topic(id: 'travel', name: 'Travel & Transportation', wordCount: 500),
  Topic(id: 'finance', name: 'Finance & Banking', wordCount: 500),
  Topic(id: 'technology', name: 'Technology & IT', wordCount: 700),
  Topic(id: 'health', name: 'Health & Lifestyle', wordCount: 700),
  Topic(id: 'health', name: 'Health & Lifestyle', wordCount: 700),
  Topic(id: 'health', name: 'Health & Lifestyle', wordCount: 700),
  Topic(id: 'health', name: 'Health & Lifestyle', wordCount: 700),
  Topic(id: 'health', name: 'Health & Lifestyle', wordCount: 700),
  Topic(id: 'health', name: 'Health & Lifestyle', wordCount: 700),
  Topic(id: 'health', name: 'Health & Lifestyle', wordCount: 700),
  Topic(id: 'health', name: 'Health & Lifestyle', wordCount: 700),
];

const sampleVocab = <Vocab>[
  Vocab(
    id: 'v1',
    word: 'agreement',
    phonetic: '/əˈɡriːmənt/',
    meaningVi: 'thỏa thuận',
    example: 'Both parties signed the agreement before the meeting.',
    audioUrl: null,
    topicId: 'business',
  ),
  Vocab(
    id: 'v2',
    word: 'itinerary',
    phonetic: '/aɪˈtɪnərəri/',
    meaningVi: 'lịch trình',
    example: 'Please check the itinerary before your flight.',
    audioUrl: null,
    topicId: 'travel',
  ),
];
