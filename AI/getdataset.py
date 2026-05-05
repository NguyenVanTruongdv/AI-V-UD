import os
import shutil
import random

src = r"E:\dataset\archive\lfw-deepfunneled\lfw-deepfunneled"
dst = r"E:\HK2_2025_2026\AI\dataset"

os.makedirs(dst, exist_ok=True)

target_people = 50
max_images = 30

people = []

# 🔥 lọc người >= 30 ảnh
for person in os.listdir(src):
    person_path = os.path.join(src, person)

    if not os.path.isdir(person_path):
        continue

    images = os.listdir(person_path)

    if len(images) >= max_images:
        people.append(person)

# 🔥 random cho đa dạng
random.shuffle(people)

selected_people = people[:target_people]

count = 0

for person in selected_people:
    person_path = os.path.join(src, person)
    images = os.listdir(person_path)

    # random 30 ảnh
    selected_images = random.sample(images, max_images)

    dst_person = os.path.join(dst, person)
    os.makedirs(dst_person, exist_ok=True)

    for img in selected_images:
        shutil.copy(
            os.path.join(person_path, img),
            os.path.join(dst_person, img)
        )

    count += 1
    print(f"✔ {person}: {len(selected_images)} ảnh")

print("\nDONE:", count, "people")