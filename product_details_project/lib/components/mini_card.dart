import 'package:material_ui/material_ui.dart';

class MiniCard extends StatelessWidget {
  final String name;
  final String tagline;
  final String price;
  final String imageURL;
  final VoidCallback? onRemove;
  const new({
    super.key, 
    required this.name,
    required this.tagline,
    required this.price,
    required this.imageURL,
    this.onRemove
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsetsGeometry.symmetric(vertical: 10.0),

        child: Row(
          children: [
            Container(
              margin: EdgeInsets.all(20),
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 24),
              decoration: BoxDecoration(
                color: Colors.grey.shade800,
                borderRadius: BorderRadius.circular(12),
                image: imageURL.isNotEmpty 
                ? DecorationImage(
                  image: NetworkImage(imageURL),
                  fit: BoxFit.contain
                  ) 
                : null,
                boxShadow: [
                  BoxShadow(
                    blurRadius: 10,
                    color: Colors.black26,
                    offset: Offset(0, 8),
                  )
                ]
              ),
              child: imageURL.isEmpty
              ? const Icon(Icons.image, color: Colors.grey)
              : null,
            ),

            SizedBox(width: 16,),
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontStyle: FontStyle.italic,
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                    Text(
                      tagline,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontStyle: FontStyle.italic,
                        fontSize: 13,
                        color: Colors.grey,
                      )
                    ),
                  ],
              )
            ),
            
            Text(
              price,
              style: TextStyle(
                color: Colors.grey.shade700,
                fontSize: 14,
              ),
            ),

            SizedBox(width: 16,),

            IconButton(
              onPressed: onRemove, 
              icon: const Icon(Icons.remove_circle_outline),
              color: Colors.grey,
            )


          ],
        ),
    );
  }
}