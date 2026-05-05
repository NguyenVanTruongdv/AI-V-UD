import os
import cv2

DATASET_PATH = r"E:\HK2_2025_2026\AI\dataset"

data = {}

for person in os.listdir(DATASET_PATH):
    person_path = os.path.join(DATASET_PATH, person)

    if not os.path.isdir(person_path):
        continue

    images = []

    for img_name in os.listdir(person_path):
        img_path = os.path.join(person_path, img_name)

        img = cv2.imread(img_path)
        if img is None:
            continue

        img = cv2.resize(img, (100, 100))
        gray = cv2.cvtColor(img, cv2.COLOR_BGR2GRAY)

        images.append(gray)

    if len(images) >= 2:
        data[person] = images

print("People:", len(data))