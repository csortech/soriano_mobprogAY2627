# soriano_mobprog

## Lab Activity 1: Discussion

In newsfeed_card.dart, I used the hasImage flag and imageUrl property to control whether a post displays a photo. If hasImage is true and an image path or URL is provided, it displays a rounded image using Image.network with a Placeholder fallback incase if the image fails to load. If there is no image, it just renders a small SizedBox so text-only posts don't have an awkward empty space.