import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChatMessage {
  final String text;
  final bool isMe;
  final DateTime timestamp;

  ChatMessage({
    required this.text,
    required this.isMe,
    required this.timestamp,
  });
}

class ChatState {
  final List<ChatMessage> messages;
  final bool isLoading;

  ChatState({
    this.messages = const [],
    this.isLoading = false,
  });

  ChatState copyWith({
    List<ChatMessage>? messages,
    bool? isLoading,
  }) {
    return ChatState(
      messages: messages ?? this.messages,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

/// In Riverpod 3.x, Notifier is the primary way to manage state.
/// This Notifier manages all chats in a Map, which is highly scalable 
/// and avoids version-specific issues with family classes.
class ChatsNotifier extends Notifier<Map<String, ChatState>> {
  @override
  Map<String, ChatState> build() {
    return {};
  }

  ChatState _getInitialState(String id) {
    final isPhotographer = id.startsWith('p');
    
    return ChatState(messages: [
      ChatMessage(
        text: isPhotographer 
            ? "Hi there! Interested in a photo session?" 
            : "Hello! How can I help you today?",
        isMe: false,
        timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
      ),
      ChatMessage(
        text: isPhotographer 
            ? "Yes, I have an event coming up." 
            : "I want to get a dress stitched.",
        isMe: true,
        timestamp: DateTime.now().subtract(const Duration(minutes: 4)),
      ),
      ChatMessage(
        text: isPhotographer 
            ? "Great! What kind of event is it (Wedding, Birthday, etc.)?" 
            : "Sure, what kind of dress is it?",
        isMe: false,
        timestamp: DateTime.now().subtract(const Duration(minutes: 3)),
      ),
    ]);
  }

  ChatState getChat(String tailorId) {
    return state[tailorId] ?? _getInitialState(tailorId);
  }

  void sendMessage(String tailorId, String text) {
    if (text.trim().isEmpty) return;
    
    final currentChat = getChat(tailorId);
    final newMessage = ChatMessage(
      text: text,
      isMe: true,
      timestamp: DateTime.now(),
    );
    
    final updatedChat = currentChat.copyWith(
      messages: [...currentChat.messages, newMessage],
    );
    
    state = {...state, tailorId: updatedChat};

    // Simulate a response after a short delay
    Future.delayed(const Duration(seconds: 1), () {
      final isPhotographer = tailorId.startsWith('p');
      final responseText = isPhotographer
          ? "Please let me know the date and venue so I can check my availability."
          : "Please send me the measurements or book a courier to send your fabric.";

      final response = ChatMessage(
        text: responseText,
        isMe: false,
        timestamp: DateTime.now(),
      );
      
      final finalChat = updatedChat.copyWith(
        messages: [...updatedChat.messages, response],
      );
      
      state = {...state, tailorId: finalChat};
    });
  }
}

/// Main provider for all chat interactions
final chatsProvider = NotifierProvider<ChatsNotifier, Map<String, ChatState>>(ChatsNotifier.new);

/// A selector provider that maintains the existing .family(id) syntax for the UI,
/// while correctly selecting the state from the main Notifier.
final chatProvider = Provider.family<ChatState, String>((ref, tailorId) {
  final allChats = ref.watch(chatsProvider);
  final notifier = ref.read(chatsProvider.notifier);
  return allChats[tailorId] ?? notifier.getChat(tailorId);
});
