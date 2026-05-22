import 'package:flutter/material.dart';
import 'package:new_app/models/artist.dart';
import 'package:intl/intl.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class ArtistBottomSheet extends StatelessWidget {
  final Artist artist;
  const ArtistBottomSheet({super.key, required this.artist});
  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 1,
      minChildSize: 0.5,
      maxChildSize: 1,
      builder: (context, scrollController) {
        return Container(
          color: const Color(0xFFFFD1DC),
          child: SingleChildScrollView(
            controller: scrollController,
            child: Column(
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.4,
                  width: double.infinity,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: Image.network(
                          "http://127.0.0.1:3000/images/artists/${artist.poster}",
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned.fill(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withValues(alpha: 0.7),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 16,
                        left: 16,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              artist.name!,
                              style: Theme.of(context).textTheme.titleLarge!
                                  .copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(
                                  Icons.label_outline,
                                  color: Colors.white70,
                                  size: 16,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  artist.musicTypes![0],
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  height: MediaQuery.of(context).size.height * 0.1,
                  margin: EdgeInsets.all(30),
                  padding: EdgeInsets.all(10),
                  color: Colors.white,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        DateFormat('EEEE d MMMM', 'fr_FR').format(
                          DateTime.parse(artist.artistProgramme![0].day),
                        ),
                        style: TextStyle(overflow: TextOverflow.ellipsis),
                      ),
                      Row(
                        children: [
                          Icon(Icons.punch_clock),
                          Text(
                            "${artist.artistProgramme![0].timeStart} -> ${artist.artistProgramme![0].timeEnd}",
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Icon(Icons.pin_drop),
                          Text(artist.artistProgramme![0].stage),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  color: Colors.white,
                  padding: EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        artist.countries![0],
                        style: Theme.of(context).textTheme.titleLarge!.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),

                      Text(artist.description![0]),
                      const SizedBox(height: 10),

                      Text(artist.description![1]),
                      const SizedBox(height: 10),

                      Text(artist.description![2]),
                    ],
                  ),
                ),
                YoutubePlayer(
                  controller: YoutubePlayerController(
                    initialVideoId: artist.video!,
                    flags: const YoutubePlayerFlags(
                      autoPlay: false,
                      showLiveFullscreenButton: true,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
