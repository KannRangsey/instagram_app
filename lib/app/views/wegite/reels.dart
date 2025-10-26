import 'package:flutter/material.dart';

class Reels extends StatefulWidget {
  const Reels({super.key});

  @override
  State<Reels> createState() => _ReelsState();
}

class _ReelsState extends State<Reels> {
  final List<String> reels = List.generate(10, (index) => 'Likes ${index + 1}');

  bool isadd = false;

  bool islike = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: reels.length,
        itemBuilder: (context, index) {
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.black,
            ),
            height: 900, // Reel height
            margin: const EdgeInsets.symmetric(vertical: 5),
            child: Stack(
              children: [
                // Background image
                Positioned.fill(
                  child: Image.network(
                    "https://i.pravatar.cc/100?random=$index",
                    fit: BoxFit.cover,
                  ),
                ),

                // Right-side actions (centered)
                Positioned(
                  right: 12,
                  top: 100,
                  bottom: 100,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Profile picture
                      Stack(
                        children: [
                          CircleAvatar(
                            radius: 25,
                            backgroundImage: NetworkImage(
                              "https://i.pravatar.cc/100?img=$index",
                            ),
                          ),
                          Positioned(
                            left: 30,
                            top: 30,
                            child: GestureDetector(
                              onTap: () {
                                isadd = !isadd;
                                (context as Element).markNeedsBuild();
                              },
                              child: Container(
                                width: 20,
                                height: 20,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: isadd ? Colors.red : Colors.blue,
                                ),
                                child: Icon(
                                  isadd ? Icons.check : Icons.add,
                                  color: Colors.white,
                                  size: 16, // smaller than container
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),

                      GestureDetector(
                        child: Icon(
                          Icons.favorite,
                          size: 40,
                          color: islike ? Colors.red : Colors.white,
                        ),
                        onTap: () {
                          islike = !islike;
                          (context as Element).markNeedsBuild();
                        },
                      ),
                      Text(
                        reels[index],
                        style: const TextStyle(color: Colors.white),
                      ),

                      const SizedBox(height: 20),
                      const Icon(Icons.comment, size: 40, color: Colors.white),
                      Text(
                        Localizations.localeOf(context).toString() == 'en_US'
                            ? 'Comment'
                            : 'Comentario',
                        style: const TextStyle(color: Colors.white),
                      ),

                      const SizedBox(height: 20),
                      const Icon(Icons.share, size: 40, color: Colors.white),
                      Text(
                        Localizations.localeOf(context).toString() == 'en_US'
                            ? 'Share'
                            : 'Compartir',
                        style: const TextStyle(color: Colors.white),
                      ),

                      const SizedBox(height: 20),
                      const Icon(Icons.send, size: 40, color: Colors.white),
                      Text(
                        Localizations.localeOf(context).toString() == 'en_US'
                            ? 'Send'
                            : 'Guardar',
                        style: const TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),

                // Bottom info (username, caption, music)
                Positioned(
                  left: 12,
                  right: 80, // leave space for action icons
                  bottom: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "@username",
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        Localizations.localeOf(context).toString() == 'en_US'
                            ? "This is a description of the reel."
                            : "Esta es una descripción del rollo.",
                        style: const TextStyle(color: Colors.white),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 5),
                      Row(
                        children: [
                          const Icon(
                            Icons.music_note,
                            color: Colors.white,
                            size: 18,
                          ),
                          const SizedBox(width: 5),
                          Expanded(
                            child: Text(
                              Localizations.localeOf(context).toString() ==
                                      'en_US'
                                  ? "Original Audio - Artist Name"
                                  : "Audio Original - Nombre del Artista",
                              style: const TextStyle(color: Colors.white),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
