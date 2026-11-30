# Image replacement checklist

Download free photos from **Unsplash** (unsplash.com) or **Pexels** (pexels.com).
Both allow free use. Credit isn't required, but crediting the photographer
is good practice, so note who took each photo as you go.

## How to replace an image

1. Download the photo (the **Medium** or **Large** size is enough).
2. Rename it to **exactly** the file name in the table below.
3. Drop it into the `images/` folder, replacing the old one.
4. When all are done, run (from the site folder):

   ```
   powershell -ExecutionPolicy Bypass -File tools\prepare-images.ps1
   ```

   This shrinks big photos to web size and fixes the sizes in the HTML.
5. Fill in the **Photo Credits** block at the bottom of `about.html`
   (uncomment it, then add one line per photo).

**Tip:** pick **landscape** (wide) photos. Cards crop to a 16:10 shape.

## Photos needed

| File name | Used on | Search for | Photographer / site |
|---|---|---|---|
| `mechanic.jpg` | Home: full-screen background | "mechanic garage", "car workshop" | |
| `byd.jpg` | Cars: wide top banner (**must be landscape**) | "electric car", "EV charging" | |
| `collection.jpg` | Home card + About | "cars parked", "car lineup" | |
| `car-repair.jpg` | Home card | "mechanic engine" | |
| `charging.jpg` | Cars | "electric car charging" | |
| `safety.jpg` | Cars | "car dashboard", "car interior" | |
| `tesla.jpg` | Cars + News | "Tesla" | |
| `car-refueling.jpg` | Maintenance | "gas station refuel" | |
| `body-repair.jpg` | Maintenance | "car body repair", "car paint shop" | |
| `audi-q7.jpg` | Reviews | "Audi Q7" (or "Audi SUV") | |
| `mercedes-c220.jpg` | Reviews | "Mercedes C-Class" | |
| `bmw-m3.jpg` | Reviews + Home card | "BMW M3" | |
| `tesla-model-s.jpg` | Reviews | "Tesla Model S" | |
| `ford-mustang-gt.jpg` | Reviews | "Ford Mustang" | |
| `volkswagen.jpg` | News | "Volkswagen" | |
| `lexus.jpg` | News | "Lexus SUV" | |
| `land-rover.jpg` | News | "Land Rover Defender" | |
| `porsche.jpg` | News + Home card | "Porsche Taycan", "Porsche" | |
| `bmw.jpg` | News | "BMW" | |

If you can't find an exact model, a photo of the same brand is fine. Just
update the image's `alt` text in the HTML to describe what it actually shows.
