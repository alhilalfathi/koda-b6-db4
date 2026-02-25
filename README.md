---
title: ERD Authentication Flow
---
```mermaid
erDiagram
    USER ||--|| ROLE : has
    USER ||--|{ LOGIN : has

    USER{
        int id pk
        int role_id fk
        string name
        string email
        string password
    }
    ROLE{
        int id pk
        string role_name
    }
    LOGIN{
        int id pk
        int user_id fk
    }