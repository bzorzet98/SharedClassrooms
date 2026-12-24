# User Journey

Which screens exist? 
Main Page - The user here could see information about SharedClassrooms, what they can do. Also here they will find the login buttom and register buttom. This is a public page

Login Page - The user could log in, also can reset their password. Public

Register Page- The user fill a easy form, set their password, here we need a confirmation by email. Public.

Classrooms page - Here the user could find all their classrooms and the classrooms where they were invited, they could create/delete/modify classrooms, search classrooms and also items, they has a configurration option, profile with the informations about their limits, log out. Here we need auth

Board page - Here the user could see all the notes, text and images that people who can write into the boards added where they can see the type of item andthe content. At first stage it will be a list of item. They could see the name as a header and the description of the board. They can search similar to the previous page, and has a configuration where the owner can edit the people who was invited and add others. Here we need auth, but maybe I can hardcode only one page where anonymous people could go inside and look. more easiear than handle with anonymous. But anonymous could see this screen only if in the future the classrooms will be available. 

# Design the component tree on paper

What components does each screen need?
Where does state live?
What props flow where?

Well the component tree must be the following:

App
└── Main Page (public)
└── Login (public)
└── Register (public)
└── AuthLayout (wraps authenticated pages, contains Navbar)
    └── Dashboard
        ├── Navbar  (Here must be the configuration and profiles?)
            └── settings
            └── logout
        ├── SearchBar          ← filters classrooms by name
        ├── ClassroomList (must have sorted by the ownership well deferentiated)
        │   └── ClassroomCard (each card must have the buttons to edit/delete/ quit the classroom )
        └── CreateClassroomForm (this must be a button near the top of classroom list or waht do you think)
    └── ClassroomView
        ├── ClassroomHeader
        ├── MemberBar
        ├── SearchBar          ← filters items by content
        ├── ItemCanvas
        │   └── ItemCard  (each card must have the buttons to edit/delete)
        └── AddItemForm

what information does each component need about the user?
AuthLayout MUST BE IF THE USER IS AUTHENTICATED 
Navbar need to know the profile name. 
setting need to know the profile information and the ammount of items and boards that it has. 
Searchbar need to know the items that the user is available to see and the classrooms. If it is owner or visitor. 
ClassroomList all the classrooms
ClassroomCard needs to know if the user is visitor or owner. 
CreateClassroomForm need to know the ammount of classrooms that the user has. 
ClassroomHeader only need the information about the classroom
MemberBar the ammount of user, the maximun and the users that are in the classrooms
SearchBar needs to know the items that the user is available to see
AddItemForm need to know the ammount of items that this user has. 

From this analysis we see that the first context will be:
Fetch once in the context, make it available everywhere. 
interface AuthContext {
  user: {
    id: string
    display_name: string
    limits: {
      classrooms_owned: number
      items_posted: number
    }
  } | null       // null means not authenticated
  isAuthenticated: boolean
  logout: () => void
}
Then every component just reads from context — no individual Supabase queries for user data.


context holds what's needed across multiple unrelated pages. Everything else lives in the component that needs it.