# SharedClassrooms — Technical Documentation

## 1. Project Overview
The app allows user to create classrooms, where they could create note, text and images. They could share they classrooms. This app is very simple, the user could make classrooms availables for anonymous users. 

## 2. Tech Stack
To do this we use the following technologies:
* Supabase for handle the backend, is the simplest way to avoid the necessity of code and setup the server. Also as it has they own API client will be easy to communicate with the database. 
* Vercel to host the aplication, for the same porpuses of Supabase. 
* The frontend will be coded using JS, TS and React

## 3. Database Schema
Later, see SharedClassrooms_database_erd.jpg

## 4. User Journey 
 1. Main Page - The user here could see information about SharedClassrooms, what they can do. Also here they will find the login buttom and register buttom. This is a public page
 2. Login Page - The user could log in, also can reset their password. Public
 3. Register Page- The user fill a easy form, set their password, here we need a confirmation by email. Public
 4. Classrooms page - Here the user could find all their classrooms and the classrooms where they were invited, they could create/delete/modify classrooms, search classrooms and also items, they has a configurration option, profile with the informations about their limits, log out. Here we need auth
 5. Board page - Here the user could see all the notes, text and images that people who can write into the boards added where they can see the type of item andthe content. At first stage it will be a list of item. They could see the name as a header and the description of the board. They can search similar to the previous page, and has a configuration where the owner can edit the people who was invited and add others. Here we need auth, but maybe I can hardcode only one page where anonymous people could go inside and look. more easiear than handle with anonymous. But anonymous could see this screen only if in the future the classrooms will be available. 


## 5. Component Tree

App
└── Main Page (public)
└── Login (public)
└── Register (public)
└── AuthLayout (wraps authenticated pages, contains Navbar)
    ├── Navbar  
        └── settings
        └── logout
    └── Dashboard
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

## 6. Data Flow

* App.tsx: This file has aplication, the purposes is to structure the whole aplication. When the app is runned this imports all the pages and also the react-dom-router (BrowserRoute, Routes and Route). Then it returns in jsx format the structure of the components. 
The components that embebbed or wrapped are: 
AuthProvider: Provides the Auth Context, the provider recives the children which is everything that is between <AuthProvider>HERE IS THE CHILDREN<AuthProvider/>  Auth provider inside define an state which is the userstate. But this state only lives inside this component, and it is not passed to any other children component, I don't know why. Also this provider return the AuthContext.Provider, the AuthContext this auth context recives as parameter the values of user as state, if isAuthenticated and the logout function. 
BrowserRoutes: which let a web app change what we are seeing and updating the url without forcing a full page reload. Connects React to the browser's History API so the URL can change without a page reload. 
Routes. Groups your route definitions together and picks the matching branch for the current URL, so only one screen renders at a time.
• Route. Links one URL pattern (such as /products/:productId or a fallback *) to the component that should appear there.
This Routes and Route automatically match the current URL to the right screen while handling dynamic parameters, shared layouts, and 404 fallbacks without messy manual if logic.

Each Route define different things, for example. we have the Main Page how has links to Login and Register. 
Then we have the Login Page how handle the navigation of login when this is sucessfull, returning the navigation to dahsborad using a simple buttom which has the handdleLogin().
Then we have the Register page who has nothing for now. 
Then we have a Route element who hasn't a path but wraps other pages, the element of this Route is AuthLayout
Auth layout is a component who handle the authenticathion by using useAuth(), if the autehntication is true the component return the render of the Outlet which it refers to everything that is inside the <Route element={AuthLayout}>Other Routes as singles route<Route />


## 7. File Structure
Folder layout with one-line descriptions.

## 8. Key Patterns
Decisions made and why — e.g. "local filtering over server queries".

## 9. TODO
What's built ✅ and what's remaining ⬜.

✅ Create the ERDS
✅ Create the schema of the db
✅ Create the RLS policies
✅ Create the triggers 
✅ Create the dummy db seed.db 

✅ Setup the project with JS and TS locally
✅ Create the app.tsx
✅ Create the struture of the repository
✅ Create each page: Main Page, Login, Register, Dashboard, ClassroomView.
✅ Routes the pages and create the links, and navigation between pages.
✅ Implements the types interfaces of each entity. 
✅ Create the AuthContext with the AuthProvider and useAuth. 
✅ Create the AuthLayout to keep the protected pages by checking the authentication. 
⬜ Create each component from the bottom (leaf components first):
   ✅ ClassroomCard
   ✅ ItemCard  
   ✅ SearchBar
   ✅ Navbar
   ✅ ClassroomList
   ⬜ ItemCanvas
   ✅ Dashboard (page)
   ⬜ ClassroomView (page)
   ⬜ Forms (login, register, create classroom, add item)
⬜ Add the state management. Here we have to define which pages needs a state and define another type of Context. 
⬜ Create the forms to add items, add classrooms, register, login, settings. 
⬜ Connect to the backend, create a service for each identity. Replace the harcodded data, and handdling loading and errors
⬜ Add auth Login/register states. Session state in context. Protected Routes, Handle soppabase auth
⬜ Improve the UI with AI. I want two type of UI the most simple withouht any css, and nothing more. And the other types. 

## 10. Open Questions

### <Navigate /> vs useNavigate() vs <Link />

You already know the rule — let me connect it to your specific cases:
Tool	When	Why
<Link to="/login">	User clicks to go somewhere	Renders a clickable element
useNavigate()	Code decides to navigate after an action	Called inside event handlers
<Navigate to="/login" />	Component renders and must immediately redirect	Returns JSX that redirects on render

<Navigate /> is special — it's not triggered by a user action or an event. It's triggered by rendering. When AuthLayout renders and isAuthenticated is false, it immediately returns <Navigate /> which redirects before anything else appears on screen.
You can't use useNavigate() for this because hooks can't be called conditionally — and you need the redirect to happen during render, not in an event handler.