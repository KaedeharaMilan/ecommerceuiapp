import 'package:flutter/material.dart'; // Mengimpor pustaka Flutter Material Design

void main() {
  runApp(
    MyApp(),
  ); // Menjalankan aplikasi dengan widget MyApp sebagai tampilan utama
}

// Widget utama aplikasi, bersifat statis (tidak berubah saat dijalankan)
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Widgets Demo', // Judul aplikasi
      home: Scaffold(
        // Struktur utama layar
        appBar: AppBar(
          title: Text(
            'Demo Widget Lengkap',
          ), // Judul yang muncul di bagian atas
        ),

        // Isi dari halaman utama
        body: Padding(
          padding: const EdgeInsets.all(
            16.0,
          ), // Memberi jarak di seluruh sisi sebesar 16
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start, // Posisi horizontal dimulai dari kiri
            children: [
              // ====== Widget Text ======
              Text(
                'Ini adalah Text', // Teks yang ditampilkan
                style: TextStyle(
                  fontSize: 20, // Ukuran huruf
                  fontWeight: FontWeight.bold, // Huruf tebal
                ),
              ),

              SizedBox(height: 16), // Memberi jarak ke bawah sejauh 16 pixel
              // ====== Widget Image ======
              Center(
                child: Image.asset(
                  'assets/image/pic2.jpg', // Gambar dari aset lokal
                  height: 100, // Tinggi gambar
                ),
              ),

              SizedBox(height: 16), // Jarak antar widget
              // ====== Row: Icon dan Text ======
              Row(
                children: [
                  Icon(
                    Icons.star, // Ikon bintang
                    color: Colors.amber, // Warna kuning
                  ),
                  SizedBox(width: 8), // Jarak antara ikon dan teks
                  Text('Ini Icon Bintang'), // Teks di sebelah ikon
                ],
              ),

              SizedBox(height: 16), // Jarak antar widget
              // ====== Container ======
              Container(
                padding: EdgeInsets.all(12), // Padding dalam container
                color: Colors.blue[100], // Warna latar container
                child: Text(
                  'Ini di dalam Container', // Teks dalam container
                  style: TextStyle(fontSize: 16), // Ukuran font
                ),
              ),

              SizedBox(height: 16), // Jarak antar widget
              // ====== Row: 3 Jenis Button ======
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceAround, // Tombol diberi jarak merata
                children: [
                  // Tombol jenis Elevated (timbul)
                  ElevatedButton(
                    onPressed: () {}, // Aksi saat ditekan (kosong)
                    child: Text('Elevated'), // Teks pada tombol
                  ),

                  // Tombol jenis Text (tanpa border)
                  TextButton(
                    onPressed: () {}, // Aksi saat ditekan (kosong)
                    child: Text('Text'),
                  ),

                  // Tombol jenis Outlined (bergaris tepi)
                  OutlinedButton(
                    onPressed: () {}, // Aksi saat ditekan (kosong)
                    child: Text('Outlined'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}