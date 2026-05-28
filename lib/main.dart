import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

void main() {
  runApp(const InstagramCloneApp());
}

class InstagramCloneApp extends StatelessWidget {
  const InstagramCloneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Instagram Clone',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.white),
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  final Set<int> _likedPosts = {};
  final Set<int> _savedPosts = {};

  final List<Widget> _pages = [];

  @override
  void initState() {
    super.initState();
    _pages.add(FeedPage(
      onLikeToggle: _toggleLike,
      onSaveToggle: _toggleSave,
      likedPosts: _likedPosts,
      savedPosts: _savedPosts,
    ));
    _pages.add(const SearchPage());
    _pages.add(const ReelsPage());
    _pages.add(const MessagesPage());
    _pages.add(const ProfilePage());
  }

  void _toggleLike(int postId) {
    setState(() {
      if (_likedPosts.contains(postId)) {
        _likedPosts.remove(postId);
      } else {
        _likedPosts.add(postId);
      }
    });
  }

  void _toggleSave(int postId) {
    setState(() {
      if (_savedPosts.contains(postId)) {
        _savedPosts.remove(postId);
      } else {
        _savedPosts.add(postId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.video_library_outlined),
            activeIcon: Icon(Icons.video_library),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.message_outlined),
            activeIcon: Icon(Icons.message),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: '',
          ),
        ],
      ),
    );
  }
}

class FeedPage extends StatelessWidget {
  final Function(int) onLikeToggle;
  final Function(int) onSaveToggle;
  final Set<int> likedPosts;
  final Set<int> savedPosts;

  const FeedPage({
    super.key,
    required this.onLikeToggle,
    required this.onSaveToggle,
    required this.likedPosts,
    required this.savedPosts,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Instagram', style: TextStyle(fontFamily: 'Billabong', fontSize: 32)),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.message_outlined),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const MessagesPage()),
              );
            },
          ),
        ],
      ),
      body: ListView(
        children: [
          const StoriesSection(),
          const Divider(height: 1),
          PostItem(
            postId: 1,
            username: 'john_doe',
            userImage: 'https://picsum.photos/200/200?random=1',
            postImage: 'https://picsum.photos/600/600?random=11',
            likes: '1,234',
            caption: 'Beautiful sunset today! 🌅 #sunset #nature',
            comments: const [
              Comment(username: 'sarah', text: 'Wow! 😍'),
              Comment(username: 'mike', text: 'Amazing shot!'),
            ],
            isLiked: likedPosts.contains(1),
            isSaved: savedPosts.contains(1),
            onLikeToggle: () => onLikeToggle(1),
            onSaveToggle: () => onSaveToggle(1),
          ),
          PostItem(
            postId: 2,
            username: 'jane_smith',
            userImage: 'https://picsum.photos/200/200?random=2',
            postImage: 'https://picsum.photos/600/600?random=22',
            likes: '567',
            caption: 'Coffee time ☕️',
            comments: const [
              Comment(username: 'alex', text: 'Need that coffee now!'),
            ],
            isLiked: likedPosts.contains(2),
            isSaved: savedPosts.contains(2),
            onLikeToggle: () => onLikeToggle(2),
            onSaveToggle: () => onSaveToggle(2),
          ),
        ],
      ),
    );
  }
}

class StoriesSection extends StatelessWidget {
  const StoriesSection({super.key});

  final List<Map<String, String>> stories = const [
    {'username': 'Your Story', 'image': 'https://picsum.photos/200/200?random=3'},
    {'username': 'alex', 'image': 'https://picsum.photos/200/200?random=4'},
    {'username': 'sarah', 'image': 'https://picsum.photos/200/200?random=5'},
    {'username': 'mike', 'image': 'https://picsum.photos/200/200?random=6'},
    {'username': 'emma', 'image': 'https://picsum.photos/200/200?random=7'},
    {'username': 'david', 'image': 'https://picsum.photos/200/200?random=8'},
    {'username': 'lisa', 'image': 'https://picsum.photos/200/200?random=9'},
    {'username': 'chris', 'image': 'https://picsum.photos/200/200?random=10'},
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: stories.length,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        itemBuilder: (context, index) {
          final story = stories[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Column(
              children: [
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [Colors.red, Colors.orange, Colors.yellow],
                      begin: Alignment.topRight,
                      end: Alignment.bottomLeft,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(2),
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(2),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(35),
                          child: Image.network(
                            story['image']!,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  story['username']!,
                  style: const TextStyle(fontSize: 12),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class Comment {
  final String username;
  final String text;

  const Comment({required this.username, required this.text});
}

class PostItem extends StatelessWidget {
  final int postId;
  final String username;
  final String userImage;
  final String postImage;
  final String likes;
  final String caption;
  final List<Comment> comments;
  final bool isLiked;
  final bool isSaved;
  final VoidCallback onLikeToggle;
  final VoidCallback onSaveToggle;

  const PostItem({
    super.key,
    required this.postId,
    required this.username,
    required this.userImage,
    required this.postImage,
    required this.likes,
    required this.caption,
    required this.comments,
    required this.isLiked,
    required this.isSaved,
    required this.onLikeToggle,
    required this.onSaveToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          leading: CircleAvatar(
            backgroundImage: NetworkImage(userImage),
          ),
          title: Text(username, style: const TextStyle(fontWeight: FontWeight.bold)),
          trailing: IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {},
          ),
        ),
        Image.network(postImage),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  IconButton(
                    icon: Icon(
                      isLiked ? Icons.favorite : Icons.favorite_border,
                      color: isLiked ? Colors.red : null,
                    ),
                    onPressed: onLikeToggle,
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.comment_outlined),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CommentsScreen(
                            username: username,
                            comments: comments,
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.send_outlined),
                    onPressed: () {},
                  ),
                ],
              ),
              IconButton(
                icon: Icon(
                  isSaved ? Icons.bookmark : Icons.bookmark_border,
                ),
                onPressed: onSaveToggle,
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('$likes likes', style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              RichText(
                text: TextSpan(
                  style: const TextStyle(color: Colors.black),
                  children: [
                    TextSpan(text: username, style: const TextStyle(fontWeight: FontWeight.bold)),
                    TextSpan(text: ' $caption'),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              if (comments.isNotEmpty)
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CommentsScreen(
                          username: username,
                          comments: comments,
                        ),
                      ),
                    );
                  },
                  child: Text(
                    'View all ${comments.length} comments',
                    style: const TextStyle(color: Colors.grey),
                  ),
                ),
              const SizedBox(height: 4),
              const Text('2 hours ago', style: TextStyle(color: Colors.grey, fontSize: 10)),
            ],
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}

class CommentsScreen extends StatelessWidget {
  final String username;
  final List<Comment> comments;

  const CommentsScreen({super.key, required this.username, required this.comments});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Comments'),
      ),
      body: ListView.builder(
        itemCount: comments.length,
        itemBuilder: (context, index) {
          final comment = comments[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage('https://picsum.photos/200/200?random=${index + 300}'),
            ),
            title: RichText(
              text: TextSpan(
                style: const TextStyle(color: Colors.black),
                children: [
                  TextSpan(
                    text: comment.username,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: ' ${comment.text}'),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(8),
          ),
          child: const TextField(
            decoration: InputDecoration(
              hintText: 'Search',
              border: InputBorder.none,
              icon: Icon(Icons.search),
            ),
          ),
        ),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(2),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 2,
          mainAxisSpacing: 2,
        ),
        itemCount: 30,
        itemBuilder: (context, index) {
          return Image.network(
            'https://picsum.photos/300/300?random=$index',
            fit: BoxFit.cover,
          );
        },
      ),
    );
  }
}

class ReelsPage extends StatefulWidget {
  const ReelsPage({super.key});

  @override
  State<ReelsPage> createState() => _ReelsPageState();
}

class _ReelsPageState extends State<ReelsPage> {
  final List<String> _videoUrls = [
    'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
    'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
  ];
  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: PageView.builder(
        controller: _pageController,
        scrollDirection: Axis.vertical,
        itemCount: _videoUrls.length,
        itemBuilder: (context, index) {
          return ReelItem(videoUrl: _videoUrls[index]);
        },
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}

class ReelItem extends StatefulWidget {
  final String videoUrl;

  const ReelItem({super.key, required this.videoUrl});

  @override
  State<ReelItem> createState() => _ReelItemState();
}

class _ReelItemState extends State<ReelItem> {
  late VideoPlayerController _controller;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl))
      ..initialize().then((_) {
        setState(() {});
        _controller.setLooping(true);
        _controller.play();
      });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Center(
          child: _controller.value.isInitialized
              ? AspectRatio(
                  aspectRatio: _controller.value.aspectRatio,
                  child: VideoPlayer(_controller),
                )
              : const CircularProgressIndicator(),
        ),
        Positioned(
          bottom: 20,
          left: 16,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'user_reels',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Check out this awesome reel! 🔥',
                style: TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),
        Positioned(
          right: 16,
          bottom: 100,
          child: Column(
            children: [
              IconButton(
                icon: Icon(
                  _isLiked ? Icons.favorite : Icons.favorite_border,
                  color: _isLiked ? Colors.red : Colors.white,
                  size: 32,
                ),
                onPressed: () {
                  setState(() {
                    _isLiked = !_isLiked;
                  });
                },
              ),
              const Text(
                '1.2K',
                style: TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 16),
              IconButton(
                icon: const Icon(Icons.comment_outlined, color: Colors.white, size: 32),
                onPressed: () {},
              ),
              const Text(
                '234',
                style: TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 16),
              IconButton(
                icon: const Icon(Icons.send, color: Colors.white, size: 32),
                onPressed: () {},
              ),
              const SizedBox(height: 16),
              const Icon(Icons.more_vert, color: Colors.white, size: 32),
            ],
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

class Chat {
  final String username;
  final String userImage;
  final String lastMessage;
  final String time;

  const Chat({
    required this.username,
    required this.userImage,
    required this.lastMessage,
    required this.time,
  });
}

class MessagesPage extends StatelessWidget {
  const MessagesPage({super.key});

  final List<Chat> chats = const [
    Chat(
      username: 'john_doe',
      userImage: 'https://picsum.photos/200/200?random=1',
      lastMessage: 'Hey, nice post!',
      time: '2h ago',
    ),
    Chat(
      username: 'sarah',
      userImage: 'https://picsum.photos/200/200?random=5',
      lastMessage: 'See you tomorrow!',
      time: '5h ago',
    ),
    Chat(
      username: 'mike',
      userImage: 'https://picsum.photos/200/200?random=6',
      lastMessage: 'Thanks for the help!',
      time: '1d ago',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Messages'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: chats.length,
        itemBuilder: (context, index) {
          final chat = chats[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(chat.userImage),
            ),
            title: Text(
              chat.username,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(chat.lastMessage),
            trailing: Text(chat.time),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ChatDetailScreen(
                    username: chat.username,
                    userImage: chat.userImage,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class ChatMessage {
  final String text;
  final bool isSentByMe;

  const ChatMessage({required this.text, required this.isSentByMe});
}

class ChatDetailScreen extends StatefulWidget {
  final String username;
  final String userImage;

  const ChatDetailScreen({
    super.key,
    required this.username,
    required this.userImage,
  });

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final List<ChatMessage> _messages = [
    const ChatMessage(text: 'Hey!', isSentByMe: false),
    const ChatMessage(text: 'Hi there!', isSentByMe: true),
    const ChatMessage(text: 'How are you?', isSentByMe: false),
    const ChatMessage(text: 'I\'m good, thanks!', isSentByMe: true),
  ];
  final TextEditingController _messageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(
              backgroundImage: NetworkImage(widget.userImage),
            ),
            const SizedBox(width: 12),
            Text(widget.username),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.call),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.videocam),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                return Align(
                  alignment: message.isSentByMe
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: message.isSentByMe
                          ? Colors.blue[100]
                          : Colors.grey[200],
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(message.text),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    decoration: InputDecoration(
                      hintText: 'Message...',
                      filled: true,
                      fillColor: Colors.grey[200],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                CircleAvatar(
                  backgroundColor: Colors.blue,
                  child: IconButton(
                    icon: const Icon(Icons.send, color: Colors.white),
                    onPressed: () {
                      if (_messageController.text.isNotEmpty) {
                        setState(() {
                          _messages.add(ChatMessage(
                            text: _messageController.text,
                            isSentByMe: true,
                          ));
                        });
                        _messageController.clear();
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('your_username'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_box_outlined),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 40,
                  backgroundImage: NetworkImage('https://picsum.photos/200/200?random=100'),
                ),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildStatColumn('123', 'Posts'),
                      _buildStatColumn('4.5K', 'Followers'),
                      _buildStatColumn('890', 'Following'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Your Name', style: TextStyle(fontWeight: FontWeight.bold)),
                Text('Bio goes here'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    child: const Text('Edit Profile'),
                  ),
                ),
                const SizedBox(width: 8),
                OutlinedButton(
                  onPressed: () {},
                  child: const Icon(Icons.person_add),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 2,
              mainAxisSpacing: 2,
            ),
            itemCount: 15,
            itemBuilder: (context, index) {
              return Image.network(
                'https://picsum.photos/300/300?random=${index + 200}',
                fit: BoxFit.cover,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildStatColumn(String count, String label) {
    return Column(
      children: [
        Text(count, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        Text(label, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}
