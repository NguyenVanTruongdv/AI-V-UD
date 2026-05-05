import numpy as np
from encode import encode_image
from database import build_database

# load database
database = build_database()

def recognize(img_path):
    query = encode_image(img_path)

    best_user = None
    min_dist = 999999

    for user in database:
        dist = np.linalg.norm(query - user["embedding"])

        if dist < min_dist:
            min_dist = dist
            best_user = user

    # 🔥 threshold (quan trọng)
    if min_dist > 50:
        return "Unknown", min_dist

    return best_user["userId"], min_dist


# test
if __name__ == "__main__":
    user, dist = recognize("dataset/person1/2.jpg")

    print("Result:", user)
    print("Distance:", dist)