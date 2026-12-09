import 'package:material_ui/material_ui.dart';

class MiniCard extends StatelessWidget {
  final String make;
  final String model;
  final int year;
  final int price;
  final String imageURL;
  final VoidCallback? onRemove;
  const new({
    super.key, 
    required this.make,
    required this.model,
    required this.year,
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
                      make,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontStyle: FontStyle.italic,
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),

                    SizedBox(width: 8,),

                    Text(
                      model,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontStyle: FontStyle.italic,
                        fontSize: 12,
                        color: Colors.grey,
                      )
                    ),
                    
                    SizedBox(width: 8,),
                    
                    Text(
                      year.toString(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontStyle: FontStyle.italic,
                        fontSize: 12,
                        color: Colors.grey,
                      )
                    ),
                    
                  ],
              )
            ),
            
            Text(
              "${price.toString()} €",
              style: TextStyle(
                color: Colors.indigo.shade700,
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