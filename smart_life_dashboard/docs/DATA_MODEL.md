# Firestore data model

All private data lives below `/users/{uid}` so security rules can enforce
ownership consistently.

```text
users/{uid}
  settings, displayName, photoUrl, fcmToken
  tasks/{taskId}
  events/{eventId}
  goals/{goalId}/milestones/{milestoneId}
  habits/{habitId}/checkins/{date}
  notes/{noteId}
  transactions/{transactionId}
  wellness/{date}
  aiConversations/{conversationId}/messages/{messageId}
```

Task documents contain `title`, `dueAt`, `priority`, `category`, `subtasks`,
`recurrence`, `isComplete`, and `order`. Paginate large collections with
`limit()` and `startAfterDocument()`. Firestore persistence supplies offline
reads and queued writes; lightweight UI preferences belong in
`SharedPreferences`.

