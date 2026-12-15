import 'package:material_ui/material_ui.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const ChatScreen(),
    );
  }
}

const Color greenColor = Color(0xFF168C4B);
const Color blackColor = Color(0xFF181818);
const Color grayColor = Color(0xFF232D36);
const Color whiteColor = Color(0xFFFFFFFF);

class Message {
  final String text;
  final bool isMe;

  Message({required this.text, required this.isMe});
}

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController controller = TextEditingController();
  final ScrollController scrollController = ScrollController();

  final List<Message> messages = [
    Message(text: 'Hello !', isMe: false),
    Message(text: 'Hello !', isMe: true),
    Message(
      text:
      'Hey! Have you ever thought about how random moments can sometimes turn into the best memories? It\'s like the universe loves to surprise us when we least expect it!',
      isMe: false,
    ),
    Message(text: 'Great Content Tp learn', isMe: true),
  ];

  void sendMessage() {
    String text = controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      messages.add(Message(text: text, isMe: true));
    });
    controller.clear();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      scrollController.jumpTo(scrollController.position.maxScrollExtent);
    });
  }

  @override
  void dispose() {
    controller.dispose();
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: blackColor,
      appBar: AppBar(
        backgroundColor: greenColor,
        elevation: 0,
        leading: IconButton(
          onPressed: () {},
          icon: const Icon(Icons.arrow_back_ios_new, color: whiteColor, size: 18),
        ),
        titleSpacing: 0,
        title: Row(
          children: const [
            CircleAvatar(
              radius: 16,
              backgroundColor: whiteColor,
              child: Icon(Icons.person, color: Colors.grey),
            ),
            SizedBox(width: 10),
            Text(
              'John Safwat',
              style: TextStyle(
                color: whiteColor,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.phone_outlined, color: whiteColor),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.videocam_outlined, color: whiteColor),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_vert, color: whiteColor),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                controller: scrollController,
                padding: const EdgeInsets.only(top: 16, bottom: 8),
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  return MessageBubble(message: messages[index]);
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: TextField(
                        controller: controller,
                        onSubmitted: (value) => sendMessage(),
                        style: const TextStyle(color: whiteColor, fontSize: 12),
                        decoration: InputDecoration(
                          hintText: 'Type a Message...',
                          hintStyle:
                          const TextStyle(color: whiteColor, fontSize: 12),
                          prefixIcon: IconButton(
                            onPressed: () {},
                            icon: const Icon(Icons.camera_alt_outlined,
                                color: whiteColor),
                          ),
                          suffixIcon: IconButton(
                            onPressed: sendMessage,
                            icon: const Icon(Icons.send_outlined,
                                color: whiteColor),
                          ),
                          contentPadding: const EdgeInsets.symmetric(vertical: 0),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide:
                            const BorderSide(color: greenColor, width: 1),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide:
                            const BorderSide(color: greenColor, width: 1),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: greenColor,
                      elevation: 6,
                      shape: const CircleBorder(),
                      padding: const EdgeInsets.all(13),
                    ),
                    child: const Icon(Icons.mic, color: whiteColor),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MessageBubble extends StatelessWidget {
  final Message message;
  const MessageBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    double maxWidth = MediaQuery.of(context).size.width * 0.75;

    BorderRadius radius;
    Color color;
    Alignment alignment;

    if (message.isMe) {
      color = grayColor;
      alignment = Alignment.centerRight;
      radius = const BorderRadius.only(
        topLeft: Radius.circular(16),
        topRight: Radius.circular(0),
        bottomLeft: Radius.circular(16),
        bottomRight: Radius.circular(16),
      );
    } else {
      color = greenColor;
      alignment = Alignment.centerLeft;
      radius = const BorderRadius.only(
        topLeft: Radius.circular(0),
        topRight: Radius.circular(16),
        bottomLeft: Radius.circular(16),
        bottomRight: Radius.circular(16),
      );
    }

    return Align(
      alignment: alignment,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        constraints: BoxConstraints(maxWidth: maxWidth),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: color, borderRadius: radius),
        child: Text(
          message.text,
          style: const TextStyle(color: whiteColor, fontSize: 16),
        ),
      ),
    );
  }
}