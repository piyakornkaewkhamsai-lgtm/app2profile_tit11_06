import 'package:flutter/material.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  int _post = 24;
  String _followers = "1.5M";
  int _following = 500;
  String _status = "ติดตาม";
  bool _isFollower = false;
  bool _isIconGrid = true;
  bool _isIconPersonPin = false;
  String _pic1 =
      "https://media.tenor.com/cJ3q4osVwEgAAAAM/detective-detective-conan.gif";
  String _pic2 =
      "https://i.pinimg.com/originals/c2/80/fa/c280fa2c3d88746c85a433243dc0c6f0.gif";
  String _pic3 =
      "https://i.pinimg.com/originals/89/86/ea/8986eabfada341bff265f388559573d9.gif";

  int getFollowing() => _following;
  int getPost() => _post;
  String getFollowers() => _followers;

  Widget _textCount(String count) {
    return Text(
      count,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }

  Widget _textLabel(String label) {
    return Text(
      label,
      style: const TextStyle(fontSize: 14, color: Colors.grey),
    );
  }

  Widget _buildStatColumn(String count, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _textCount(count),
        const SizedBox(height: 4),
        _textLabel(label),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 45,
                backgroundImage: AssetImage("assets/7bb9cce7-ca70-437d-a09a-6f20da174edf (1).jpg"),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildStatColumn("${getPost()}", "โพสต์"),
                    _buildStatColumn(getFollowers(), "ผู้ติดตาม"),
                    _buildStatColumn("${getFollowing()}", "กำลังติดตาม"),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Text(
            "นางสาวปิยากร แก้วคำไสย์",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            "I Like Chinese",
            style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            "I really love drawing.",
            style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
          ),
          Row(
            children: [
              Expanded(
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: _isFollower ? Colors.grey : Colors.black,
                    foregroundColor: _isFollower ? Colors.black : Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    setState(() {
                      _isFollower = !_isFollower;
                      _status == "ติดตาม"
                          ? _status = "เลิกติดตาม"
                          : _status = "ติดตาม";
                      _followers == "1.5M"
                          ? _followers = "1.6M"
                          : _followers = "1.5M";
                    });
                  },
                  child: Text(_status),
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {},
                  child: const Text(
                    "ข้อความ",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                onPressed: () {
                  setState(() {
                    if (_isIconPersonPin) {
                      _isIconGrid = !_isIconGrid;
                      _isIconPersonPin = false;
                      _pic1 = "https://media.tenor.com/cJ3q4osVwEgAAAAM/detective-detective-conan.gif";
                      _pic2 = "https://i.pinimg.com/originals/c2/80/fa/c280fa2c3d88746c85a433243dc0c6f0.gif";
                      _pic3 = "https://i.pinimg.com/originals/89/86/ea/8986eabfada341bff265f388559573d9.gif";
                      if (!_isIconPersonPin) {
                        _isIconGrid = true;
                      }
                    }
                    if (!_isIconGrid) {
                      _isIconPersonPin = false;
                    }
                  });
                },
                icon: Icon(
                  Icons.grid_on,
                  color: _isIconGrid ? Colors.black : Colors.grey,
                ),
              ),
              IconButton(
                onPressed: () {
                  setState(() {
                    if (_isIconGrid) {
                      _isIconPersonPin = !_isIconPersonPin;
                      _isIconGrid = false;
                      _pic1 = "https://i.pinimg.com/originals/69/20/50/69205023d6e4d6d343028421b1b1b185.gif";
                      _pic2 = "https://i.pinimg.com/originals/55/16/9f/55169fdb5a817bba35bb6a7caa20c4ff.gif";
                      _pic3 = "https://i.pinimg.com/originals/b6/99/ed/b699ed21dd65bd6de4c6c721a69f8280.gif";
                      if (!_isIconGrid) {
                        _isIconPersonPin = true;
                      }
                    }
                    if (_isIconPersonPin) {
                      _isIconGrid = false;
                    }
                  });
                },
                icon: Icon(
                  Icons.person_pin,
                  color: _isIconPersonPin ? Colors.black : Colors.grey,
                ),
              ),
            ],
          ),
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            children: [
              Image.network(_pic1, width: 250, height: 250, fit: BoxFit.cover),
              Image.network(_pic2, width: 250, height: 250, fit: BoxFit.cover),
              Image.network(_pic3, width: 250, height: 250, fit: BoxFit.cover),
            ],
          ),
        ],
      ),
    );
  }
}
