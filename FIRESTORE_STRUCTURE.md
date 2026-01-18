# Structure Firestore - Animal Match App

Ce document décrit la structure complète des collections Firestore.

## Collections

### 1. `users`
Document ID = `userId` (UID Firebase Auth)

```json
{
  "id": "user123",
  "email": "user@example.com",
  "name": "John Doe",
  "bio": "Passionné d'animaux",
  "location": "Paris, France",
  "photoUrl": "https://...",
  "phoneNumber": "+33123456789",
  "preferences": ["adoption", "meeting", "walk"],
  "animalIds": ["animal1", "animal2"],
  "createdAt": "2024-01-01T00:00:00Z",
  "updatedAt": "2024-01-01T00:00:00Z"
}
```

**Index requis :**
- `preferences` (array-contains)
- `animalIds` (array-contains)

---

### 2. `animals`
Document ID = Auto-généré par Firestore

```json
{
  "id": "animal123",
  "ownerId": "user123",
  "name": "Max",
  "species": "dog",
  "age": 24,
  "gender": "male",
  "breed": "Golden Retriever",
  "weight": 30.5,
  "size": 60.0,
  "color": "Doré",
  "traits": ["friendly", "playful"],
  "status": ["adoption", "walk"],
  "isVaccinated": true,
  "isSterilized": true,
  "description": "Chien très sociable...",
  "photos": ["https://...", "https://..."],
  "videos": ["https://..."],
  "createdAt": "2024-01-01T00:00:00Z",
  "updatedAt": "2024-01-01T00:00:00Z"
}
```

**Index requis :**
- `ownerId` (ascending)
- `species` (ascending)
- `status` (array-contains)
- `traits` (array-contains)

---

### 3. `matches`
Document ID = Auto-généré par Firestore

```json
{
  "id": "match123",
  "userId": "user1",
  "animalId": "animal1",
  "targetUserId": "user2",
  "targetAnimalId": "animal2",
  "swipeType": "like",
  "matchedAt": "2024-01-01T00:00:00Z",
  "createdAt": "2024-01-01T00:00:00Z"
}
```

**Index requis :**
- `userId` + `swipeType` (composite)
- `targetUserId` + `swipeType` (composite)
- `userId` + `targetUserId` + `swipeType` (composite)

---

### 4. `chats`
Document ID = Auto-généré par Firestore

```json
{
  "id": "chat123",
  "participants": ["user1", "user2"],
  "matchId": "match123",
  "lastMessage": "Salut !",
  "lastMessageAt": "2024-01-01T12:00:00Z",
  "createdAt": "2024-01-01T00:00:00Z",
  "unreadCount": 0
}
```

**Index requis :**
- `participants` (array-contains)
- `matchId` (ascending)

---

### 5. `messages`
Document ID = Auto-généré par Firestore

```json
{
  "id": "msg123",
  "chatId": "chat123",
  "senderId": "user1",
  "content": "Salut, comment allez-vous ?",
  "type": "text",
  "imageUrl": null,
  "status": "sent",
  "createdAt": "2024-01-01T12:00:00Z",
  "readAt": null
}
```

**Index requis :**
- `chatId` + `createdAt` (composite)

---

### 6. `adoptions`
Document ID = Auto-généré par Firestore

```json
{
  "id": "adoption123",
  "ownerId": "user123",
  "animalId": "animal123",
  "title": "Adoption Golden Retriever",
  "description": "Cherche famille aimante...",
  "status": "open",
  "requirements": "Jardin et famille avec enfants",
  "location": "Paris, France",
  "photos": ["https://..."],
  "createdAt": "2024-01-01T00:00:00Z",
  "updatedAt": "2024-01-01T00:00:00Z"
}
```

**Index requis :**
- `ownerId` + `createdAt` (composite)
- `status` + `createdAt` (composite)

---

### 7. `adoption_requests`
Document ID = Auto-généré par Firestore

```json
{
  "id": "request123",
  "adoptionId": "adoption123",
  "applicantId": "user456",
  "message": "Je suis très intéressé...",
  "status": "pending",
  "createdAt": "2024-01-01T10:00:00Z",
  "updatedAt": "2024-01-01T10:00:00Z"
}
```

**Index requis :**
- `adoptionId` + `createdAt` (composite)
- `applicantId` + `createdAt` (composite)
- `status` + `createdAt` (composite)

---

### 8. `favorites`
Document ID = Auto-généré par Firestore

```json
{
  "id": "favorite123",
  "userId": "user123",
  "animalId": "animal456",
  "createdAt": "2024-01-01T00:00:00Z"
}
```

**Index requis :**
- `userId` + `createdAt` (composite)
- `userId` + `animalId` (composite, unique)

---

### 9. `likes`
Document ID = Auto-généré par Firestore

```json
{
  "id": "like123",
  "animalId": "animal456",
  "userId": "user123",
  "createdAt": "2024-01-01T00:00:00Z"
}
```

**Index requis :**
- `animalId` + `createdAt` (composite)
- `userId` + `animalId` (composite, unique)

---

### 10. `comments`
Document ID = Auto-généré par Firestore

```json
{
  "id": "comment123",
  "animalId": "animal456",
  "userId": "user123",
  "content": "Magnifique animal !",
  "userName": "John Doe",
  "userPhotoUrl": "https://...",
  "createdAt": "2024-01-01T12:00:00Z",
  "updatedAt": "2024-01-01T12:00:00Z"
}
```

**Index requis :**
- `animalId` + `createdAt` (composite)

---

## Règles de sécurité Firestore (Recommandées)

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    
    // Users
    match /users/{userId} {
      allow read: if request.auth != null;
      allow write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Animals
    match /animals/{animalId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null && request.resource.data.ownerId == request.auth.uid;
      allow update, delete: if request.auth != null && 
        resource.data.ownerId == request.auth.uid;
    }
    
    // Matches
    match /matches/{matchId} {
      allow read: if request.auth != null && 
        (resource.data.userId == request.auth.uid || 
         resource.data.targetUserId == request.auth.uid);
      allow create: if request.auth != null && 
        request.resource.data.userId == request.auth.uid;
    }
    
    // Chats
    match /chats/{chatId} {
      allow read: if request.auth != null && 
        request.auth.uid in resource.data.participants;
      allow create: if request.auth != null && 
        request.auth.uid in request.resource.data.participants;
    }
    
    // Messages
    match /messages/{messageId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null && 
        request.resource.data.senderId == request.auth.uid;
      allow update: if request.auth != null && 
        resource.data.senderId == request.auth.uid;
      allow delete: if request.auth != null && 
        resource.data.senderId == request.auth.uid;
    }
    
    // Adoptions
    match /adoptions/{adoptionId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null && 
        request.resource.data.ownerId == request.auth.uid;
      allow update, delete: if request.auth != null && 
        resource.data.ownerId == request.auth.uid;
    }
    
    // Adoption Requests
    match /adoption_requests/{requestId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null && 
        request.resource.data.applicantId == request.auth.uid;
      allow update: if request.auth != null && 
        (resource.data.applicantId == request.auth.uid ||
         get(/databases/$(database)/documents/adoptions/$(resource.data.adoptionId)).data.ownerId == request.auth.uid);
    }
    
    // Favorites
    match /favorites/{favoriteId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null && 
        request.resource.data.userId == request.auth.uid;
      allow delete: if request.auth != null && 
        resource.data.userId == request.auth.uid;
    }
    
    // Likes
    match /likes/{likeId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null && 
        request.resource.data.userId == request.auth.uid;
      allow delete: if request.auth != null && 
        resource.data.userId == request.auth.uid;
    }
    
    // Comments
    match /comments/{commentId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null && 
        request.resource.data.userId == request.auth.uid;
      allow update, delete: if request.auth != null && 
        resource.data.userId == request.auth.uid;
    }
  }
}
```

## Index Firestore nécessaires

Les index suivants doivent être créés dans Firebase Console :

1. `animals` - `ownerId` (ascending)
2. `animals` - `species` (ascending)
3. `animals` - `status` (array-contains)
4. `matches` - `userId` + `swipeType` (composite)
5. `matches` - `targetUserId` + `swipeType` (composite)
6. `messages` - `chatId` + `createdAt` (composite)
7. `adoptions` - `status` + `createdAt` (composite)
8. `favorites` - `userId` + `createdAt` (composite)
9. `likes` - `animalId` + `createdAt` (composite)
10. `comments` - `animalId` + `createdAt` (composite)

## Algorithme de classement populaires

Le classement des animaux populaires est calculé en comptant les likes par `animalId` dans la collection `likes`, puis en triant par nombre décroissant.

**Optimisation future :** Utiliser Cloud Functions pour maintenir un champ `likeCount` dans `animals` en temps réel.
