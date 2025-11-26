import 'package:flutter/material.dart';

class CleanHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            // ------------------ SCROLLABLE MIDDLE CONTENT ------------------
            Positioned.fill(
              top: 90,
              bottom: 75,
              child: SingleChildScrollView(
                child: Center(
                  child: SizedBox(
                    width: 390,
                    height: 1150,
                    child: Stack(
                      children: [
                        _TopBlueContainer(),
                        _ServiceHeader(),
                        _ServiceLeftCard(),
                        _ServiceRightCard(),
                        _SmallBox1(),
                        _SmallBox2(),
                        _SmallBox3(),
                        _SmallBox4(),
                        _SmallBox5(),
                        _MidWhiteContainer(),
                        _BottomGreyContainer(),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // ------------------ FIXED TOP BAR ------------------
            _TopBar(),

            // ------------------ FIXED BOTTOM BAR ------------------
            _BottomNavBar(),
          ],
        ),
      ),
    );
  }
}

// --------------------------- TOP BAR ---------------------------
class _TopBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: 90,
        decoration: BoxDecoration(
          color: Color(0xFF073477),
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(10),
            bottomRight: Radius.circular(10),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ---------------- ROW 1 ----------------
              Row(
                children: [
                  Icon(Icons.location_on, color: Colors.white, size: 30),
                  SizedBox(width: 6),
                  Text(
                    'Home',
                    style: TextStyle(
                      fontFamily: 'Chillax',
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Spacer(),
                  Padding(
                    padding: EdgeInsets.only(top: 10),
                    child: Icon(Icons.notifications, color: Colors.white, size: 30),
                  ),
                ],
              ),

              Text(
                '52 Dr Ambedkar Road , Kar...',
                style: TextStyle(
                  color: Colors.white70,
                  fontFamily: 'Chillax',
                  fontSize: 12,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --------------------------- TOP BLUE BOX ---------------------------
class _TopBlueContainer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 121 - 90,
      left: 16,
      child: Container(
        width: 359,
        height: 187,
        decoration: BoxDecoration(
          color: Color(0xFFE9F3FF),
          borderRadius: BorderRadius.circular(13),
        ),
      ),
    );
  }
}

// --------------------------- SERVICE HEADER ---------------------------
class _ServiceHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 325 - 90,
      left: 16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Our Services',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              fontFamily: 'Chillax',
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Book hourly and avail multiple Services',
            style: TextStyle(
              fontSize: 12,
              color: Colors.black,
              fontWeight: FontWeight.w500,
              fontFamily: 'Chillax',
            ),
          ),
        ],
      ),
    );
  }
}

// --------------------------- 2 BIG SERVICE BOXES ---------------------------
class _ServiceLeftCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 410 - 90,
      left: 16,
      child: Container(
        width: 172,
        height: 87,
        decoration: _serviceCardDecoration(),
      ),
    );
  }
}

class _ServiceRightCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 410 - 90,
      left: 203,
      child: Container(
        width: 172,
        height: 87,
        decoration: _serviceCardDecoration(),
      ),
    );
  }
}

BoxDecoration _serviceCardDecoration() {
  return BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(15),
    border: Border.all(width: 1, color: Color(0xFFE6E6E6)),
    boxShadow: [
      BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
    ],
  );
}

// --------------------------- SMALL BOXES ROW ---------------------------
Widget _smallBox() {
  return Container(
    width: 63,
    height: 87,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(width: 1, color: Color(0xFFE6E6E6)),
      boxShadow: [
        BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
      ],
    ),
  );
}

class _SmallBox1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 514 - 90,
      left: 16,
      child: _smallBox(),
    );
  }
}

class _SmallBox2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 514 - 90,
      left: 16 + 63 + 10,
      child: _smallBox(),
    );
  }
}

class _SmallBox3 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 514 - 90,
      left: 16 + (63 + 10) * 2,
      child: _smallBox(),
    );
  }
}

class _SmallBox4 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 514 - 90,
      left: 16 + (63 + 10) * 3,
      child: _smallBox(),
    );
  }
}

class _SmallBox5 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 514 - 90,
      left: 16 + (63 + 10) * 4,
      child: _smallBox(),
    );
  }
}

// --------------------------- MIDDLE WHITE BOX ---------------------------
class _MidWhiteContainer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 640 - 90,
      left: 15,
      child: Container(
        width: 359,
        height: 152,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(width: 0, color: Colors.transparent),
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 4)),
          ],
        ),
      ),
    );
  }
}

// --------------------------- BOTTOM GREY BOX ---------------------------
class _BottomGreyContainer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 828 - 90,
      left: 15,
      child: Container(
        width: 360,
        height: 218,
        decoration: BoxDecoration(
          color: Color(0xFFF5F7FA),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(width: 0, color: Colors.transparent),
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3)),
          ],
        ),
      ),
    );
  }
}

// --------------------------- BOTTOM NAV BAR ---------------------------
class _BottomNavBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: 75,
        decoration: BoxDecoration(
          color: Color(0xFF073477),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(15),
            topRight: Radius.circular(15),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _navItem(
              Icons.home,
              "Home",
            ),
            _navItem(Icons.bookmark_border, "Bookings"),
            _navItem(Icons.person_outline, "Profile"),
          ],
        ),
      ),
    );
  }

  Widget _navItem(
    IconData icon,
    String label,
  ) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: Colors.white),
        SizedBox(height: 4),
        Text(label,
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontFamily: 'Chillax',
            )),
      ],
    );
  }
}
