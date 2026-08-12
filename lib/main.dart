import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(textTheme: GoogleFonts.montserratTextTheme()),
      home: const MembershipCard(),
    );
  }
}

class MembershipCard extends StatelessWidget {
  const MembershipCard({super.key});

  Future<void> openFacebook() async {
    final Uri url = Uri.parse(
      'https://www.facebook.com/CentralPhilippineUniversity.CPU',
    );

    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Membership Card')),

      body: Center(
        child: Container(
          width: 400,
          margin: const EdgeInsets.all(20),
          padding: const EdgeInsets.all(20),

          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.red, width: 2),
            boxShadow: const [BoxShadow(blurRadius: 10, color: Colors.grey)],
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'CENTRAL PHILIPPINE UNIVERSITY',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),

              const Text(
                'Student Membership Card',
                style: TextStyle(color: Colors.grey, fontSize: 13),
              ),

              const SizedBox(height: 15),

              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.black, width: 1.0),
                ),
                child:
                    ClipOval(
                      child: CachedNetworkImage(
                        imageUrl:
                            'https://scontent.fmnl13-2.fna.fbcdn.net/v/t39.30808-1/337137592_224409646792376_1916369388606913016_n.jpg?stp=cp6_dst-jpg_tt6&cstp=mx2048x2048&ctp=s200x200&_nc_cat=102&_nc_map=urlgen_bucketless&ccb=1-7&_nc_sid=e99d92&_nc_eui2=AeEl0O63xYKkzosX1Cwm69GFzldkXCuA5TbOV2RcK4DlNtfmAP9JZ3iu5cNov1_I8AYUATVmBwroJXpxMuBhcw4t&_nc_ohc=44J_QX7CexkQ7kNvwGWey1v&_nc_oc=AdqT32DxvOZ4a295LPZKHQI0tx1m9YtjpUqCt2TnM7OG_ejRUJEMvcKg-QilCpGAVJjAsH3eo45cYbhGcYyaqI3W&_nc_zt=24&_nc_ht=scontent.fmnl13-2.fna&_nc_gid=Tn7M1DVx2jE-YDq_tCFQ7g&_nc_ss=7b2a8&oh=00_AQFmn1XvyxQDFnpDtD-Pcn95PXO5HK2l1xEGOPo0cqQwGg&oe=6A825F5D',
                        width: 150,
                        height: 150,
                        fit: BoxFit.cover,

                        errorWidget: (context, url, error) {
                          return const Icon(
                            Icons.person,
                            size: 60,
                            color: Colors.grey,
                          );
                        },
                      ),
                    ),
              ),

              const SizedBox(height: 15),

              const Text(
                'Recca Lee Pendioday',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const Text('BS Software Engineering'),

              const SizedBox(height: 20),

              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Member ID'),
                        Text(
                          '23-2977-09',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),

                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Status'),
                        Text(
                          'Active',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: openFacebook,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 25,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Visit CPU Facebook'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
