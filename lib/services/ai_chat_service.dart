import 'dart:convert';
import 'package:http/http.dart' as http;
// Use local config file (not tracked in git) for API keys
import '../config/ai_config_local.dart';

class AIChatService {
  // Fallback responses when AI service is unavailable
  static final List<Map<String, String>> _mockResponses = [
    {
      'keywords': 'hello,hi,namaste,hey',
      'english':
          'Hello! I\'m your AI assistant for government schemes and general questions. How can I help you today?',
      'telugu':
          'హలో! నేను ప్రభుత్వ పథకాలు మరియు సాధారణ ప్రశ్నలకు మీ AI సహాయకుడిని. ఈ రోజు నేను మీకు ఎలా సహాయం చేయగలను?',
    },
    {
      'keywords': 'pm kisan,farmer,agriculture,కృషి,రైతు',
      'english':
          'PM-KISAN is a scheme providing ₹6,000 per year to farmer families. Eligible farmers receive ₹2,000 in three installments. Apply through pmkisan.gov.in with Aadhaar, bank details, and land records.',
      'telugu':
          'PM-KISAN రైతు కుటుంబాలకు సంవత్సరానికి ₹6,000 అందించే పథకం. అర్హులైన రైతులు మూడు వాయిదాలలో ₹2,000 పొందుతారు. ఆధార్, బ్యాంక్ వివరాలు మరియు భూమి రికార్డులతో pmkisan.gov.in ద్వారా దరఖాస్తు చేసుకోండి.',
    },
    {
      'keywords':
          'help,support,information,what,how,tell,explain,సహాయం,సమాచారం',
      'english':
          'I\'m here to help! I can assist with government schemes, answer questions about various topics, or provide general information. Feel free to ask me anything - whether it\'s about schemes, education, technology, or any other topic you\'re curious about.',
      'telugu':
          'నేను సహాయం చేయడానికి ఇక్కడ ఉన్నాను! నేను ప్రభుత్వ పథకాలు, వివిధ అంశాలపై ప్రశ్నలు లేదా సాధారణ సమాచారంతో సహాయం చేయగలను. పథకాలు, విద్య, సాంకేతికత లేదా మీరు ఆసక్తి ఉన్న ఏదైనా అంశం గురించి నన్ను అడగడానికి సంకోచించకండి.',
    },
  ];

  static Future<String> sendMessage(String message, bool isEnglish) async {
    try {
      return await _getGroqResponse(message, isEnglish);
    } catch (e) {
      return _getMockResponse(message.toLowerCase(), isEnglish);
    }
  }

  static String _getMockResponse(String message, bool isEnglish) {
    // Find the best matching response based on keywords
    for (final response in _mockResponses) {
      final keywords = response['keywords']!.split(',');
      for (final keyword in keywords) {
        if (message.contains(keyword.trim())) {
          return isEnglish ? response['english']! : response['telugu']!;
        }
      }
    }

    // Default response if no keywords match
    return isEnglish
        ? 'I understand you\'re looking for information about government schemes. Could you please be more specific about which scheme or topic you\'d like to know about? I can help with PM-KISAN, Ayushman Bharat, Ujjwala Yojana, PMAY, and many other schemes.'
        : 'మీరు ప్రభుత్వ పథకాల గురించి సమాచారం వెతుకుతున్నారని నేను అర్థం చేసుకున్నాను. మీరు ఏ పథకం లేదా అంశం గురించి తెలుసుకోవాలనుకుంటున్నారో దయచేసి మరింత స్పష్టంగా చెప్పగలరా? నేను PM-KISAN, ఆయుష్మాన్ భారత్, ఉజ్జ్వల యోజన, PMAY మరియు అనేక ఇతర పథకాలతో సహాయం చేయగలను.';
  }

  // Groq API Integration
  static Future<String> _getGroqResponse(String message, bool isEnglish) async {
    try {
      final response = await http.post(
        Uri.parse(AIConfig.groqUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${AIConfig.groqApiKey}',
        },
        body: json.encode({
          'model': 'llama3-8b-8192',
          'messages': [
            {
              'role': 'system',
              'content': isEnglish
                  ? 'You are a helpful AI assistant for a government schemes app called Yojana Guide. You can answer questions about government schemes, general topics, and provide helpful information. Be concise but informative. If asked about government schemes, provide accurate information about Indian government schemes.'
                  : 'మీరు యోజన గైడ్ అనే ప్రభుత్వ పథకాల యాప్ కోసం సహాయకరమైన AI సహాయకుడు. మీరు ప్రభుత్వ పథకాలు, సాధారణ అంశాలపై ప్రశ్నలకు సమాధానం ఇవ్వగలరు మరియు సహాయకరమైన సమాచారం అందించగలరు. సంక్షిప్తంగా కానీ సమాచారంతో ఉండండి. ప్రభుత్వ పథకాల గురించి అడిగితే, భారత ప్రభుత్వ పథకాల గురించి ఖచ్చితమైన సమాచారం అందించండి.',
            },
            {'role': 'user', 'content': message},
          ],
          'max_tokens': 500,
          'temperature': 0.7,
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['choices'][0]['message']['content'].toString().trim();
      } else {
        throw Exception('API request failed: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to get AI response: $e');
    }
  }

  static List<String> getSuggestedQuestions(bool isEnglish) {
    return isEnglish
        ? [
            'What is PM-KISAN scheme?',
            'Tell me about Ayushman Bharat',
            'How does digital India work?',
            'What are the benefits of Ujjwala Yojana?',
          ]
        : [
            'PM-KISAN పథకం ఏమిటి?',
            'ఆయుష్మాన్ భారత్ గురించి చెప్పండి',
            'డిజిటల్ ఇండియా ఎలా పనిచేస్తుంది?',
            'ఉజ్జ్వల యోజన యొక్క ప్రయోజనాలు ఏమిటి?',
          ];
  }
}
