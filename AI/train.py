import torch
import torch.nn as nn
import torch.optim as optim
import random
from model import FaceModel
from prepare_data import data   # 🔥 đổi từ X,y → data dict

# ================= MODEL =================
model = FaceModel()

# ================= LOSS =================
criterion = nn.TripletMarginLoss(margin=1.0)
optimizer = optim.Adam(model.parameters(), lr=0.0005)

# ================= TRIPLET =================
def get_triplet():
    person = random.choice(list(data.keys()))

    anchor, positive = random.sample(data[person], 2)

    negative_person = random.choice(list(data.keys()))
    while negative_person == person:
        negative_person = random.choice(list(data.keys()))

    negative = random.choice(data[negative_person])

    return anchor, positive, negative

# ================= TRAIN =================
for epoch in range(30):
    model.train()
    total_loss = 0

    for _ in range(200):
        a, p, n = get_triplet()

        a = torch.tensor(a).float().unsqueeze(0).unsqueeze(0) / 255.0
        p = torch.tensor(p).float().unsqueeze(0).unsqueeze(0) / 255.0
        n = torch.tensor(n).float().unsqueeze(0).unsqueeze(0) / 255.0

        emb_a = model(a)
        emb_p = model(p)
        emb_n = model(n)

        loss = criterion(emb_a, emb_p, emb_n)

        optimizer.zero_grad()
        loss.backward()
        optimizer.step()

        total_loss += loss.item()

    print(f"Epoch {epoch+1}: Loss={total_loss:.4f}")

# ================= SAVE =================
torch.save(model.state_dict(), "model.pt")

print("DONE TRAIN EMBEDDING ✅")