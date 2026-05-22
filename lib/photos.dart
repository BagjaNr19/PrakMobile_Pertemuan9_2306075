import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'provider/photo_provider.dart';

class PhotoPage extends StatefulWidget {
  const PhotoPage({super.key});

  @override
  State<PhotoPage> createState() => _PhotoPageState();
}

class _PhotoPageState extends State<PhotoPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PhotoProvider>().fetchPhotos();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Daftar Foto",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        backgroundColor: Colors.lightBlue,
        automaticallyImplyLeading: false,
      ),
      body: Consumer<PhotoProvider>(
        builder: (context, photoProvider, child) {
          if (photoProvider.isLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (photoProvider.errorMessage.isNotEmpty) {
            return Center(child: Text('Error: ${photoProvider.errorMessage}'));
          } else if (photoProvider.photos.isEmpty) {
            return Center(child: Text('Tidak ada foto.'));
          } else {
            return ListView.builder(
              itemCount: photoProvider.photos.length,
              itemBuilder: (context, index) {
                final photo = photoProvider.photos[index];
                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    title: Text(photo.author),
                    subtitle: Image.network(photo.url),
                    // leading: CircleAvatar(child: Text(photo.id.toString())),
                  ),
                );
              },
            );
          }
        },
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          FloatingActionButton(
            onPressed: () {
              Navigator.pushNamed(context, '/');
            },
            child: Icon(Icons.home),
          ),
          FloatingActionButton(
            onPressed: () {
              Navigator.pushNamed(context, '/photos');
            },
            child: Icon(Icons.photo),
          ),
        ],
      ),
    );
  }
}
