import ClassroomList from '../../components/ClassroomList'  // ✅ default import
import SearchBar from '../../components/SearchBar'  // ✅ default import
import type { Classroom } from '../../types/classroom'

import { useState  } from 'react'
import type { ChangeEvent } from 'react'

const Dashboard = () => {
  // Here in the dashboard we need the information about the owned classrooms and the shared with the user classrooms separated
  const available_classrooms: Classroom[] = [
     {
      id: '1',
      owner_id: '123',
      classroom_name: 'Math 101',
      description: 'Introduction to Math',
      created_at: '2026-01-01',
      theme: 'chalkboard',
      read_mode: 'registered_only',
      items_count: 5,
      members_count: 10
    },
    {
      id: '2',
      owner_id: 'ghghg',
      classroom_name: 'Math 102',
      description: 'Introduction to Math',
      created_at: '2026-01-01',
      theme: 'chalkboard',
      read_mode: 'registered_only',
      items_count: 5,
      members_count: 10
    }
  ]

  // To implement the search bar we need a state and a handler for the searchbar
  const [searchClassroom, setSearchClassroom] = useState('')

  // In future steps we need a more sophisticathed filtering
  const filtered_classrooms = searchClassroom === ''
                              ? available_classrooms
                              : available_classrooms.filter(c => 
                                  c.classroom_name.toLowerCase().includes(searchClassroom.toLowerCase())
                                )


  const handleSearchClassroom = (event: ChangeEvent<HTMLInputElement>) => {
    setSearchClassroom(event.target.value)
  }

  return (
  <div>
    <h1>Dashboard</h1>
    <SearchBar searchQuery={searchClassroom} handleSearchQuery={handleSearchClassroom}/>
    <ClassroomList classrooms={filtered_classrooms} />
  </div>
)
}

export default Dashboard