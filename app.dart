import 'package:flutter/material.dart';

const Color _primaryColor = Colors.black;
const Color _accentColor = Color(0xFF1DA1F2); 
const Color _textColor = Colors.white;
const Color _subtextColor = Colors.grey;

void main() => runApp(const XApp());

class XApp extends StatelessWidget {
  const XApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'X',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: _primaryColor,
        primaryColor: _accentColor,
        fontFamily: 'Inter',
        appBarTheme: const AppBarTheme(
          backgroundColor: _primaryColor,
          elevation: 0, 
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: _textColor,
          ),
        ),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: _primaryColor,
          selectedItemColor: _accentColor, 
          unselectedItemColor: _subtextColor, 
          type: BottomNavigationBarType.fixed, 
          showSelectedLabels: false, 
          showUnselectedLabels: false,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: _accentColor,
          foregroundColor: Colors.white,
        ),
        useMaterial3: true,
      ),
      home: const MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  static final List<Widget> _widgetOptions = <Widget>[
    const FeedPage(),
    const SearchPage(),
    const NotificationsPage(),
    const MessagesPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  static void showClick(BuildContext context, String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.grey.shade900,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Padding(
          padding: EdgeInsets.all(10.0),
          child: CircleAvatar(
            backgroundColor: Colors.blueGrey,
            child: Icon(Icons.person, size: 20, color: Colors.white),
          ),
        ),
        title: const Icon(Icons.close, color: _textColor, size: 28),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: _textColor),
            onPressed: () => showClick(context, 'Settings clicked!'),
          ),
        ],
        shape: Border(
          bottom: BorderSide(
            color: Colors.grey.shade800,
            width: 0.5,
          ),
        ),
      ),
      body: _widgetOptions.elementAt(_selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search_outlined),
            activeIcon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_outlined),
            activeIcon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.mail_outline),
            activeIcon: Icon(Icons.mail),
            label: 'Messages',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showClick(context, 'New Post clicked!'),
        elevation: 2,
        child: const Icon(Icons.add, size: 30),
      ),
    );
  }
}

class FeedPage extends StatelessWidget {
  const FeedPage({super.key});

  static final _posts = [
    {
      'user': 'Flutter',
      'handle': '@FlutterDev',
      'time': '5m',
      'post': 'Flutter 3.19 is here! Check out the new features.',
      'comments': '32',
      'retweets': '108',
      'likes': '1.2k',
    },
    {
      'user': 'Elon Musk',
      'handle': '@elonmusk',
      'time': '2h',
      'post': 'X',
      'comments': '98k',
      'retweets': '150k',
      'likes': '2.1M',
    },
    {
      'user': 'Student',
      'handle': '@examStudent',
      'time': '1d',
      'post':
          'This is a simple Flutter replica for my exam. It runs in DartPad and has no errors!',
      'comments': '5',
      'retweets': '2',
      'likes': '15',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: _posts.length,
      separatorBuilder: (context, index) =>
          Divider(color: Colors.grey.shade800, height: 0.5),
      itemBuilder: (context, index) {
        final post = _posts[index];
        return _buildPostCard(
          context,
          post['user']!,
          post['handle']!,
          post['time']!,
          post['post']!,
          post['comments']!,
          post['retweets']!,
          post['likes']!,
        );
      },
    );
  }

  Widget _buildPostCard(
      BuildContext context,
      String user,
      String handle,
      String time,
      String post,
      String comments,
      String retweets,
      String likes) {
    return InkWell(
      onTap: () =>
          _MainPageState.showClick(context, 'Post by $handle clicked!'),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CircleAvatar(
              radius: 24,
              backgroundColor: Colors.blueGrey,
              child: Icon(Icons.person, size: 28, color: Colors.white),
            ),
            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        user,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: _textColor,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        handle,
                        style: const TextStyle(fontSize: 15, color: _subtextColor),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '· $time',
                        style: const TextStyle(fontSize: 15, color: _subtextColor),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),

                  Text(
                    post,
                    style:
                        const TextStyle(fontSize: 15, color: _textColor, height: 1.3),
                  ),
                  const SizedBox(height: 12),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _actionButton(
                          context, Icons.chat_bubble_outline, comments),
                      _actionButton(context, Icons.repeat, retweets),
                      _actionButton(context, Icons.favorite_border, likes),
                      _actionButton(
                          context, Icons.share_outlined, null),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _actionButton(BuildContext context, IconData icon, String? count) {
    return InkWell(
      onTap: () => _MainPageState.showClick(
          context, 'Action $icon clicked!'),
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: Row(
          children: [
            Icon(icon, size: 18, color: _subtextColor),
            if (count != null) const SizedBox(width: 6),
            if (count != null)
              Text(
                count,
                style: const TextStyle(color: _subtextColor, fontSize: 14),
              ),
          ],
        ),
      ),
    );
  }
}

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  static final _trends = [
    {'topic': 'Trending in Tech', 'title': '#Flutter', 'posts': '20.5K posts'},
    {'topic': 'Trending in News', 'title': 'Breaking News', 'posts': '1.2M posts'},
    {'topic': 'Music', 'title': 'New Album', 'posts': '50K posts'},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _trends.length,
      itemBuilder: (context, index) {
        final trend = _trends[index];
        return ListTile(
          title: Text(
            trend['topic']!,
            style: const TextStyle(color: _subtextColor, fontSize: 14),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                trend['title']!,
                style: const TextStyle(
                  color: _textColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              Text(
                trend['posts']!,
                style: const TextStyle(color: _subtextColor, fontSize: 14),
              ),
            ],
          ),
          trailing: const Icon(Icons.more_horiz, color: _subtextColor),
          onTap: () => _MainPageState.showClick(context, 'Trend clicked!'),
        );
      },
    );
  }
}

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ListTile(
          leading: const Icon(Icons.person_add, color: _accentColor),
          title: const Text('New Follower',
              style: TextStyle(fontWeight: FontWeight.bold)),
          subtitle: const Text('@flutter_fan just followed you!'),
          onTap: () =>
              _MainPageState.showClick(context, 'Notification clicked!'),
        ),
        ListTile(
          leading: const Icon(Icons.favorite, color: Colors.pink),
          title: const Text('Post Liked',
              style: TextStyle(fontWeight: FontWeight.bold)),
          subtitle: const Text('@elonmusk liked your post.'),
          onTap: () =>
              _MainPageState.showClick(context, 'Notification clicked!'),
        ),
      ],
    );
  }
}

class MessagesPage extends StatelessWidget {
  const MessagesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ListTile(
          leading: const CircleAvatar(
            backgroundColor: Colors.green,
            child: Text('JD'),
          ),
          title: const Text('John Doe',
              style: TextStyle(fontWeight: FontWeight.bold)),
          subtitle: const Text('Hey, when is the exam?'),
          trailing: const Text('10m ago', style: TextStyle(color: _subtextColor)),
          onTap: () => _MainPageState.showClick(context, 'Message clicked!'),
        ),
        ListTile(
          leading: const CircleAvatar(
            backgroundColor: Colors.purple,
            child: Text('JS'),
          ),
          title: const Text('Jane Smith',
              style: TextStyle(fontWeight: FontWeight.bold)),
          subtitle: const Text('Got the code, thanks!'),
          trailing: const Text('1h ago', style: TextStyle(color: _subtextColor)),
          onTap: () => _MainPageState.showClick(context, 'Message clicked!'),
        ),
      ],
    );
  }
}
