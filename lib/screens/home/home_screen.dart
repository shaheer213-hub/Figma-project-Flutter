import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  Widget _categoryAvatar(String imageUrl, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: Image.network(
              imageUrl,
              height: 56,
              width: 56,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _flatHeelsCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: EdgeInsets.all(16),
      child: Row(
        children: [
          Image.network(
            'https://instagram.fkhi6-2.fna.fbcdn.net/v/t51.2885-19/554750622_17856128604533615_3160946503204542005_n.jpg?stp=dst-jpg_s150x150_tt6&efg=eyJ2ZW5jb2RlX3RhZyI6InByb2ZpbGVfcGljLmRqYW5nby4xMDgwLmMyIn0&_nc_ht=instagram.fkhi6-2.fna.fbcdn.net&_nc_cat=111&_nc_oc=Q6cZ2QHw5Frx62TQMCZUYYjsUfh2zweUu7BGu7MTUsewXatamG896KHZQCBlBQbYzDHZzFc&_nc_ohc=r4XzAUEtTAkQ7kNvwFhXzrl&_nc_gid=OoAebLAg9mmwyWikbRGe6w&edm=ALGbJPMBAAAA&ccb=7-5&oh=00_AfaGU0GkewUs150-PtAKXJJEgQ4dpO11Gdw9l80I8RAyVA&oe=68DC944F&_nc_sid=7d3ac5',
            width: 140,
            height: 160,
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Flat and Heels',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Text('Stand a chance to get rewarded'),
              ],
            ),
          ),
          SizedBox(
            height: 36,
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.pink,
                side: BorderSide(color: Colors.pink, width: 2),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: EdgeInsets.symmetric(horizontal: 18),
              ),
              onPressed: () {},
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Visit now'),
                  SizedBox(width: 12),
                  Icon(Icons.arrow_forward, size: 18),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  const HomeScreen({super.key});

  Widget _sectionCard({
    required Color? color,
    required String title,
    required String subtitle,
    required String buttonText,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 4),
                Text(subtitle, style: TextStyle(color: Colors.white)),
              ],
            ),
          ),
          SizedBox(
            height: 36,
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: BorderSide(color: Colors.white, width: 2),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: EdgeInsets.symmetric(horizontal: 18),
              ),
              onPressed: () {},
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(buttonText.replaceAll('→', '').trim()),
                  SizedBox(width: 12),
                  Icon(Icons.arrow_forward, size: 18),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _specialOfferCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.green[200],
        borderRadius: BorderRadius.circular(16),
      ),
      padding: EdgeInsets.all(16),
      child: Row(
        children: [
          Icon(Icons.local_offer, color: Colors.white, size: 48),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Special Offers',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Get exclusive discounts on selected items!',
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 36,
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: BorderSide(color: Colors.white, width: 2),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: EdgeInsets.symmetric(horizontal: 18),
              ),
              onPressed: () {},
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Shop now'),
                  SizedBox(width: 12),
                  Icon(Icons.arrow_forward, size: 18),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 211, 208, 208),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Menu icon
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: Icon(Icons.menu, color: Colors.black),
                onPressed: () {},
              ),
            ),
            // Logo and text
            Row(
              children: [
                Image.network(
                  'https://instagram.fkhi6-2.fna.fbcdn.net/v/t51.2885-19/552235983_17856122652533615_2814946181397539853_n.jpg?stp=dst-jpg_s150x150_tt6&efg=eyJ2ZW5jb2RlX3RhZyI6InByb2ZpbGVfcGljLmRqYW5nby4xMDgwLmMyIn0&_nc_ht=instagram.fkhi6-2.fna.fbcdn.net&_nc_cat=111&_nc_oc=Q6cZ2QGXT6OECaQ6QdiID9tcE3FYWQu68Njt_ORXyV_msqAM26EOC4CbTvVFk62mtGZaOyw&_nc_ohc=H_UsU1R9E4EQ7kNvwGtVP3c&_nc_gid=vnJoSIassUFv-PmAXYyZog&edm=ALGbJPMBAAAA&ccb=7-5&oh=00_AfbNlunid-7QgJVNs0eA8MSJLyG8Zh4XXUk2Uu3zAGL8qg&oe=68DCAB63&_nc_sid=7d3ac5', // Make sure this asset exists and is declared in pubspec.yaml
                  width: 42,
                  height: 42,
                ),
                Text(
                  'Stylish',
                  style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.w500,
                    fontSize: 30,
                  ),
                ),
              ],
            ),
            // Avatar
            CircleAvatar(
              backgroundImage: NetworkImage(
                "https://instagram.fkhi6-2.fna.fbcdn.net/v/t51.2885-19/553748298_17856123348533615_6138276936293405132_n.jpg?stp=dst-jpg_s150x150_tt6&efg=eyJ2ZW5jb2RlX3RhZyI6InByb2ZpbGVfcGljLmRqYW5nby4xMDgwLmMyIn0&_nc_ht=instagram.fkhi6-2.fna.fbcdn.net&_nc_cat=111&_nc_oc=Q6cZ2QEKDs9tFZNH2IN8WOU377PfsQZX5YS-BPwm_ia5in1Y5tpmG-thrZd5WiEoO_qiF68&_nc_ohc=iyNWSLmVZ0kQ7kNvwHWdziw&_nc_gid=B2bwpQShJMKAXpwwPbHxzg&edm=ALGbJPMBAAAA&ccb=7-5&oh=00_AfZm__WEnZfLv82Bw7BbQ2ekQSkLGa2aSuA8MQW35N4AHA&oe=68DC90A3&_nc_sid=7d3ac5",
              ),
              //backgroundColor: Colors.red[300],
              //child: Icon(Icons.person, color: Colors.black),
            ),
          ],
        ),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          // Category avatars
          SizedBox(height: 16),
          SizedBox(
            height: 80,
            child: Center(
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _categoryAvatar(
                    'https://instagram.fkhi6-2.fna.fbcdn.net/v/t51.2885-19/553865218_17856123543533615_2320801922772834529_n.jpg?stp=dst-jpg_s150x150_tt6&efg=eyJ2ZW5jb2RlX3RhZyI6InByb2ZpbGVfcGljLmRqYW5nby4xMDgwLmMyIn0&_nc_ht=instagram.fkhi6-2.fna.fbcdn.net&_nc_cat=111&_nc_oc=Q6cZ2QHtVZ3FlRcAZax6JSqmBzKv0vJpB2h7a2LT5eoOAUsg-omdR_dakrQdG0ED0KyC24k&_nc_ohc=1vaqXQJp4F8Q7kNvwEc20JO&_nc_gid=-GS4CY7m5qfkbDa6cUWUOA&edm=ALGbJPMBAAAA&ccb=7-5&oh=00_AfafbZSUAAMBQ1STjgs1FpVDggywwwtP8Rxh82rJ9656Jg&oe=68DC959A&_nc_sid=7d3ac5',
                    'Beauty',
                  ),
                  SizedBox(width: 28),
                  _categoryAvatar(
                    'https://instagram.fkhi6-2.fna.fbcdn.net/v/t51.2885-19/553500961_17856125280533615_3491856874821347000_n.jpg?stp=dst-jpg_s150x150_tt6&efg=eyJ2ZW5jb2RlX3RhZyI6InByb2ZpbGVfcGljLmRqYW5nby4xMDgwLmMyIn0&_nc_ht=instagram.fkhi6-2.fna.fbcdn.net&_nc_cat=111&_nc_oc=Q6cZ2QFKNPdxJ7HdvZ-v31y7TC_Aofj-RZdDwVwEeEAkseOqeMbgTboq3ubzqKOyMwwH_9E&_nc_ohc=P7nw5-2eU7MQ7kNvwE3bnWO&_nc_gid=2Xx92Ty_Vd-CBJJu2L9iOA&edm=ALGbJPMBAAAA&ccb=7-5&oh=00_AfaETiDWEk9h8XLbeAfU9cO28oecGPo0rZFn8eM72ZaniQ&oe=68DC89A7&_nc_sid=7d3ac5',
                    'Fashion',
                  ),
                  SizedBox(width: 28),
                  _categoryAvatar(
                    'https://instagram.fkhi6-2.fna.fbcdn.net/v/t51.2885-19/554691119_17856125502533615_4374858073778091872_n.jpg?stp=dst-jpg_s150x150_tt6&efg=eyJ2ZW5jb2RlX3RhZyI6InByb2ZpbGVfcGljLmRqYW5nby4xMDgwLmMyIn0&_nc_ht=instagram.fkhi6-2.fna.fbcdn.net&_nc_cat=111&_nc_oc=Q6cZ2QG2hwMyyiZYE3en2cRpnNbDUD_preRl0QmP5a4ATetYguH1oiRXwyRfKMJ50Eh-PLY&_nc_ohc=tpP7d7-9rQoQ7kNvwFE2pSD&_nc_gid=VrpYf2zomc24lGxIXjW9GA&edm=ALGbJPMBAAAA&ccb=7-5&oh=00_AfZ6GSGJUsDJHw1hlsxjnZkg2r_3CsTkwtPXXsvz5IBP4Q&oe=68DC862B&_nc_sid=7d3ac5',
                    'Kids',
                  ),
                  SizedBox(width: 28),
                  _categoryAvatar(
                    'https://instagram.fkhi6-2.fna.fbcdn.net/v/t51.2885-19/554468177_17856125634533615_5562289349672906878_n.jpg?stp=dst-jpg_s150x150_tt6&efg=eyJ2ZW5jb2RlX3RhZyI6InByb2ZpbGVfcGljLmRqYW5nby4xMDgwLmMyIn0&_nc_ht=instagram.fkhi6-2.fna.fbcdn.net&_nc_cat=111&_nc_oc=Q6cZ2QHod1y4ly5sGMJKntcdh1JpXYBLO5u_XcNtcLFip8Z1EfkoeckPWKVE0am7FBbXZCA&_nc_ohc=ZvyC5AhnkS4Q7kNvwGCm18X&_nc_gid=gasKJztM7tLxEWWFZKfM8g&edm=ALGbJPMBAAAA&ccb=7-5&oh=00_AfZ2cEIf1sCzDrICSjbCfPxNtiOV85xlPyRGwsJHJEkmeQ&oe=68DC964E&_nc_sid=7d3ac5',
                    'Mens',
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 40),
          // Offer card
          Container(
            padding: EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.pink[200],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '50-40% OFF',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Now in (product)\nAll colours',
                  style: TextStyle(color: Colors.white),
                ),
                SizedBox(height: 16),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                  ),
                  onPressed: () {},
                  child: Text(
                    'Shop Now →',
                    style: TextStyle(color: Colors.pink),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 16),
          // Deal of the Day
          _sectionCard(
            color: Colors.blue[300],
            title: 'Deal of the Day',
            subtitle: '22h 55m 20s remaining',
            buttonText: 'View all →',
          ),
          SizedBox(height: 16),
          // Special Offers
          _specialOfferCard(),
          SizedBox(height: 16),
          // Flat and Heels
          _flatHeelsCard(),
          SizedBox(height: 16),
          // Trending Products
          _sectionCard(
            color: Colors.pink[200],
            title: 'Trending Products',
            subtitle: 'Last Date 29/02/22',
            buttonText: 'View all →',
          ),
          SizedBox(height: 16),
          // New Arrivals
          Container(
            decoration: BoxDecoration(
              color: Colors.orange[100],
              borderRadius: BorderRadius.circular(16),
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                  child: Image.network(
                    'https://instagram.fkhi6-2.fna.fbcdn.net/v/t51.2885-19/554062457_17856129285533615_1012570617571272732_n.jpg?stp=dst-jpg_s150x150_tt6&efg=eyJ2ZW5jb2RlX3RhZyI6InByb2ZpbGVfcGljLmRqYW5nby4xMDgwLmMyIn0&_nc_ht=instagram.fkhi6-2.fna.fbcdn.net&_nc_cat=111&_nc_oc=Q6cZ2QGwaCqs7g4UxwhrrZQUR6uXSVI3K04WQtAHHeWkEokqdmN9FVEig6A0dy5iRrGKyF0&_nc_ohc=_F_p0u4GOuoQ7kNvwE1m-Il&_nc_gid=nzc4clEAnxEneq0ZnSQ34A&edm=ALGbJPMBAAAA&ccb=7-5&oh=00_AfZzQNuhkyPHuzowaC3RRSu2fr-JPLq_2uOkIkdTp-Gj5w&oe=68DCB2EB&_nc_sid=7d3ac5',
                    height: 120,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'New Arrivals',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Text("Summer' 25 Collections"),
                        ],
                      ),
                      SizedBox(
                        height: 36,
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.pink,
                            side: BorderSide(color: Colors.pink, width: 2),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            padding: EdgeInsets.symmetric(horizontal: 18),
                          ),
                          onPressed: () {},
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('View all'),
                              SizedBox(width: 12),
                              Icon(Icons.arrow_forward, size: 18),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
